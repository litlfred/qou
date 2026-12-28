import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler.FderivMetric

/-!
# Invariant nearly Kähler structures on homogeneous spaces, step 29 of 30: `fderiv_endo`

The overview is in `QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.InvariantHermitian.fderiv_endo`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

namespace InvariantHermitian

variable {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M] {C : ChartedAction G M}
  (D : InvariantHermitian C)

theorem fderiv_endo (x : C.Space) (a v : E6) :
    fderiv ℝ (chartEndo (fun _ : C.Space => D.J₀) x v) 0 a =
      D.J₀ (fderiv ℝ D.Θ 0 a v) - fderiv ℝ D.Θ 0 a (D.J₀ v) := by
  rw [(D.endo_eventuallyEq x v).fderiv_eq]
  set K := fun u => (D.Θ u).inverse (D.J₀ (D.Θ u v)) with hK
  have h0 : K 0 = D.J₀ v := by
    rw [hK]
    simp only [D.Θ_zero]
    exact DFunLike.congr_fun (ContinuousLinearMap.inverse_equiv (ContinuousLinearEquiv.refl ℝ E6))
      (D.J₀ v)
  have h1 := ((D.contDiffAt_endo v).differentiableAt (by simp)).hasFDerivAt
  have h2 := (D.Θ_smooth.differentiableAt (by simp)).hasFDerivAt.clm_apply h1
  have h3 := D.J₀.hasFDerivAt.comp 0 (D.hasFDerivAt_coframe v)
  have h4 : (fun u => D.Θ u (K u)) =ᶠ[𝓝 0] fun u => D.J₀ (D.Θ u v) :=
    eventually_of_mem target_mem fun u hu => by
      obtain ⟨e, he⟩ := D.exists_equiv hu
      change D.Θ u ((D.Θ u).inverse (D.J₀ (D.Θ u v))) = D.J₀ (D.Θ u v)
      rw [← he, ContinuousLinearMap.inverse_equiv]
      exact e.apply_symm_apply _
  have h5 := DFunLike.congr_fun (h2.unique (h3.congr_of_eventuallyEq h4)) a
  have h6 : D.Θ 0 (fderiv ℝ K 0 a) + fderiv ℝ D.Θ 0 a (K 0) = D.J₀ (fderiv ℝ D.Θ 0 a v) := h5
  rw [h0, D.Θ_zero] at h6
  exact eq_sub_of_add_eq h6

end InvariantHermitian

end QOU.Eightfold.ButruilleNK
