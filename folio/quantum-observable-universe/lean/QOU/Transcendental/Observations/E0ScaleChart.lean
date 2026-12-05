import QOU.Transcendental.Nuclear.E0WeightAllWordsReal
import QOU.Observations.ElectronWeightAdditivity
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

**Ground ring**: `ℝ`; items 4–5 use limits at `q = 1` and `Real.log`.

-- Ref: [leitner2026] nuclear-interactions/energy-scale-planck (rem:energy-scale-planck)
-/

namespace QOU.Transcendental.Observations.E0ScaleChart

open Filter Topology
open QOU.QBeta.E0WeightAllWords
open QOU.Observations.ElectronWeightAdditivity

/-- `ℏ_q = 1 − q⁻¹`. -/
noncomputable def hbar (q : ℝ) : ℝ := 1 - q⁻¹

/-- The electron weight that makes `m_e / w` the order-zero `E₀ = m_e/(q(q−1))`. -/
def e0Weight (q : ℝ) : ℝ := q * (q - 1)

/-- The electron weight that makes `m_e / w` the tower-summed `E₀ = m_e/(q(q−1)(1−ℏ_q²))`. -/
noncomputable def e0TowerWeight (q : ℝ) : ℝ := q * (q - 1) * (1 - hbar q ^ 2)

/-- **A linear energy chart calibrated by CAL-1 in one pipeline.** `Λ q`: MeV per categorical
unit; `eE q`: the electron's categorical weight in the same pipeline; CAL-1: `Λ·eE = m_e`. -/
class CalibratedLinearChart (me : ℝ) (eE Λ : ℝ → ℝ) : Prop where
  me_ne : me ≠ 0
  electron_ne : ∀ q : ℝ, 1 < q → eE q ≠ 0
  cal1 : ∀ q : ℝ, 1 < q → Λ q * eE q = me

namespace CalibratedLinearChart

variable {me : ℝ} {eE Λ : ℝ → ℝ}

/-- **CAL-1 fixes the unit from the electron's weight.** -/
theorem scale_eq [h : CalibratedLinearChart me eE Λ] {q : ℝ} (hq : 1 < q) :
    Λ q = me / eE q := by
  rw [eq_div_iff (h.electron_ne q hq)]
  exact h.cal1 q hq

/-- **Every value is `m_e` times a ratio to the electron.** -/
theorem value_eq [h : CalibratedLinearChart me eE Λ] {q : ℝ} (hq : 1 < q) (x : ℝ) :
    Λ q * x = me * (x / eE q) := by
  rw [scale_eq (h := h) hq]
  ring

/-- **Gauge.** Rescaling the unit by `t` and the weight by `1/t` gives another chart. -/
theorem rescale (h : CalibratedLinearChart me eE Λ) {t : ℝ} (ht : t ≠ 0) :
    CalibratedLinearChart me (fun q => eE q / t) (fun q => t * Λ q) where
  me_ne := h.me_ne
  electron_ne q hq := div_ne_zero (h.electron_ne q hq) ht
  cal1 q hq := by
    have e : t * Λ q * (eE q / t) = Λ q * eE q * (t / t) := by ring
    rw [e, div_self ht, mul_one]
    exact h.cal1 q hq

/-- **The unit is `m_e/w` exactly when the electron's weight is `w`.** -/
theorem scale_eq_iff [h : CalibratedLinearChart me eE Λ] (w : ℝ → ℝ)
    (hw : ∀ q : ℝ, 1 < q → w q ≠ 0) :
    (∀ q : ℝ, 1 < q → Λ q = me / w q) ↔ (∀ q : ℝ, 1 < q → eE q = w q) := by
  constructor
  · intro hΛ q hq
    have h1 := scale_eq (h := h) hq
    rw [hΛ q hq, div_eq_div_iff (hw q hq) (h.electron_ne q hq)] at h1
    exact mul_left_cancel₀ h.me_ne h1
  · intro hE q hq
    rw [scale_eq (h := h) hq, hE q hq]

end CalibratedLinearChart

/-! ## The two E₀ weights vanish at `q = 1` -/

theorem hbar_pos_lt_one {q : ℝ} (hq : 1 < q) : 0 < hbar q ∧ hbar q < 1 := by
  have hi : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hi0 : 0 < q⁻¹ := inv_pos.2 (by linarith)
  unfold hbar
  constructor <;> linarith

