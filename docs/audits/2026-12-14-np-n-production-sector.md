# Premise N: the production identity cannot carry the n–p split (2026-12-14)

Owner 19:48Z, *"continue"*. Follows `2026-12-14-np-n-braid-pullback.md` (PR #14352): N is well defined on minimal
3-braid representatives, and what is left is why the label-blind production mass and the sector functional add.
Preregistration `computations/probes/np_c3_proof/PREREGISTRATION-production-sector.md` (commit `2dd5e94c7`, pushed
first). Probe `probe_production_sector.py`, output `result_production_sector.json` (sympy exact; mpmath 50 dps at the
proton pin). CODATA is a comparison column only. Nothing wired.

## Literature and corpus first

Production identity `m_p/m_e = 2((Vol(4₁)/ℏ_q²)·F_Bor − 6)`, `F_Bor = |tr_M(V³)|·[3]_q!/q³` (`canonical_mass.py`;
the `−12` is a selected integer, owner 2026-11-18). `def:sector-labelled-mass` (shares and per-state values).

## Results (all four predictions held)

| id | step | result |
|---|---|---|
| Q1 | `Tr(K^{⊗3}V³)/[2]³` at `q₀` against the witness `|tr_M|` | equal to all 25 printed digits (`0.99856216383678726595121`): the share normalisation is the production Markov trace |
| Q2 | production identity resolved per state, `m_s/m_e = 2((Vol/ℏ²)|𝔪̂_s|[3]!/q³ − 6)` | per-state values `0.89917` (uud) and `1.10783` (udd); split **197.34 MeV**, 152.6× the measured 1.293 MeV (comparison only) |
| Q3 | hadronic sector scale over the C3 unit, per unit `ε` | `1850.81 m_e` against `11.968 m_e`: ratio **154.64**, exactly `2 Vol(4₁)[3]! h (1 − ℏ²)/(q⁵ [2] ℏ²)` |
| Q4 | is `tr_M(V³)` the `(1,3,3,1)/[2]³`-weighted sum of the four per-state values? | **yes, exactly**: the production mass is the dimension-weighted mean over all four sectors (`uuu` and `ddd` included), not over the nucleon pair |

## What this says

1. **The production identity is an isospin average, and it cannot be resolved by sector at its own scale.** Taken
   per state at the hadronic scale `2m_μ[3]!/q³`, the sector split would be about 197 MeV. So the model cannot give
   the nucleon's isospin dependence the same dressing (the muon anchor `Vol/ℏ²`) as its label-blind mass.
2. **N, sharpened.** The remaining content of N is a statement about *scale*: the per-state sector deviation enters
   the nucleon mass at the electron scale of C3 (`m_e[2]²/m_rw·T`), not at the hadronic scale. The two scales differ
   by the exact factor in Q3. Under premise H, a mass ratio does not depend on how the trace is normalised, but this
   is a ratio of two *different* dressings of the same trace. So H alone does not decide it.
3. **This is not a derivation.** Nothing here says why the isospin deviation is not dressed by `Vol/ℏ²`. A derivation
   would need the muon anchor to act only on the sector-symmetric part (for example, if `Vol(4₁)/ℏ²` is the
   dressing of the `S₃`-invariant trace and the K-jump is undressed). That is a reading for the owner and is
   not tested here.
