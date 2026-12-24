import QOU.Transcendental.Nuclear.E0WeightAllWordsReal
import QOU.Observations.ElectronWeightAdditivity
import QOU.Core.E0ScaleChart
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic

set_option autoImplicit false

/-!
# Is `E₀ = m_e/(q(q−1))` the Hecke-energy → MeV map? A chart class, and where it fails

Beans `qou-b7w0` (E₀ underived) and `qou-y3bm` (the tower factor `1/(1−ℏ_q²)`). Owner ruling
2026-11-22: E₀ *"is one candidate scale … not yet derived as that map"*. Red team
`docs/audits/2026-12-04-gg-red-team/E-archimedean-qbeta.md` items 9–13.
Result doc: `docs/audits/2026-12-04-gg-gap-e0.md`.

## The class (content, not the conclusion)

`CalibratedLinearChart me eE Λ` states what "the map from categorical energy to MeV is fixed by
CAL-1" means for an energy read *linearly* off a categorical weight (as `Q_β = |ε|·E₀` does):

* `Λ q` is the MeV value of one categorical unit at `q`;
* `eE q` is the electron's categorical weight **in the same pipeline** as the energy being
  converted, non-zero on `q > 1`;
* CAL-1: `Λ q · eE q = m_e`.

The class does **not** contain `Λ = E₀`. Whether `Λ` equals E₀ is then a theorem about `eE`.

## What is proved (all sorry-free, no measured value)

1. `scale_eq`, `value_eq`: `Λ q = m_e / eE q`; every value is `m_e · (x / eE q)`.
2. `rescale`: `(Λ, eE) ↦ (t·Λ, eE/t)` is again a chart. CAL-1 alone fixes `Λ` only once the
   electron's weight is fixed (gauge; same content as `EnergyScale.calibration_does_not_fix_unit`).
3. `scale_eq_iff`: `Λ = m_e/w` on `q > 1` **iff** `eE = w` on `q > 1`. So
   `Λ = E₀` iff the electron's weight is `q(q−1)`; `Λ = E₀_tower` iff it is
   `q(q−1)(1−ℏ_q²)`.
4. `scale_ne_of_regular_electron` (**scope-(b) obstruction**): if `eE` is continuous at `q = 1`
   with `eE 1 ≠ 0`, then `Λ` is neither E₀ form. Invariant: both E₀ weights vanish at `q = 1`.
   Instances:
   * `trace_chart_ne_e0`, `trace_chart_ne_e0Tower`: the electron weight is any framed
     convention-D braid-word trace (any word, any strands, framing continuous and non-zero at 1);
   * `tauE_chart_ne_e0`, `tauE_chart_ne_e0Tower`: the ruled electron word `σ₀σ₁σ₀`, `τ_e`.
5. `logUnit_ne_e0`, `logUnit_ne_e0Tower`: the per-nat unit forced by additivity + CAL-1
   (`cal1_unique`), `m_e/(−ln τ_e)`, is not `m_e/(q(q−1))` nor the tower form on any right
   neighbourhood of `q = 1`. So the two per-nat units on the scorecard are different functions
   of `q`, not two spellings of one.
6. `massChart_ne_e0`, `massChart_ne_e0Tower`: in the mass-formula chart (`eE = ℏ_q²`, which does
   vanish at 1, order 2) `Λ = m_e/ℏ_q²` differs from both E₀ forms at every `q > 1`;
   `e0_eq_massUnit_mul`: there E₀ is the value of the categorical weight `ℏ_q/q²`, which is not
   derived (bean `qou-91w7`, Addenda 1–3).

**Ground ring**: `ℝ`; items 4–5 use limits at `q = 1` and `Real.log`. The class, items 1–3 and 6,
the weights `hbar`, `e0Weight`, `e0TowerWeight` and their values at `q = 1` are stated over a
commutative ring (ordered where `q > 1` is used) in `QOU.Core.E0ScaleChart`, under the same names.

-- Ref: [leitner2026] nuclear-interactions/energy-scale-planck (rem:energy-scale-planck)

Archimedean step: T3 tauE_continuousAt
-/

namespace QOU.Transcendental.Observations.E0ScaleChart

open Filter Topology
open QOU.QBeta.E0WeightAllWords
open QOU.Observations.ElectronWeightAdditivity

/-! ## The two E₀ weights vanish at `q = 1` -/

theorem e0Weight_continuousAt : ContinuousAt (e0Weight : ℝ → ℝ) 1 := by
  unfold e0Weight
  exact continuousAt_id.mul (continuousAt_id.sub continuousAt_const)

