# Preregistration: discriminator for the 4/3 and 14/5 tower weights, and a third count (2026-12-13)

Owner, this thread, 16:06Z: options **A** (discriminator test) and **C** (look for a third count).
Pushed before any number in this file is computed. Scope (a); nothing wired; no weight is adopted.

## A. Discriminator

Part 4 found two natural tower weights near the n–p target: A3 one-flip `w_n = (n+3)/3` (w₁ = 4/3) and
A2 TL `w_n = C_{n+3}/C_3` (w₁ = 14/5). The tower `1/(1 − ħ_q²)` is shared: it sits in the covariant n–p unit
and in `qbeta_e0.canonical` (the electron word σ₀σ₁σ₀ is also on 3 strands, so the same base 3 applies).
A weight that is a mechanism, not a coincidence, should move every observable built on that tower by the same
factor `r_w = T_w/T_wired` and should not worsen them.

**Not independent (listed so nobody counts them):** Q_β, m_n, m_n − m_p (one cell, Q_β = cell − m_e), τ_n
and the composite β⁻ Q rows (both read the model Q_β). They move with the cell and add no information.

**Candidate discriminators, fixed list** (every scored or witnessed consumer of `qbeta_e0.canonical`
found by grep, outside probes):
- D1 log-free binding, light nuclei (`binding-log-free-energy.witness.json`, B ∝ E₀): ²H, ³H, ³He, ⁴He.
- D2 charge-symmetric Coulomb model 3 (`charge-symmetric-coulomb-binding.witness.json`): strong part ∝ E₀.
- D3 meson strategy A, `m_π = net·E₀` (`meson_mass_from_hecke.py`).
The production binding (ACCURACY row 2) does not read E₀ (its B columns do not move with m_n; checked
2026-12-06), so it is not a discriminator.

**Rule.** For each Dk report signed error under wired, A3 and A2 (`N = ∞`). A discriminator is
*informative* only if its wired |error| is below the size of the effect being tested (`|r_A2 − r_A3|`,
about 1.5 %). **Prediction:** none is informative (all three are tens of percent off), so A cannot separate
the two weights; that would be the result, recorded as a negative about available data, not about the weights.

## C. Third count, from structure alone

Reading: level `n` adds `n` strands to the nucleon core, and the core sits in the (2,1) block (the hook
projection of this PR). Convention D is the two-row (TL) quotient. Fixed list, no additions after numbers:

| id | `w_n` | meaning |
|---|---|---|
| C1 | number of Bratteli paths of length `n` from (2,1) in the two-row Young lattice | ways the hook block extends to `3+n` strands |
| C2 | `[2]^n` | quantum-dimension growth of (2,1) ⊗ V^{⊗n} relative to (2,1) |

Known before scoring, by inspection: C1 gives w₁ = 2 ((3,1), (2,2)); C2 gives w₁ = [2] ≈ 2.01. Part 4 showed
only w₁ matters at this order and the target needs w₁ ≈ 2.40, so **prediction: both undershoot, near −0.35 %**.
Same pass rule as part 4 (within 0.1 % of `T_need`), truncations N = 1, 2, 3, 5, ∞. Decoy `x → c·x`,
`c ∈ {0.5, 0.7, 1.3, 1.5, 2}`.
