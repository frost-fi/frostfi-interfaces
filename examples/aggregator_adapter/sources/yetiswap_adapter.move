/// One hop through YetiSwap, the way an aggregator's router would call it.
module aggregator_adapter::yetiswap_adapter;

use clmm_pool::config::GlobalConfig;
use clmm_pool::pool::Pool;
use clmm_pool::tick_math;
use integrate::router;
use sui::clock::Clock;
use sui::coin::{Self, Coin};

/// Sells all of `coin_in` for coin B. Aborts if it can't fill completely, or returns less than `min_out`.
public fun swap_a_to_b<A, B>(
    config: &GlobalConfig,
    pool: &mut Pool<A, B>,
    coin_in: Coin<A>,
    min_out: u64,
    clock: &Clock,
    ctx: &mut TxContext,
): Coin<B> {
    let amount = coin_in.value();
    let (left, out) = router::swap(
        config, pool, coin_in, coin::zero<B>(ctx),
        true, true, amount, tick_math::min_sqrt_price(), true, min_out, clock, ctx,
    );
    left.destroy_zero();
    out
}

/// Sells all of `coin_in` for coin A.
public fun swap_b_to_a<A, B>(
    config: &GlobalConfig,
    pool: &mut Pool<A, B>,
    coin_in: Coin<B>,
    min_out: u64,
    clock: &Clock,
    ctx: &mut TxContext,
): Coin<A> {
    let amount = coin_in.value();
    let (out, left) = router::swap(
        config, pool, coin::zero<A>(ctx), coin_in,
        false, true, amount, tick_math::max_sqrt_price(), true, min_out, clock, ctx,
    );
    left.destroy_zero();
    out
}