theorem e0Weight_ne {q : ℝ} (hq : 1 < q) : e0Weight q ≠ 0 := by
  unfold e0Weight
  exact (mul_pos (by linarith) (by linarith)).ne'

theorem e0TowerWeight_ne {q : ℝ} (hq : 1 < q) : e0TowerWeight q ≠ 0 := by
  obtain ⟨h0, h1⟩ := hbar_pos_lt_one hq
  have hs : 0 < 1 - hbar q ^ 2 := by nlinarith
  unfold e0TowerWeight
  exact (mul_pos (mul_pos (by linarith) (by linarith)) hs).ne'

theorem e0Weight_continuousAt : ContinuousAt e0Weight 1 := by
  unfold e0Weight
  exact continuousAt_id.mul (continuousAt_id.sub continuousAt_const)

theorem e0TowerWeight_continuousAt : ContinuousAt e0TowerWeight 1 := by
  unfold e0TowerWeight hbar
  exact (continuousAt_id.mul (continuousAt_id.sub continuousAt_const)).mul
    (continuousAt_const.sub ((continuousAt_const.sub (continuousAt_inv₀ one_ne_zero)).pow 2))

theorem e0Weight_one : e0Weight 1 = 0 := by unfold e0Weight; norm_num

theorem e0TowerWeight_one : e0TowerWeight 1 = 0 := by unfold e0TowerWeight; norm_num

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
    (w : ℝ → ℝ) (hw : ∀ q : ℝ, 1 < q → w q ≠ 0) (hwc : ContinuousAt w 1) (hw1 : w 1 = 0)
    (hec : ContinuousAt eE 1) (he1 : eE 1 ≠ 0) :
    ¬ ∀ q : ℝ, 1 < q → Λ q = me / w q := by
  rw [CalibratedLinearChart.scale_eq_iff (h := h) w hw]
  exact not_forall_eq_of_vanish eE w hec he1 hwc hw1

/-! ## Instances: the trace pipeline -/

section Trace

variable {β : Type*} [Fintype β] [DecidableEq β]

theorem framedTrace_continuousAt (fe : ℝ → ℝ) (hfe : ContinuousAt fe 1)
    (we : List (Letter β)) : ContinuousAt (fun q => fe q * traceD q we) 1 :=
  hfe.mul (traceD_continuousAt_one we)

theorem framedTrace_one_ne (fe : ℝ → ℝ) (hfe1 : fe 1 ≠ 0) (we : List (Letter β)) :
    fe 1 * traceD 1 we ≠ 0 := by
  refine mul_ne_zero hfe1 ?_
  rw [traceD_one]
  exact_mod_cast (trClassical_pos (wordPerm we)).ne'

/-- **No framed-trace electron weight makes `Λ = E₀ = m_e/(q(q−1))`.** -/
theorem trace_chart_ne_e0 {me : ℝ} {Λ : ℝ → ℝ} (fe : ℝ → ℝ) (hfe : ContinuousAt fe 1)
    (hfe1 : fe 1 ≠ 0) (we : List (Letter β))
    [h : CalibratedLinearChart me (fun q => fe q * traceD q we) Λ] :
    ¬ ∀ q : ℝ, 1 < q → Λ q = me / e0Weight q :=
  scale_ne_of_regular_electron (h := h) e0Weight (fun _ hq => e0Weight_ne hq)
    e0Weight_continuousAt e0Weight_one (framedTrace_continuousAt fe hfe we)
    (framedTrace_one_ne fe hfe1 we)

/-- **No framed-trace electron weight makes `Λ` the tower-summed `E₀`.** -/
theorem trace_chart_ne_e0Tower {me : ℝ} {Λ : ℝ → ℝ} (fe : ℝ → ℝ) (hfe : ContinuousAt fe 1)
    (hfe1 : fe 1 ≠ 0) (we : List (Letter β))
    [h : CalibratedLinearChart me (fun q => fe q * traceD q we) Λ] :
    ¬ ∀ q : ℝ, 1 < q → Λ q = me / e0TowerWeight q :=
  scale_ne_of_regular_electron (h := h) e0TowerWeight (fun _ hq => e0TowerWeight_ne hq)
    e0TowerWeight_continuousAt e0TowerWeight_one (framedTrace_continuousAt fe hfe we)
    (framedTrace_one_ne fe hfe1 we)

end Trace

