# FrostFi Move interface

Every public type and function in the FrostFi contracts, with no implementation. Depend on this to call FrostFi from
your own Move contract. Your code compiles against these signatures, and calls run on the deployed packages.

| Package | |
|---|---|
| `clmm_pool` | Pools, swaps, positions, the factory and config |
| `integrate` | Slippage-checked entry points and the router |
| `integer_mate` | Signed integers, such as ticks |
| `move_stl` | Data structures used in public types |

Each function's body is a stub that aborts, so **don't publish these packages yourself**, and don't run them.

## Use it

```toml
[dependencies.clmm_pool]
git = "https://github.com/frost-fi/frostfi-interfaces"
subdir = "clmm_pool"
rev = "mainnet-v1"

[dependencies.integrate]
git = "https://github.com/frost-fi/frostfi-interfaces"
subdir = "integrate"
rev = "mainnet-v1"
```

Each package's `Published.toml` holds its Sui mainnet address, so building with `-e mainnet` links your contract to the
live packages. Every address is also on [Status and addresses](https://frostfi.io/docs/status).

`examples/` has two working contracts: an aggregator adapter and a launchpad migrator.

The interface is generated from the contracts, so it always matches them.

The [integration guides](https://frostfi.io/docs/integrations/overview) are in the FrostFi docs.
