import QOU.Transcendental.MathlibExt.LatticeGreen.AeNeZero
import QOU.Transcendental.MathlibExt.LatticeGreen.IntegralMFourier
import QOU.Transcendental.MathlibExt.LatticeGreen.IntegrableMFourierMul
import Mathlib.MeasureTheory.Function.ContinuousMapDense

/-!
# The Riemann–Lebesgue lemma on the torus

Trigonometric polynomials are dense in the integrable functions, and for them the coefficients
vanish outside a finite set.

Step of `QOU.Transcendental.MathlibExt.LatticeGreen`; bean qou-pddf.

Archimedean step: T3 tendsto_integral_mFourier_mul
-/

set_option autoImplicit false

namespace LatticeGreen

open MeasureTheory UnitAddTorus Set Filter Topology

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- **The Riemann–Lebesgue lemma on the torus.** -/
theorem tendsto_integral_mFourier_mul {f : UnitAddTorus ι → ℂ} (hf : Integrable f) :
    Tendsto (fun v : ι → ℤ => ∫ x, mFourier v x * f x) cofinite (𝓝 0) := by
  haveI : IsProbabilityMeasure (volume : Measure (UnitAddTorus ι)) :=
    inferInstanceAs (IsProbabilityMeasure (Measure.pi fun _ : ι => (volume : Measure UnitAddCircle)))
  have hspan : ∀ g ∈ Submodule.span ℂ (range (mFourier (d := ι))),
      ∀ᶠ v : ι → ℤ in cofinite, ∫ x, mFourier v x * g x = 0 := fun g hg => by
    have hi : ∀ (v : ι → ℤ) (g : C(UnitAddTorus ι, ℂ)), Integrable fun x => mFourier v x * g x :=
      fun v g => (map_continuous (mFourier v * g)).integrable_of_hasCompactSupport
        (HasCompactSupport.of_compactSpace _)
    induction hg using Submodule.span_induction with
    | mem g hg =>
      obtain ⟨n, rfl⟩ := hg
      have : ∀ᶠ v : ι → ℤ in cofinite, v ≠ -n := by simp [eventually_cofinite]
      filter_upwards [this] with v hv
      simp only [← mFourier_add]
      rw [integral_mFourier, if_neg fun h => hv (eq_neg_of_add_eq_zero_left h)]
    | zero => simp
    | add g h _ _ ihg ihh =>
      filter_upwards [ihg, ihh] with v h1 h2
      simp only [ContinuousMap.add_apply, mul_add]
      rw [integral_add (hi v g) (hi v h), h1, h2, add_zero]
    | smul c g _ ih =>
      filter_upwards [ih] with v h1
      simp only [ContinuousMap.smul_apply, smul_eq_mul, mul_left_comm _ c]
      rw [integral_const_mul, h1, mul_zero]
  rw [Metric.tendsto_nhds]
  intro ε hε
  obtain ⟨g, hg, hgi⟩ := hf.exists_boundedContinuous_integral_sub_le (half_pos (half_pos hε))
  obtain ⟨p, hp, hgp⟩ : ∃ p ∈ Submodule.span ℂ (range (mFourier (d := ι))),
      dist g.toContinuousMap p < ε / 4 :=
    Metric.mem_closure_iff.1 (by
      have : g.toContinuousMap ∈ (Submodule.span ℂ (range (mFourier (d := ι)))).topologicalClosure := by
        rw [span_mFourier_closure_eq_top]; trivial
      exact this) _ (by positivity)
  have hpi : Integrable p := (map_continuous p).integrable_of_hasCompactSupport
    (HasCompactSupport.of_compactSpace _)
  filter_upwards [hspan p hp] with v hv
  rw [dist_zero_right]
  have h1 : ∫ x, mFourier v x * f x = ∫ x, mFourier v x * (f x - p x) := by
    simp only [mul_sub]
    rw [integral_sub (integrable_mFourier_mul v hf) (integrable_mFourier_mul v hpi), hv, sub_zero]
  have h2 : ∀ x, ‖mFourier v x * (f x - p x)‖ ≤ ‖f x - g x‖ + ε / 4 := fun x => by
    rw [norm_mul]
    have e1 : ‖mFourier v x‖ ≤ 1 := ((mFourier v).norm_coe_le_norm x).trans mFourier_norm.le
    have e2 : ‖g x - p x‖ ≤ ε / 4 := by
      rw [← dist_eq_norm]; exact (ContinuousMap.dist_apply_le_dist (f := g.toContinuousMap) x).trans hgp.le
    calc _ ≤ ‖f x - p x‖ := mul_le_of_le_one_left (norm_nonneg _) e1
      _ ≤ ‖f x - g x‖ + ‖g x - p x‖ := norm_sub_le_norm_sub_add_norm_sub _ _ _
      _ ≤ _ := by gcongr
  have h3 : Integrable fun x => ‖f x - g x‖ + ε / 4 := (hf.sub hgi).norm.add (integrable_const _)
  rw [h1]
  refine (norm_integral_le_of_norm_le h3 (Eventually.of_forall h2)).trans_lt ?_
  have h4 : Integrable fun x => ‖f x - g x‖ := (hf.sub hgi).norm
  rw [integral_add h4 (integrable_const _)]
  have h5 : (volume : Measure (UnitAddTorus ι)).real univ = 1 := by simp [Measure.real]
  rw [integral_const, h5, one_smul]
  linarith

end LatticeGreen