/-! ## Instances: the ruled electron word, `τ_e = q³(q⁴+1)/(q²+1)²` -/

theorem tauE_continuousAt : ContinuousAt (fun q : ℝ => tauE q) 1 := by
  simp only [tauE_eq_div]
  exact ContinuousAt.div (by fun_prop) (by fun_prop) (by norm_num)

theorem tauE_one_ne : tauE (1 : ℝ) ≠ 0 := by rw [tauE_one]; norm_num

/-- **The class is inhabited**: the trace-pipeline chart `Λ = m_e/τ_e` is a calibrated chart. -/
theorem tauE_chart_exists {me : ℝ} (hme : me ≠ 0) :
    CalibratedLinearChart me tauE (fun q => me / tauE q) where
  me_ne := hme
  electron_ne q hq := (tauE_pos q (by linarith)).ne'
  cal1 q hq := div_mul_cancel₀ me (tauE_pos q (by linarith)).ne'

theorem tauE_chart_ne_e0 {me : ℝ} {Λ : ℝ → ℝ} [h : CalibratedLinearChart me tauE Λ] :
    ¬ ∀ q : ℝ, 1 < q → Λ q = me / e0Weight q :=
  scale_ne_of_regular_electron (h := h) e0Weight (fun _ hq => e0Weight_ne hq)
    e0Weight_continuousAt e0Weight_one tauE_continuousAt tauE_one_ne

theorem tauE_chart_ne_e0Tower {me : ℝ} {Λ : ℝ → ℝ} [h : CalibratedLinearChart me tauE Λ] :
    ¬ ∀ q : ℝ, 1 < q → Λ q = me / e0TowerWeight q :=
  scale_ne_of_regular_electron (h := h) e0TowerWeight (fun _ hq => e0TowerWeight_ne hq)
    e0TowerWeight_continuousAt e0TowerWeight_one tauE_continuousAt tauE_one_ne

/-! ## The log pipeline: `m_e/(−ln τ_e)` is not either E₀ -/

theorem negLogTauE_continuousAt : ContinuousAt (fun q : ℝ => -Real.log (tauE q)) 1 :=
  ((Real.continuousAt_log tauE_one_ne).comp tauE_continuousAt).neg

theorem negLogTauE_one_ne : -Real.log (tauE (1 : ℝ)) ≠ 0 := by
  rw [tauE_one, invOf_eq_inv, Real.log_inv, neg_neg]
  exact (Real.log_pos (by norm_num)).ne'

/-- `ln τ_e < 0` on `(1, 6/5)`, so the log unit is defined there. -/
theorem negLogTauE_pos {q : ℝ} (h1 : 1 < q) (h2 : q < 6 / 5) : 0 < -Real.log (tauE q) := by
  have hτ := tauE_pos q (by linarith)
  have hτ1 := tauE_lt_one q h1.le h2.le
  linarith [Real.log_neg hτ hτ1]

theorem logUnit_ne_aux {me : ℝ} (hme : me ≠ 0) (w : ℝ → ℝ) (hw : ∀ q : ℝ, 1 < q → w q ≠ 0)
    (hwc : ContinuousAt w 1) (hw1 : w 1 = 0) :
    ¬ ∀ᶠ q in 𝓝[>] (1 : ℝ), me / (-Real.log (tauE q)) = me / w q := by
  intro hev
  apply not_eventually_eq_of_vanish _ w negLogTauE_continuousAt negLogTauE_one_ne hwc hw1
  have hI : Set.Ioo (1 : ℝ) (6 / 5) ∈ 𝓝[>] (1 : ℝ) := Ioo_mem_nhdsGT (by norm_num)
  filter_upwards [hev, hI] with q hq hqI
  have hl := (negLogTauE_pos hqI.1 hqI.2).ne'
  rw [div_eq_div_iff hl (hw q hqI.1)] at hq
  exact (mul_left_cancel₀ hme hq).symm

/-- **The derived per-nat unit is not the order-zero E₀**, on any right neighbourhood of 1. -/
theorem logUnit_ne_e0 {me : ℝ} (hme : me ≠ 0) :
    ¬ ∀ᶠ q in 𝓝[>] (1 : ℝ), me / (-Real.log (tauE q)) = me / e0Weight q :=
  logUnit_ne_aux hme e0Weight (fun _ hq => e0Weight_ne hq) e0Weight_continuousAt e0Weight_one

