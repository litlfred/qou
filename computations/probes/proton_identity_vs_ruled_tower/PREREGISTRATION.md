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

## Addendum T1b (written 2026-12-07, before the β_Bor run)

The bound leaves room for a smaller reading: the tower as the **correction** `−12 m_e` on top of `2 m_μ F_Bor`, since `M_S ≤ 0` has the right sign and `12 m_e = 6.13 MeV` is inside the bound (11.27 MeV).

*Seen before this addendum (not a prediction):* the witness `mtower-colour-fidelity.witness.json` gives the production proton piece `p` (11 letters) `M_20 = −1.51254 U`, i.e. `−6.875 MeV` with its tower-summed `U = 4.54503 MeV`, against `−12 m_e = −6.13199 MeV` (12 % off).

**T1b.** Evaluate `M_S` (vacuum form S, `K = 20`, the production fusion engine in the production centre chart; the herm chart is reported as the backup, not used for the pass) on the bare Borromean word `β_Bor = (σ₀σ₁⁻¹)³`, the word whose trace enters `F_Bor`. Pass (derivation candidate): `|U·M_S(β_Bor) + 12 m_e| ≤ 10⁻⁶ · 12 m_e` in both units (`U = m_e/f_U` at q0, and the witness's tower-summed U). Otherwise: no, and the miss is reported. No other word is tried for this pass.

## Addendum T1c (written 2026-12-07, before the run)

The bound holds for every word, so it also tests `conj:muon-lepton-relation` as a tower value. **T1c:** `R_μ(q0) = (Vol(4₁)/ħ_q² · f_U) / (f(1)([2]² − 1))`. Prediction: `R_μ > 1` (from 83 for the proton and m_μ/m_p ≈ 1/8.9, roughly 9). If `R_μ ≤ 1`, the muon relation is compatible with a tower value and that is reported.
