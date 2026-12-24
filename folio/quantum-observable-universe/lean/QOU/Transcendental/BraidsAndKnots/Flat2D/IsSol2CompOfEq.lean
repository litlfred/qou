import QOU.Transcendental.BraidsAndKnots.Flat2D.IsSol2Comp

/-!
# `Flat2D`, step 5 of 15: `isSol2_comp_of_eq`

Split from `QOU.Transcendental.BraidsAndKnots.Flat2D` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Flat2D.lean`.

Archimedean step: T3 isSol2_comp_of_eq
-/

set_option autoImplicit false
namespace QOU.KZ.Flat2D
open Set Filter Topology _root_.KZHolonomy
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]

omit [CompleteSpace R] in
/-- `isSol2_comp` with the pulled-back coefficients supplied as given functions. -/
theorem isSol2_comp_of_eq {fa fb N Ga Gb : ℝ × ℝ → R} {D : Set (ℝ × ℝ)}
    (hN : ∀ p ∈ D, HasFDerivAt N ((ContinuousLinearMap.mul ℝ R).flip (N p) ∘L form fa fb p) p)
    {ψ : ℝ × ℝ → ℝ × ℝ} {ψa ψb : ℝ × ℝ → ℝ × ℝ} {T : Set (ℝ × ℝ)} (hT : ∀ q ∈ T, ψ q ∈ D)
    (hψa : ∀ q ∈ T, HasDerivAt (fun a => ψ (a, q.2)) (ψa q) q.1)
    (hψb : ∀ q ∈ T, HasDerivAt (fun b => ψ (q.1, b)) (ψb q) q.2)
    (hGa : ∀ q ∈ T, Ga q = (ψa q).1 • fa (ψ q) + (ψa q).2 • fb (ψ q))
    (hGb : ∀ q ∈ T, Gb q = (ψb q).1 • fa (ψ q) + (ψb q).2 • fb (ψ q)) :
    IsSol2 Ga Gb (N ∘ ψ) T :=
  (isSol2_comp hN hT hψa hψb).congr hGa hGb

end QOU.KZ.Flat2D