/-- **The derived per-nat unit is not the tower-summed E₀** either. -/
theorem logUnit_ne_e0Tower {me : ℝ} (hme : me ≠ 0) :
    ¬ ∀ᶠ q in 𝓝[>] (1 : ℝ), me / (-Real.log (tauE q)) = me / e0TowerWeight q :=
  logUnit_ne_aux hme e0TowerWeight (fun _ hq => e0TowerWeight_ne hq)
    e0TowerWeight_continuousAt e0TowerWeight_one

/-! ## The mass-formula chart: electron weight `ℏ_q²` -/

theorem hbar_eq {q : ℝ} (hq : 1 < q) : hbar q = (q - 1) / q := by
  have hq0 : q ≠ 0 := by positivity
  unfold hbar
  field_simp

/-- At every `q > 1`, `ℏ_q² ≠ q(q−1)`. -/
theorem hbar_sq_ne_e0Weight {q : ℝ} (hq : 1 < q) : hbar q ^ 2 ≠ e0Weight q := by
  rw [hbar_eq hq]
  unfold e0Weight
  have hq0 : 0 < q := by linarith
  intro h
  rw [div_pow, div_eq_iff (by positivity)] at h
  -- (q-1)^2 = q(q-1) q^2, i.e. (q-1)((q-1) - q^3) = 0 with q - 1 > 0 and q^3 > q - 1
  have hq1 : 0 < q - 1 := by linarith
  have hc : q - 1 < q * q ^ 2 := by nlinarith
  nlinarith [mul_lt_mul_of_pos_left hc hq1]

/-- At every `q > 1`, `ℏ_q² ≠ q(q−1)(1−ℏ_q²)`. -/
theorem hbar_sq_ne_e0TowerWeight {q : ℝ} (hq : 1 < q) : hbar q ^ 2 ≠ e0TowerWeight q := by
  unfold e0TowerWeight
  rw [hbar_eq hq]
  have hq0 : 0 < q := by linarith
  have hq1 : 0 < q - 1 := by linarith
  intro h
  have hq0' : q ≠ 0 := hq0.ne'
  field_simp at h
  -- after clearing: a polynomial identity with no root on q > 1
  nlinarith [mul_pos hq1 hq0, mul_pos (mul_pos hq1 hq0) hq0, pow_pos hq0 3, pow_pos hq0 4,
    pow_pos hq1 2, pow_pos hq1 3]

theorem massChart_ne_e0 {me : ℝ} {Λ : ℝ → ℝ}
    [h : CalibratedLinearChart me (fun q => hbar q ^ 2) Λ] :
    ¬ ∀ q : ℝ, 1 < q → Λ q = me / e0Weight q := by
  rw [CalibratedLinearChart.scale_eq_iff (h := h) e0Weight (fun _ hq => e0Weight_ne hq)]
  intro hE
  exact hbar_sq_ne_e0Weight (by norm_num : (1 : ℝ) < 2) (hE 2 (by norm_num))

theorem massChart_ne_e0Tower {me : ℝ} {Λ : ℝ → ℝ}
    [h : CalibratedLinearChart me (fun q => hbar q ^ 2) Λ] :
    ¬ ∀ q : ℝ, 1 < q → Λ q = me / e0TowerWeight q := by
  rw [CalibratedLinearChart.scale_eq_iff (h := h) e0TowerWeight
    (fun _ hq => e0TowerWeight_ne hq)]
  intro hE
  exact hbar_sq_ne_e0TowerWeight (by norm_num : (1 : ℝ) < 2) (hE 2 (by norm_num))

/-- **In the mass chart E₀ is the value of the weight `ℏ_q/q²`, not the unit.** -/
theorem e0_eq_massUnit_mul {me : ℝ} {Λ : ℝ → ℝ}
    [h : CalibratedLinearChart me (fun q => hbar q ^ 2) Λ] {q : ℝ} (hq : 1 < q) :
    me / e0Weight q = Λ q * (hbar q / q ^ 2) := by
  rw [CalibratedLinearChart.scale_eq (h := h) hq, hbar_eq hq]
  unfold e0Weight
  have hq0 : q ≠ 0 := by positivity
  have hq1 : q - 1 ≠ 0 := sub_ne_zero.2 (ne_of_gt hq)
  field_simp

end QOU.Transcendental.Observations.E0ScaleChart
