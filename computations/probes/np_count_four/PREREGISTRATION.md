# Preregistration: where does the classical count 4 come from? (2026-12-07)

Owner card 20:15:50Z, *"Adopt H, then derive the count 4"* (premise H: a mass ratio is a ratio of class masses,
degree 0). Follows `docs/audits/2026-12-07-np-u1-unit-covariance.md`. With H, the covariant cell is
`(m_n − m_p)/m_e = c · ε̂/m_rw · tower`, `ε̂/m_rw = (t/3)q³/(q²+1)`, value `1/2` at `q = 1`, handedness `+2`.
The data wants `c ≈ 4.098`. Nothing is wired; CODATA values are comparison targets only.

## Candidates (each with its structural reason, fixed before the probe)

| id | count | reason |
|---|---|---|
| K1 | `4 = dim V^{⊗b}`, `b = 2` the braid index of the Hopf link | the per-state ruling (2026-12-05: a particle's mass is a per-state expectation) applied to the electron as well. The count must be a class invariant, so it is taken on the minimal representative (braid index) |
| K2 | `[2]² = [2]^b` | K1 with the quantum dimension of `V^{⊗b}` (ruling 2026-12-07: quantities carry quantum dimensions) |
| K3 | `8 = dim V^{⊗3}` (the `B₃` representative) | control: the count is not class-invariant if it is read on a non-minimal representative |
| K4 | `1/c₄`, where `A₄ T₄ A₄ = c₄ A₄` on `(C⁴)^{⊗5}` (rank-4 q-antisymmetriser, strategies doc Problem 3.1) | classical `c₄ = 1/4`. The q-version is checked exactly at `q = 11/10` with rational arithmetic. No bridge from Problem 3.1 (strong binding on saturated cell pairs) to the n–p cell is derived, so K4 is a candidate count only |

## Predictions

* P1: K1 gives −2.4 % and K2 −1.3 %. Neither is within `σ_exp/100`.
* P2: K3 gives value 4 at `q = 1` (not 2): about +95 %.
* P3: `c₄ = q⁴/[4]` exactly, in the normalisation where `T` has eigenvalues `q, −q⁻¹`. Its inverse `[4]/q⁴` has handedness `−4`. Used as `c`, it turns the cell's `+2` into `−2` and misses by more than 30 %.
* P4: the achiral `[4]` (+0.28 %) is not a candidate. It is neither K2 nor K4's native form, and it was found after the fact.

## Disclosure

The K1, K2 and achiral-`[4]` values follow from part 2's U3 row, which was known. `c₄ = q⁴/[4]` was identified numerically
(float, `q = 1.1`, N = 2, 3, 4: `c_N·[N] = q^N`) before this file was written. The exact check is the test.
