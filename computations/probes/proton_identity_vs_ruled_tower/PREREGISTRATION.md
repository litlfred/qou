# Preregistration: can the ruled mass tower give the proton identity? (2026-12-07)

Written before the probe below was run. The Lean bound (`QOU/MassTheory/MTower/ProtonTowerBound.lean`) was compiled first; one number was looked at before writing this, the q0 value of `f(1)·([2]² − 1)·U = 11.27 MeV`, and is recorded here so it is not mistaken for a prediction.

**Question (owner, 2026-12-07).** "we should be able to get it fro tower": is `m_p/m_e = 2(Vol(4₁)/ħ_q²)F_Bor − 12` the mass tower's value on the proton word?

**Tower as ruled** (`rem:mtower-assumed-principles`): `M_S(W) = Σ_{k≥1} τ_k (f(1/R̂_k) − f(1))`, `τ_k = [k+1]/[2]^k`, `f(x) = h Σ_m ln(1 + x q^{-(2m+1)})`, `0 < 1/R̂_k ≤ 1`, unit `U = m_e/f_U`, `f_U = q²(q² − 1)/(q⁴ + 1)`.

**H0 (no-go).** For every word and every `q > 1`, `|M_S| ≤ f(1)([2]² − 1) ≤ [2]² − 1`, so the tower's rest mass of one word is at most `([2]² − 1)·U`. Pass: the Lean file compiles sorry-free with no measured value.

**Test.** Evaluate `R(q) = (identity value in units of U) / (tower bound)`, `identity value = 2(Vol/ħ_q²)F_Bor − 12`, `F_Bor = |tr_M(β_Bor)|[3]_q!/q³` (as in `rgb_twelve_probe.py`):
1. at the proton pin `q0` (mpmath 60 dps);
2. on a grid `q ∈ (1, 4]` (diagnostic, not a proof): report the smallest `R` and where it occurs.

**Prediction.** `R(q0) ≈ 83` (from the 11.27 MeV seen above), and `R > 1` on the whole grid. If `R < 1` anywhere, H0 still holds but the obstruction is local to the pin, and the report says so.

**Readout.** If `R(q0) > 1`: the identity is not the ruled tower's mass of a single word. Name which principle would have to change and by how much: the unit (item 6) by the factor `R`, or the vacuum form (item 9) / orientation (item 10), under which the bound no longer holds. Nothing is wired, no content block changes, no Conditional row is added.
