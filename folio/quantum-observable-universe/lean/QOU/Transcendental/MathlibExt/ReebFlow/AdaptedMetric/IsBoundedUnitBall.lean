import MathlibExt.AdaptedMetric

/-!
# A Riemannian metric in which a given field is dual to a given form

Let `V` be a real vector bundle of finite rank over a σ-compact Hausdorff manifold, `a` a field of linear
forms on the fibres and `R` a section with `a R = 1`, both smooth in the trivialisations. Then there is a
smooth Riemannian metric `g` on `V` with `g (R, ·) = a` (`exists_metric`). In a trivialisation with
coordinates `c i` the metric is `a ⊗ a + ∑ i, f i ⊗ f i` with `f i = c i - c i (R) a`, and the metrics with
`g (R, ·) = a` form a convex set, so a partition of unity glues the local ones.

Step 1 of 2 of `QOU.Transcendental.MathlibExt.ReebFlow.AdaptedMetric`: one archimedean step per module.

Archimedean step: T3 isBounded_unitBall
-/

set_option autoImplicit false

open Bundle Set Topology Manifold ContDiff Bornology

noncomputable section

namespace MathlibExt.AdaptedMetric

section model

variable {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] {ι : Type*} [Fintype ι]
  (b : Module.Basis ι ℝ F) [FiniteDimensional ℝ F]

variable {p : (F →L[ℝ] ℝ) × F}

omit [Fintype ι] in
/-- The unit ball of a positive definite form on a finite-dimensional space is bounded. -/
theorem isBounded_unitBall (B : F →L[ℝ] F →L[ℝ] ℝ) (hB : ∀ u, u ≠ 0 → 0 < B u u) :
    IsBounded {u : F | B u u < 1} := by
  rcases subsingleton_or_nontrivial F with hF | hF
  · exact (Set.toFinite _).isBounded
  have hc : Continuous fun u : F => B u u := by fun_prop
  obtain ⟨u₀, hu₀, hmin⟩ := (isCompact_sphere (0 : F) 1).exists_isMinOn
    (NormedSpace.sphere_nonempty.2 zero_le_one) hc.continuousOn
  have hu₀' : u₀ ≠ 0 := by rintro rfl; simp at hu₀
  set c := B u₀ u₀ with hcdef
  have hc0 : 0 < c := hB _ hu₀'
  have key : ∀ u : F, c * ‖u‖ ^ 2 ≤ B u u := fun u => by
    rcases eq_or_ne u 0 with rfl | hu
    · simp
    · have hn : ‖u‖ ≠ 0 := norm_ne_zero_iff.2 hu
      have h1 : ‖u‖⁻¹ • u ∈ Metric.sphere (0 : F) 1 := by
        rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ hn]
      have h2 : c ≤ B (‖u‖⁻¹ • u) (‖u‖⁻¹ • u) := hmin h1
      simp only [map_smul, ContinuousLinearMap.smul_apply, smul_eq_mul] at h2
      have h3 : B u u = ‖u‖ ^ 2 * (‖u‖⁻¹ * (‖u‖⁻¹ * B u u)) := by field_simp
      rw [h3, mul_comm]
      exact mul_le_mul_of_nonneg_left h2 (by positivity)
  refine (Metric.isBounded_closedBall (x := (0 : F)) (r := 1 + 1 / c)).subset fun u hu => ?_
  rw [mem_closedBall_zero_iff]
  have h1 := (key u).trans_lt hu
  have h2 : ‖u‖ ^ 2 < 1 / c := by rw [lt_div_iff₀ hc0, mul_comm]; exact h1
  nlinarith [norm_nonneg u, sq_nonneg (‖u‖ - 1), one_div_pos.2 hc0]

end model

end MathlibExt.AdaptedMetric

end