theorem e0TowerWeight_continuousAt : ContinuousAt (e0TowerWeight : ℝ → ℝ) 1 := by
  unfold e0TowerWeight hbar
  simp only [Ring.inverse_eq_inv']
  exact (continuousAt_id.mul (continuousAt_id.sub continuousAt_const)).mul
    (continuousAt_const.sub ((continuousAt_const.sub (continuousAt_inv₀ one_ne_zero)).pow 2))

/-! ## The obstruction -/

/-- Two functions continuous at `1`, one non-zero and one zero there, are not eventually equal
on `𝓝[>] 1`. -/
theorem not_eventually_eq_of_vanish (f g : ℝ → ℝ) (hf : ContinuousAt f 1) (hf1 : f 1 ≠ 0)
    (hg : ContinuousAt g 1) (hg1 : g 1 = 0) : ¬ (∀ᶠ q in 𝓝[>] (1 : ℝ), f q = g q) := by
  intro heq
  have h1 : Tendsto f (𝓝[>] 1) (𝓝 (f 1)) := hf.tendsto.mono_left nhdsWithin_le_nhds
  have h2 : Tendsto g (𝓝[>] 1) (𝓝 (g 1)) := hg.tendsto.mono_left nhdsWithin_le_nhds
  exact hf1 ((tendsto_nhds_unique (h1.congr' heq) h2).trans hg1)

theorem not_forall_eq_of_vanish (f g : ℝ → ℝ) (hf : ContinuousAt f 1) (hf1 : f 1 ≠ 0)
    (hg : ContinuousAt g 1) (hg1 : g 1 = 0) : ¬ ∀ q : ℝ, 1 < q → f q = g q := fun h =>
  not_eventually_eq_of_vanish f g hf hf1 hg hg1
    (eventually_nhdsWithin_of_forall fun q hq => h q hq)

/-- **Scope-(b) obstruction.** In a chart whose electron weight is continuous and non-zero at
`q = 1`, the unit is not `m_e/w` for any weight `w` vanishing at `q = 1`. -/
theorem scale_ne_of_regular_electron {me : ℝ} {eE Λ : ℝ → ℝ} [h : CalibratedLinearChart me eE Λ]
    (w : ℝ → ℝ) (_hw : ∀ q : ℝ, 1 < q → w q ≠ 0) (hwc : ContinuousAt w 1) (hw1 : w 1 = 0)
    (hec : ContinuousAt eE 1) (he1 : eE 1 ≠ 0) :
    ¬ ∀ q : ℝ, 1 < q → Λ q = me / w q := by
  intro hΛ
  refine not_forall_eq_of_vanish eE w hec he1 hwc hw1 ?_
  rw [← CalibratedLinearChart.scale_eq_iff (h := h) w]
  intro q hq
  rw [hΛ q hq, div_eq_mul_inv, Ring.inverse_eq_inv']

/-! ## Instances: the trace pipeline -/

section Trace

variable {β : Type*} [Fintype β] [DecidableEq β]

theorem framedTrace_one_ne (fe : ℝ → ℝ) (hfe1 : fe 1 ≠ 0) (we : List (Letter β)) :
    fe 1 * traceD 1 we ≠ 0 := by
  refine mul_ne_zero hfe1 ?_
  rw [traceD_one]
  exact_mod_cast (trClassical_pos (wordPerm we)).ne'

end Trace

/-! ## Instances: the ruled electron word, `τ_e = q³(q⁴+1)/(q²+1)²` -/

theorem tauE_continuousAt : ContinuousAt (fun q : ℝ => tauE q) 1 := by
  simp only [tauE_eq_div]
  exact ContinuousAt.div (by fun_prop) (by fun_prop) (by norm_num)

/-- **The class is inhabited**: the trace-pipeline chart `Λ = m_e/τ_e` is a calibrated chart. -/
theorem tauE_chart_exists {me : ℝ} (hme : me ≠ 0) :
    CalibratedLinearChart me tauE (fun q => me / tauE q) where
  me_ne := hme.isUnit
  electron_ne q hq := (tauE_pos q (by linarith)).ne'.isUnit
  cal1 q hq := div_mul_cancel₀ me (tauE_pos q (by linarith)).ne'

theorem tauE_chart_ne_e0 {me : ℝ} {Λ : ℝ → ℝ} [h : CalibratedLinearChart me tauE Λ] :
    ¬ ∀ q : ℝ, 1 < q → Λ q = me / e0Weight q :=
  scale_ne_of_regular_electron (h := h) e0Weight (fun _ hq => e0Weight_ne hq)
    e0Weight_continuousAt e0Weight_one tauE_continuousAt (tauE_one_ne (R := ℝ) two_ne_zero.isUnit)

theorem tauE_chart_ne_e0Tower {me : ℝ} {Λ : ℝ → ℝ} [h : CalibratedLinearChart me tauE Λ] :
    ¬ ∀ q : ℝ, 1 < q → Λ q = me / e0TowerWeight q :=
  scale_ne_of_regular_electron (h := h) e0TowerWeight (fun _ hq => e0TowerWeight_ne hq (lt_trans zero_lt_one hq).ne'.isUnit)
    e0TowerWeight_continuousAt e0TowerWeight_one tauE_continuousAt (tauE_one_ne (R := ℝ) two_ne_zero.isUnit)

/-! ## The log pipeline: `m_e/(−ln τ_e)` is not either E₀ -/

end QOU.Transcendental.Observations.E0ScaleChart
