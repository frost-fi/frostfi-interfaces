# YetiSwap Move interface

Every public type and function in the YetiSwap contracts, with no implementation. Depend on this to call YetiSwap from
your own Move contract. Your code compiles against these signatures, and calls run on the deployed packages.

| Package | |
|---|---|
| `clmm_pool` | Pools, swaps, positions, the factory and config |
| `integrate` | Slippage-checked entry points and the router |
| `integer_mate` | Signed integers, such as ticks |
| `move_stl` | Data structures used in public types |

Each function's body is a stub that aborts, so **don't publish these packages yourself**, and don't run them.

`examples/` has two working contracts: an aggregator adapter and a launchpad migrator.

This folder is generated from the contracts by `tools/gen_interface.py`, so it never drifts. Don't edit it by hand.

The integration guides are in the YetiSwap docs, under Integrations.
