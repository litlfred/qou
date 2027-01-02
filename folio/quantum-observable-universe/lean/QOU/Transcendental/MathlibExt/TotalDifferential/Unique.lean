import QOU.Transcendental.MathlibExt.KillingRigidity.EqZeroOfNormFderivLe

/-!
# Solutions of a total differential equation are unique

The overview is in `QOU.Transcendental.MathlibExt.TotalDifferential`. No integrability is needed.

Archimedean step: T3 `MathlibExt.TotalDifferential.solution_unique`
-/

namespace MathlibExt.TotalDifferential

open Filter Topology Metric

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F]

/-- **Solutions of a total differential equation are unique.** -/
theorem solution_unique {A : E × F → E →L[ℝ] F} {u u' : E → F} {a : E}
    (hA : ContDiffAt ℝ 1 A (a, u a)) (h : u a = u' a)
    (hu : ∀ᶠ t in 𝓝 a, HasFDerivAt u (A (t, u t)) t)
    (hu' : ∀ᶠ t in 𝓝 a, HasFDerivAt u' (A (t, u' t)) t) : u =ᶠ[𝓝 a] u' := by
  obtain ⟨K, s, hs, hK⟩ := hA.exists_lipschitzOnWith
  have t1 : Tendsto (fun t => (t, u t)) (𝓝 a) (𝓝 (a, u a)) :=
    (continuousAt_id.prodMk hu.self_of_nhds.continuousAt).tendsto
  have t2 : Tendsto (fun t => (t, u' t)) (𝓝 a) (𝓝 (a, u a)) := by
    rw [h]; exact (continuousAt_id.prodMk hu'.self_of_nhds.continuousAt).tendsto
  obtain ⟨r, hr, k⟩ := Metric.eventually_nhds_iff_ball.mp
    ((hu.and hu').and ((t1.eventually hs).and (t2.eventually hs)))
  refine Metric.eventually_nhds_iff_ball.mpr ⟨r, hr, fun t ht => sub_eq_zero.mp ?_⟩
  refine LocalAction.eq_zero_of_norm_fderiv_le (f := fun t => u t - u' t) (K := K)
    (fun t ht => (k t ht).1.1.sub (k t ht).1.2) (fun t ht => ?_) (sub_eq_zero.mpr h) ht
  have := hK.norm_sub_le (k t ht).2.1 (k t ht).2.2
  rwa [Prod.mk_sub_mk, sub_self, Prod.norm_mk, norm_zero, max_eq_right (norm_nonneg _)] at this

end MathlibExt.TotalDifferential
