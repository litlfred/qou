# The deuteron counit-skein reading agrees with no other producer at q₀ (2026-12-07)

Scope (a), a comparison; nothing is wired and no number moves. Probe: [`computations/probes/deuteron_readings_compare/probe.py`](../../computations/probes/deuteron_readings_compare/probe.py), output beside it, mpmath 60 dps. **Not preregistered:** the values were looked at before the probe was written, so nothing here is a prediction.

Question (inventory C1, `conj:deuteron-counit-skein-binding`, class `DeuteronCounitSkeinBinding`): can `3B_d = m_e[3][4](q² − 1 + q⁻²)` be derived from a producer the corpus already has, rather than stand as a primary conjecture?

## Literature and corpus first

[`2026-12-04-deuteron-h2-conway-skein-jet.md`](2026-12-04-deuteron-h2-conway-skein-jet.md) (the reading, exact `g₂ = 1`, connected part of the D trace), [`2026-12-07-qborel-deuteron-wall-entire-transform.md`](2026-12-07-qborel-deuteron-wall-entire-transform.md) (the wall series gives no finite number), ACCURACY Table 3.2a (ruled-trace row). Conway 1970; Kauffman 1983.

## Result at the proton pin

| producer of B(²H) | MeV | / C1 |
|---|---|---|
| counit skein `E⁺(1 + h²)` (C1) | 2.223761 | 1 |
| production tetrahedral network, A = 2 (one pn edge, `m_e(1+q)/ħ_q³·b₁`; conditional on A1, A2) | 2.278280 | 1.02452 |
| colour-fidelity tower, cell P, unit U-1 (witness) | 2.375423 | 1.06820 |
| ruled-trace pipeline (C2, ACCURACY Table 3.2a) | 0.00636 | 0.0029 |

Equality with the production edge would need `b₁ = 0.0020061829`; the production slot gives `b₁ = 0.0020553682` (2.45 % apart, far outside the 60-digit precision).

## Verdict

C1 is not the A = 2 value of the production network, of the tower, or of the ruled-trace pipeline, so it cannot be derived from any of them as they stand: it stays a primary conjecture. Its form also differs in kind: C1 is a Laurent polynomial in `q` times `m_e`, while the production and tower values carry the slot logarithms (`f`, `b₁`). The four producers are four different deuteron models; picking one is the owner's call (ruling 2026-12-04: C1 wired as Conditional, the MMR form kept as alternative). Not attempted: a proof that no producer can equal C1 identically in `q` (it would need transcendence of the slot series).
