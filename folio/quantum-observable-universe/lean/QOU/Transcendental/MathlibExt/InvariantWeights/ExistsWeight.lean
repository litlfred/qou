import Mathlib.Analysis.SpecialFunctions.SmoothTransition
import QOU.Transcendental.MathlibExt.EquivariantDecomposition

/-!
# An approximate identity that is invariant under conjugation, step 1 of 3: `exists_weight`

The overview is in `QOU.Transcendental.MathlibExt.InvariantWeights`.

Archimedean step: T3 `EquivariantDecomposition.exists_weight`
-/

namespace MathlibExt.EquivariantDecomposition

open Set Function MeasureTheory Filter UnitsMeasurable SmoothVectors
open scoped ContDiff Topology

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A]
  [NormedAddCommGroup H] [NormedSpace ℝ H] {π : Aˣ →* (H →L[ℝ] H)} {U : Subgroup Aˣ}
  [MeasurableSpace A] [BorelSpace A] {l : Measure Aˣ} [FiniteDimensional ℝ A]
  [IsFiniteMeasureOnCompacts l]

/-- A weight of total mass `1` that vanishes far from `1`. -/
theorem exists_weight [l.IsOpenPosMeasure] {Q : A → ℝ} (hQ : ContDiff ℝ ∞ Q) (hQ₀ : Q 0 = 0)
    (hQU : ∀ k ∈ U, ∀ x : A, Q (k * x * ↑k⁻¹) = Q x) {c : ℝ} (hc : 0 < c)
    (hQc : ∀ x, c * ‖x‖ ^ 2 ≤ Q x) {ε : ℝ} (hε : 0 < ε) :
    ∃ w : Weight U, (∀ x, 0 ≤ w.f x) ∧ ∫ g : Aˣ, w.f g ∂l = 1 ∧ w.K ⊆ Metric.ball 1 ε := by
  have := borelSpace_units (A := A)
  have : ProperSpace A := FiniteDimensional.proper_real A
  obtain ⟨δ, hδ, hδ'⟩ := Metric.isOpen_iff.1
    ((isOpen_isUnit A).inter Metric.isOpen_ball) 1 ⟨isUnit_one, Metric.mem_ball_self hε⟩
  let r : ℝ := c * (δ / 2) ^ 2
  have hr : 0 < r := by positivity
  let K : Set A := {x | Q (x - 1) ≤ r}
  have hKb : K ⊆ Metric.closedBall 1 (δ / 2) := fun x hx => by
    rw [Metric.mem_closedBall, dist_eq_norm]
    exact (pow_le_pow_iff_left₀ (norm_nonneg _) (half_pos hδ).le two_ne_zero).1 (le_of_mul_le_mul_left ((hQc _).trans hx) hc)
  have hKb' : K ⊆ Metric.ball 1 δ := hKb.trans (Metric.closedBall_subset_ball (half_lt_self hδ))
  have hK : IsCompact K := (isCompact_closedBall (1 : A) (δ / 2)).of_isClosed_subset
    (isClosed_le (hQ.continuous.comp (continuous_id.sub continuous_const)) continuous_const) hKb
  let f : A → ℝ := fun x => Real.smoothTransition (1 - r⁻¹ * Q (x - 1))
  have hf : ContDiff ℝ ∞ f := Real.smoothTransition.contDiff.comp
    (contDiff_const.sub (contDiff_const.mul (hQ.comp (contDiff_id.sub contDiff_const))))
  have hfK (x : A) (hx : x ∉ K) : f x = 0 := by
    refine Real.smoothTransition.zero_of_nonpos ?_
    have h : 1 ≤ r⁻¹ * Q (x - 1) := by
      rw [← inv_mul_cancel₀ hr.ne']
      exact mul_le_mul_of_nonneg_left (not_le.1 hx).le (inv_nonneg.2 hr.le)
    linarith
  have hKu : K ⊆ {x | IsUnit x} := fun x hx => (hδ' (hKb' hx)).1
  have hcs : HasCompactSupport fun g : Aˣ => f g :=
    HasCompactSupport.intro ((Units.isOpenEmbedding_val (R := A)).isInducing.isCompact_preimage'
      hK fun x hx => hKu hx) fun w hw => hfK w hw
  have hpos : 0 < ∫ g : Aˣ, f g ∂l := by
    refine (hf.continuous.comp Units.continuous_val).integral_pos_of_hasCompactSupport_nonneg_nonzero
      (x := 1) hcs (fun _ => Real.smoothTransition.nonneg _) ?_
    change Real.smoothTransition (1 - r⁻¹ * Q (((1 : Aˣ) : A) - 1)) ≠ 0
    rw [Units.val_one, sub_self, hQ₀, mul_zero, sub_zero, Real.smoothTransition.one]
    exact one_ne_zero
  refine ⟨⟨fun x => (∫ g : Aˣ, f g ∂l)⁻¹ * f x, K, contDiff_const.mul hf, hK, hKu,
    fun x hx => (congrArg _ (hfK x hx)).trans (mul_zero _), fun k hk x => ?_⟩, fun x => ?_, ?_,
    fun x hx => (hδ' (hKb' hx)).2⟩
  · have h : (k : A) * x * ↑k⁻¹ - 1 = k * (x - 1) * ↑k⁻¹ := by
      rw [mul_sub, sub_mul, mul_one, k.mul_inv]
    change _ * Real.smoothTransition (1 - r⁻¹ * Q ((k : A) * x * ↑k⁻¹ - 1)) = _
    rw [h, hQU k hk]
  · exact mul_nonneg (inv_nonneg.2 hpos.le) (Real.smoothTransition.nonneg _)
  · rw [integral_const_mul, inv_mul_cancel₀ hpos.ne']

end MathlibExt.EquivariantDecomposition
