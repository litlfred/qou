# qou-modular

Exact arithmetic that a GPU can help with. Part of the compute libraries for the
GPU engine (issue #11112, design note `docs/design/2026-12-03-gpu-3d-visualization-engine.md`
§10, PR #11101). Bean: `qou-6olr`, epic `qou-2swo`.

**Rule.** The exact CPU path is the default and the checker. A value produced
modulo primes (by a CPU kernel or a GPU kernel returning `u32` buffers) is a
**candidate** until its rational reconstruction is unchanged when one more
prime is added, *and* it matches the exact engine at one rational `q`
(the `fmpq` gate at `q = 3/2`). This crate implements the first half; the
second half is the caller's exact gate.

| Module | Holds | State |
|---|---|---|
| `prime` | the 31-bit prime table, `u32` add/mul/inverse mod p, rational → residue | working |
| `prime_gen` | deterministic 31-bit primality test, primes generated downwards when the table runs out | working |
| `crt` | Chinese remaindering, symmetric lift, rational reconstruction (Wang) | working |
| `driver` | `lift_vector`: run a mod-p kernel prime by prime until stable | working |
| `batch` | `ResidueBatch`: many residue vectors in one `u32` buffer, the GPU layout | working |
| `laurent` | `lift_laurent`: Laurent polynomials in q from mod-p samples at several points | working |
| `interval` | f64 interval with outward rounding, for on-screen readings only; `enclose`, `contains_rational`, division | working |

Not here: the ring trait (`gs_basis::RingScalar`), Laurent polynomials in q
(`gs_basis::LaurentPoly`), the compile-time modulus `ZMod<N>` (`qou-mesh`, PR #11108).

`interval` has no transcendental operations: none is needed so far, and `f64`
library functions give no error bound to round outward from.

```sh
CARGO_TARGET_DIR=/tmp/qou-shared-cargo-target cargo test -p qou-modular
```

To run the same tests as wasm (Node 22 or later):

```sh
rustup target add wasm32-wasip1
CARGO_TARGET_WASM32_WASIP1_RUNNER="node --no-warnings $PWD/scripts/wasm-test-runner.mjs" \
  cargo test --target wasm32-wasip1 -p qou-modular -p qou-tower -p qou-scene
```
