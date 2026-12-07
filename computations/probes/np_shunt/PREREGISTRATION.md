# Preregistration: what the aether shunt says about the n–p count and remainder (2026-12-07)

Owner, 20:48Z: *"n–p---> what does new shunt work say?"*. Input: `QOU/FluidDynamics/AetherNetworkShunt.lean` (PR #13077, merged).
On the `U_q(sl₂)` fusion graph the amplitudes are the quantum dimensions `[n+1]`, the shunt is forced to be `m² = [2] − 2`,
and the Markov path count is `Σ walks·[n+1] = [2]^M`. Follows `docs/audits/2026-12-07-np-count-four.md`
(K1 count 4: −2.40 %; K2 `[2]²`: −1.33 %). Nothing is wired; CODATA values are comparison targets only.

## Tests and predictions

| id | test | prediction |
|---|---|---|
| S1 | Count the states of `V^{⊗2}` on the aether network: walks of length 2 from `V₀`, each weighted by the amplitude of its endpoint | `[1] + [3] = [2]²` (quantum). The classical weights `n+1` give `1 + 3 = 4`. So if the electron's states are counted on the aether network, the count is K2, not K1 |
| S2 | Does the shunt supply the remainder of K2? Family `1 + a·m²` for `a ∈ {1, 2, 3}` and `1/(1 + m²)` | 0 hits within 0.1 % of the needed `F₂ = target/K2` |
| S3 | Size of the remainder in shunt units, `(F₂ − 1)/m²` | not an integer within 0.05 |

## Disclosure

`F₂ = 1.01351` and `(F₂ − 1)/m² ≈ 1.24` were computed by hand before this file was written. That is why S2 and S3
are expected to fail. They are recorded so that the negative is on file.
