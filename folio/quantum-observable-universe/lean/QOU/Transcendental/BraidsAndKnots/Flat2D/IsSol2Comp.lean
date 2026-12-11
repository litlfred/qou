import QOU.Transcendental.BraidsAndKnots.Flat2D.Congr

/-!
# `Flat2D`, step 4 of 15: `isSol2_comp`

Split from `QOU.Transcendental.BraidsAndKnots.Flat2D` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Flat2D.lean`.

Archimedean step: T3 isSol2_comp
-/

set_option autoImplicit false
namespace QOU.KZ.Flat2D
open Set Filter Topology _root_.KZHolonomy
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]

/-! ### Pullback along a chart -/

omit [CompleteSpace R] in
/-- **Chain rule.** A solution `N` of the flat system `dN = (fa da + fb db) N` pulls back along
`ψ` to a solution of the pulled-back two-variable system. -/
theorem isSol2_comp {fa fb N : ℝ × ℝ → R} {D : Set (ℝ × ℝ)}
    (hN : ∀ p ∈ D, HasFDerivAt N ((ContinuousLinearMap.mul ℝ R).flip (N p) ∘L form fa fb p) p)
    {ψ : ℝ × ℝ → ℝ × ℝ} {ψa ψb : ℝ × ℝ → ℝ × ℝ} {T : Set (ℝ × ℝ)} (hT : ∀ q ∈ T, ψ q ∈ D)
    (hψa : ∀ q ∈ T, HasDerivAt (fun a => ψ (a, q.2)) (ψa q) q.1)
    (hψb : ∀ q ∈ T, HasDerivAt (fun b => ψ (q.1, b)) (ψb q) q.2) :
    IsSol2 (fun q => (ψa q).1 • fa (ψ q) + (ψa q).2 • fb (ψ q))
      (fun q => (ψb q).1 • fa (ψ q) + (ψb q).2 • fb (ψ q)) (N ∘ ψ) T := fun q hq => by
  refine ⟨?_, ?_⟩
  · have h := (hN (ψ q) (hT q hq)).comp_hasDerivAt q.1 (hψa q hq)
    simpa [Function.comp_def, add_mul, smul_mul_assoc] using h
  · have h := (hN (ψ q) (hT q hq)).comp_hasDerivAt q.2 (hψb q hq)
    simpa [Function.comp_def, add_mul, smul_mul_assoc] using h

end QOU.KZ.Flat2D
