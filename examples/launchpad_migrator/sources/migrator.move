/// Graduates a coin from a launchpad to a YetiSwap pool, with its liquidity locked from the first trade.
///
/// The launchpad reserves the coin first: it mints the coin's PoolCreationCap with `lock = true` when the coin launches,
/// so nobody else can create a pool for it. `graduate` then creates the pool at the final price and burns its position
/// in the same call. Pool creation is permissioned, so it also needs the PoolCreatorCap YetiSwap gave the launchpad.
module launchpad_migrator::migrator;

use clmm_pool::config::GlobalConfig;
use clmm_pool::factory::{PoolCreationCap, PoolCreatorCap, Pools};
use clmm_pool::lp_burn;
use std::string;
use sui::clock::Clock;
use sui::coin::Coin;

/// Sends the BurnedPosition, which collects the fees, and any unused coin to `fee_recipient`.
public fun graduate<A, B>(
    pools: &mut Pools,
    config: &GlobalConfig,
    creator: &mut PoolCreatorCap,
    cap: &mut PoolCreationCap,
    tick_spacing: u32,
    sqrt_price: u128,
    tick_lower: u32,
    tick_upper: u32,
    coin_a: Coin<A>,
    coin_b: Coin<B>,
    fee_recipient: address,
    clock: &Clock,
    ctx: &mut TxContext,
) {
    let amount_a = coin_a.value();
    let amount_b = coin_b.value();
    let (burned, left_a, left_b) = lp_burn::create_pool_and_burn_by_creator(
        pools, config, creator, cap, tick_spacing, sqrt_price, string::utf8(b""),
        tick_lower, tick_upper, coin_a, coin_b, amount_a, amount_b, true, clock, ctx,
    );
    transfer::public_transfer(burned, fee_recipient);
    transfer::public_transfer(left_a, fee_recipient);
    transfer::public_transfer(left_b, fee_recipient);
}
