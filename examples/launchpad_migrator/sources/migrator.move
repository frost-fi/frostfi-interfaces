/// Graduates a coin from a launchpad to a YetiSwap pool, then locks the liquidity.
///
/// This takes two transactions. A new pool is shared inside the call that creates it, and burning needs a reference
/// to the pool, so the burn can't happen until the next transaction. Run `burn` straight after `migrate`.
module launchpad_migrator::migrator;

use clmm_pool::config::GlobalConfig;
use clmm_pool::factory::{Self, Pools};
use clmm_pool::lp_burn;
use clmm_pool::pool::Pool;
use clmm_pool::position::Position;
use std::string;
use sui::clock::Clock;
use sui::coin::Coin;

/// Creates the pool across a range and sends the position, and any unused coin, to `recipient`.
public fun migrate<A, B>(
    pools: &mut Pools,
    config: &GlobalConfig,
    tick_spacing: u32,
    sqrt_price: u128,
    tick_lower: u32,
    tick_upper: u32,
    coin_a: Coin<A>,
    coin_b: Coin<B>,
    recipient: address,
    clock: &Clock,
    ctx: &mut TxContext,
) {
    let amount_a = coin_a.value();
    let amount_b = coin_b.value();
    let (position, left_a, left_b) = factory::create_pool_with_liquidity(
        pools, config, tick_spacing, sqrt_price, string::utf8(b""),
        tick_lower, tick_upper, coin_a, coin_b, amount_a, amount_b, true, clock, ctx,
    );
    transfer::public_transfer(position, recipient);
    transfer::public_transfer(left_a, recipient);
    transfer::public_transfer(left_b, recipient);
}

/// Locks the position for good, and sends the BurnedPosition, which collects its fees, to `fee_recipient`.
public fun burn<A, B>(
    config: &GlobalConfig,
    pool: &Pool<A, B>,
    position: Position,
    fee_recipient: address,
    ctx: &mut TxContext,
) {
    let burned = lp_burn::burn_position(config, pool, position, ctx);
    transfer::public_transfer(burned, fee_recipient);
}
