import QOU.Transcendental.BraidKnotOctonion.SU2GnomonicChart.CoframeZero

/-!
# The gnomonic chart of `S³ = SU(2)`

The chart `q ↦ Im q / Re q` maps the open half `Re q > 0` of the unit quaternions onto `ℝ³`. Its
inverse is `u ↦ (1 + u) / √(1 + |u|²)`. The left multiplication by `p` in this chart is

  `u ↦ (Re p · u + Im p + Im p × u) / (Re p − Im p · u)`,

so it is smooth (`contDiffOn_mul`). The left-invariant coframe is
`w ↦ (w − u × w) / (1 + |u|²)` (`hasFDerivAt_coframe`), with derivative `−a × w` at `0`
(`fderiv_coframe`). The space `S³` is connected.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §2.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.fderiv_coframe`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped ContDiff Topology
open MathlibExt.DotCross

set_option synthInstance.maxHeartbeats 200000 in
theorem fderiv_coframe : fderiv ℝ coframe 0 = -crossL := by
  have h0 : (1 : ℝ) + dotL (0 : V3) 0 ≠ 0 := by simp
  have h1 : HasFDerivAt (fun u : V3 => 1 + dotL u u) (0 : V3 →L[ℝ] ℝ) 0 := by
    refine ((dotL.hasFDerivAt (x := (0 : V3))).clm_apply (hasFDerivAt_id 0)
      |>.const_add 1).congr_fderiv ?_
    ext1 v; simp
  have h2 := ((hasDerivAt_inv h0).comp_hasFDerivAt (0 : V3) h1).smul
    ((crossL.hasFDerivAt (x := (0 : V3))).const_sub (ContinuousLinearMap.id ℝ V3))
  refine (h2.congr_fderiv ?_).fderiv
  ext1 v; simp

/-- `SU(2) = S³` is connected. -/
instance : ConnectedSpace (SU 2) := by
  have hn : ∀ x : Metric.sphere (0 : EuclideanSpace ℝ (Fin 4)) 1, x.1 0 * x.1 0 +
      dotProduct ![x.1 1, x.1 2, x.1 3] ![x.1 1, x.1 2, x.1 3] = 1 := fun x => by
    have h := EuclideanSpace.norm_sq_eq x.1
    rw [mem_sphere_zero_iff_norm.1 x.2, Fin.sum_univ_four] at h
    simp only [Real.norm_eq_abs, sq_abs] at h
    simp only [dotProduct, Fin.sum_univ_three]
    change _ + (x.1 1 * x.1 1 + x.1 2 * x.1 2 + x.1 3 * x.1 3) = 1
    linear_combination -h
  have hx : ∀ i, Continuous fun x : Metric.sphere (0 : EuclideanSpace ℝ (Fin 4)) 1 => x.1 i :=
    fun i => (EuclideanSpace.proj (𝕜 := ℝ) i).continuous.comp continuous_subtype_val
  have hc := continuous_mk (hx 0) (v := fun x => ![x.1 1, x.1 2, x.1 3])
    (continuous_pi fun i => by fin_cases i; exacts [hx 1, hx 2, hx 3]) hn
  have hS : ConnectedSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 4)) 1) :=
    isConnected_iff_connectedSpace.1 (isConnected_sphere (by
      rw [← Module.finrank_eq_rank, finrank_euclideanSpace_fin]; norm_num) _ zero_le_one)
  refine Function.Surjective.connectedSpace (fun p => ?_) hc
  have hp : re p ^ 2 + (im p 0 ^ 2 + im p 1 ^ 2 + im p 2 ^ 2) = 1 := by
    have h := norm p
    simp only [dotProduct, Fin.sum_univ_three] at h
    linear_combination h
  refine ⟨⟨WithLp.toLp 2 ![re p, im p 0, im p 1, im p 2], ?_⟩, ext rfl ?_⟩
  · rw [mem_sphere_zero_iff_norm, ← sq_eq_sq₀ (norm_nonneg _) zero_le_one,
      EuclideanSpace.norm_sq_eq, Fin.sum_univ_four]
    simp only [Real.norm_eq_abs, sq_abs]
    change re p ^ 2 + im p 0 ^ 2 + im p 1 ^ 2 + im p 2 ^ 2 = 1 ^ 2
    linear_combination hp
  · rw [im_mk]
    funext i; fin_cases i <;> rfl

end QOU.Eightfold.ButruilleNK.SU2
