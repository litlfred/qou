import QOU.Nuclear.E0WeightAllWords
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Tactic
import Mathlib.Data.Real.Basic
/-
# The map from categorical energy to MeV: what CAL-1/2/3 fix and what they cannot

Workstream W6 of the L2 1-ppQ plan; beans `qou-91w7` (𝔈 → MeV) and `qou-6gf9` (the muon
carrier `m_μ = m_e · Vol(4₁)/ℏ_q²`). Owner ruling 2026-11-22: *"𝔈 is categorical energy. Needs
scaling (coming from CAL123 hopefully)"*. No fourth constant, no fitting, and no measured value
appears below: every statement is about an arbitrary real datum.

## Set-up

A **chart** at the substrate point is a unit `Λ` (MeV per categorical unit) and a categorical
weight `w X` for each object `X`; its physical value is `Λ · w X`. The three calibrations, as
the model sees them, are one dimensionful number and two dimensionless ratios:

* CAL-1: the electron value `m_e`;
* CAL-2 (proxy): the ratio `m_μ/m_e`, which defines `q₀`;
* CAL-3: the ratio `m_π/m_e`, the meson-sector scale.

## What is proved

1. **Gauge freedom** (`value_rescale`, `matches_rescale`, `calibration_does_not_fix_unit`).
   `(Λ, w) ↦ (t·Λ, w/t)` leaves every physical value unchanged. So no amount of calibration data
   fixes the split between unit and weight. In particular (`energy_chart_value`) a chart whose
   weights are categorical energies `𝔈 = 𝔪 · c` and a chart whose weights are categorical masses
   `𝔪` give the same values exactly when their units differ by the factor `c`. Whether `c_q²`
   "converts mass to energy" is invisible to CAL-1/2/3.
2. **Rigidity** (`unit_eq_of_matches`, `value_eq_electron_ratio`). Once the electron's weight is
   fixed and non-zero, CAL-1 forces `Λ = m_e / w_e`, and every prediction is
   `m_e · (w X / w e)`. The unit carries no information beyond the electron's weight.
3. **The 𝔈 → MeV map** (`energy_map_eq_mass_map`). With `𝔈 = 𝔪 · c` for one common `c ≠ 0`,
   `m_e · 𝔈_X/𝔈_e = m_e · 𝔪_X/𝔪_e`: the factor `c_q²` cancels. The map is
   `Φ(𝔈) = (m_e/𝔈_e(q₀)) · 𝔈`. Mixing an energy for `X` with a mass for the electron multiplies
   the answer by `c` (`mixed_map`); that mixing is the origin of the "−99 %" reading in
   `qou-91w7`.
4. **CAL-2 and CAL-3 fix no unit** (`ratio_unit_free`). They are ratios, unchanged by any
   change of `Λ`. Their content is about weights at `q₀`: CAL-2 fixes `q₀`, CAL-3 the meson
   weight.
5. **The muon carrier is not a ratio of braid-word traces** (`muon_carrier_not_trace_ratio`).
   For any two braid words on any numbers of strands, with any framing factors continuous and
   non-zero at `q = 1`, the ratio of convention-D state-sum traces has a finite limit as
   `q → 1⁺` (`trace_ratio_tendsto`), while `Vol/ℏ_q²` does not (for `Vol ≠ 0`). The same
   argument shows that `E₀/m_e = 1/(q(q − 1))` is not a ratio of two such traces
   (`E0_not_trace_ratio`).
6. **A rational source cannot produce `Vol(4₁)`** (`const_mem_of_poly_identity`,
   `carrier_const_mem_of_rational`). If the two weights are rational functions with
   coefficients in a subfield `K ⊆ ℝ` and their ratio is `V/ℏ_q²` on `q > 1`, then `V ∈ K`.
   Applied to `K = ℚ`: a `ℚ(q)`-valued pair can carry `Vol(4₁)` only if `Vol(4₁)` is rational,
   which is not known either way. Read: `Vol(4₁)` has to enter through an analytic input
   (e.g. a volume-conjecture limit), not through a finite Hecke trace at generic `q`.
7. **The corpus chart is the trivial instance** (`massFormula_carrier`, `massFormula_unit`).
   The mass formula `m(K) = m_e · Vol(K)·ρ(K)/ℏ_q²` is the chart with unit `m_e/ℏ_q²`,
   electron weight `ℏ_q²` and muon weight `Vol(4₁)`. Its carrier holds by definition, and at
   the CAL-2 point its unit equals `m_μ/Vol(4₁)`. So `cal2_identity_pinned` is a restatement of
   the definition of `q₀`, not a derivation, and nothing here makes it one.

## What stays open

* The electron's categorical weight in each pipeline (trace pipeline: the convention-D trace of
  `σ₀σ₁σ₀` with Hopf closure, finite and non-zero at `q = 1`; mass-formula pipeline: `ℏ_q²`,
  order 2 at `q = 1`). They are different functions, so the two pipelines use different units.
  Which is canonical is the open derivation; the calibrations cannot decide it (item 1).
* For the muon carrier: an electron-side object whose weight vanishes to order exactly 2 more
  than the muon-side object at `q = 1` (item 5), and an analytic source of `Vol(4₁)` (item 6).

**Ground ring**: `ℝ`, because the obstructions use limits at `q = 1` and a real-valued `Vol`.
Items 1–4 and 7 are field identities and would hold over any field.

Ref: [leitner2026] observations/three-calibration-discipline; bean qou-91w7; bean qou-6gf9.
-/

/-!
# EnergyScaleMap

**Algebraic part, moved out of `QOU.Transcendental.Observations.EnergyScaleMap`** (per-theorem strangler,
`skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and namespace.
-/
namespace QOU.Observations.EnergyScale

/-! ## 1. Charts and gauge freedom -/

namespace Chart

variable {ι : Type*}

/-! ## 2. Rigidity: the electron's weight fixes everything -/

end Chart

/-! ## 3. The 𝔈 → MeV map -/

/-! ## 4. The muon carrier is not a ratio of braid-word traces -/

/-- `ℏ_q = 1 − q⁻¹` (the same definition as `QOU.QBeta.E0WeightAllWords.hbar`). -/
noncomputable abbrev hbarQ (q : ℝ) : ℝ := QOU.QBeta.E0WeightAllWords.hbarQ q

theorem hbar_ne_zero {q : ℝ} (hq : 1 < q) : hbarQ q ≠ 0 := by
  unfold hbarQ QOU.QBeta.E0WeightAllWords.hbarQ
  have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  intro h
  linarith

section Traces

open QOU.QBeta.E0WeightAllWords

variable {α β : Type*} [Fintype α] [DecidableEq α] [Fintype β] [DecidableEq β]

end Traces

/-! ## 5. A rational source cannot produce `Vol(4₁)` -/

/-! ## 6. The corpus chart is the trivial instance -/

/-- The mass-formula weights `m(K)/unit`: electron `ℏ_q²`, muon `Vol`. -/
noncomputable def massFormulaElectron (q : ℝ) : ℝ := hbarQ q ^ 2

end QOU.Observations.EnergyScale
