# qou-modular (skeleton)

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
| `crt` | Chinese remaindering, symmetric lift, rational reconstruction (Wang) | working |
| `driver` | `lift_vector`: run a mod-p kernel prime by prime until stable | working, minimal |
| `interval` | f64 interval with outward rounding, for on-screen readings only | sketch |

Not here: the ring trait (`gs_basis::RingScalar`), Laurent polynomials in q
(`gs_basis::LaurentPoly`), the compile-time modulus `ZMod<N>` (`qou-mesh`, PR #11108).

Later: interpolation in q from several sample points; batched residue buffers in
the GPU layout; making `interval` rigorous for transcendental operations.

```sh
CARGO_TARGET_DIR=/tmp/qou-shared-cargo-target cargo test -p qou-modular
```
