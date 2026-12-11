import QOU.Transcendental.BraidsAndKnots.Flat2D.ExistsReference2

/-!
# `Flat2D`, step 12 of 15: `exists_reference2_isSol2`

Split from `QOU.Transcendental.BraidsAndKnots.Flat2D` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Flat2D.lean`.

Archimedean step: T3 exists_reference2_isSol2
-/

set_option autoImplicit false
namespace QOU.KZ.Flat2D
open Set Filter Topology _root_.KZHolonomy
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]

/-- `exists_reference2` in the form of `IsSol2`. -/
theorem exists_reference2_isSol2 {fa fb : ℝ × ℝ → R} {fa' fb' : ℝ × ℝ → (ℝ × ℝ →L[ℝ] R)}
    {D : Set (ℝ × ℝ)} {c : ℝ × ℝ}
    (hD : IsOpen D) (hstar : StarConvex ℝ c D)
    (hfa : ∀ p ∈ D, HasFDerivAt fa (fa' p) p) (hfb : ∀ p ∈ D, HasFDerivAt fb (fb' p) p)
    (hca : ContinuousOn fa' D) (hcb : ContinuousOn fb' D)
    (hflat : ∀ p ∈ D, fb' p (1, 0) - fa' p (0, 1) = fa p * fb p - fb p * fa p) :
    ∃ N : ℝ × ℝ → R, IsSol2 fa fb N D ∧ (∀ p ∈ D, IsUnit (N p)) ∧ N c = 1 := by
  obtain ⟨N, hN, hu, hc⟩ := exists_reference2 hD hstar hfa hfb hca hcb hflat
  refine ⟨N, ?_, hu, hc⟩
  have h := isSol2_comp (ψ := id) (ψa := fun _ => (1, 0)) (ψb := fun _ => (0, 1)) hN
    (fun q hq => hq) (fun q _ => (hasDerivAt_id q.1).prodMk (hasDerivAt_const q.1 q.2))
    (fun q _ => (hasDerivAt_const q.2 q.1).prodMk (hasDerivAt_id q.2))
  simpa using h

end QOU.KZ.Flat2D
