import QOU.Transcendental.BraidsAndKnots.Flat2D.IsFlatOnForm

/-!
# `Flat2D`, step 11 of 15: `exists_reference2`

Split from `QOU.Transcendental.BraidsAndKnots.Flat2D` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Flat2D.lean`.

Archimedean step: T3 exists_reference2
-/

set_option autoImplicit false
namespace QOU.KZ.Flat2D
open Set Filter Topology _root_.KZHolonomy
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]

/-- **Reference solution.** A flat connection `fa da + fb db` (continuous derivatives) on an
open domain star-shaped about `c` has a fundamental solution `N`, `dN = (fa da + fb db) N`,
invertible on `D` and with `N c = 1` (radial transport). -/
theorem exists_reference2 {fa fb : ℝ × ℝ → R} {fa' fb' : ℝ × ℝ → (ℝ × ℝ →L[ℝ] R)}
    {D : Set (ℝ × ℝ)} {c : ℝ × ℝ}
    (hD : IsOpen D) (hstar : StarConvex ℝ c D)
    (hfa : ∀ p ∈ D, HasFDerivAt fa (fa' p) p) (hfb : ∀ p ∈ D, HasFDerivAt fb (fb' p) p)
    (hca : ContinuousOn fa' D) (hcb : ContinuousOn fb' D)
    (hflat : ∀ p ∈ D, fb' p (1, 0) - fa' p (0, 1) = fa p * fb p - fb p * fa p) :
    ∃ N : ℝ × ℝ → R,
      (∀ p ∈ D, HasFDerivAt N ((ContinuousLinearMap.mul ℝ R).flip (N p) ∘L form fa fb p) p) ∧
      (∀ p ∈ D, IsUnit (N p)) ∧ N c = 1 := by
  have hfl := isFlatOn_form hfa hfb hca hcb hflat
  refine ⟨radialTransport (form fa fb) c, fun p hp => ?_,
    fun p hp => isUnit_radialTransport hstar hfl hp, ?_⟩
  · exact hasFDerivAt_radialTransport hD hfl (fun t ht => seg_mem_of_starConvex hstar hp ht)
  · have hX : ContinuousOn (radialX (form fa fb) c c) (Icc 0 1) := by
      unfold radialX; simp only [sub_self, map_zero]; exact continuousOn_const
    have hU : IsFundSol (radialX (form fa fb) c c) (fun _ => (1 : R)) := by
      refine ⟨rfl, fun t _ => ?_⟩
      unfold radialX; simp only [sub_self, map_zero, zero_mul]
      exact hasDerivWithinAt_const _ _ _
    rw [radialTransport_eq hX hU]

end QOU.KZ.Flat2D
