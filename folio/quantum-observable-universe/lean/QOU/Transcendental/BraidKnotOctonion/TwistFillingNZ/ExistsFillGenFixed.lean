import QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ.NormTwoPiISubLe

/-!
# `TwistFillingNZ`: Banach fixed point for `fillGen` on the closed ball `‖x‖ ≤ 1/4`

Split from `QOU.Transcendental.BraidKnotOctonion.TwistFillingNZ` so that each module carries one
archimedean step (issue #12834, bean `qou-tnz0`).

Archimedean step: T3 exists_fillGen_fixed
-/

set_option autoImplicit false
namespace QOU.Transcendental.TwistFillingNZ
open Complex QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller QOU.Transcendental.TwistFillingVolume

/-- Archimedean step: T3 exists_fillGen_fixed (completeness of `ℂ` on a closed ball, Banach).
A fixed point of the filling map in the ball `‖x‖ ≤ 1/4`. -/
theorem exists_fillGen_fixed {c : ℂ} {φ : ℂ → ℂ} (hc : ∀ x : ℂ, ‖x‖ ≤ 1 / 4 → ‖c - φ x‖ ≤ 7)
    (hφ : ∀ x y : ℂ, ‖x‖ ≤ 1 / 4 → ‖y‖ ≤ 1 / 4 → ‖φ y - φ x‖ ≤ 1 / 4 * ‖y - x‖) {k : ℤ}
    (hk : (800 : ℝ) ≤ (k : ℝ) ^ 2 + 1) :
    ∃ x : ℂ, ‖x‖ ≤ 1 / 4 ∧ QOU.Core.FillingContraction.fillGen c φ k x = x := by
  let S : Set ℂ := Metric.closedBall (0 : ℂ) (1 / 4)
  haveI : IsClosed S := Metric.isClosed_closedBall
  haveI : CompleteSpace S := IsClosed.completeSpace_coe
  haveI : Nonempty S := ⟨⟨0, by simp [S]⟩⟩
  have hS : ∀ p : S, ‖(p : ℂ)‖ ≤ 1 / 4 := fun p => by simpa [S] using p.2
  let f : S → S := fun p => ⟨QOU.Core.FillingContraction.fillGen c φ k p, by simpa [S] using QOU.Core.FillingContraction.fillGen_maps hc hk (hS p)⟩
  have hf : ContractingWith (1 / 2 : NNReal) f := by
    refine ⟨by norm_num, ?_⟩
    refine LipschitzWith.of_dist_le_mul fun p q => ?_
    have h := QOU.Core.FillingContraction.fillGen_lipschitz (c := c) hφ hk (hS q) (hS p)
    have e1 : dist (f p) (f q) = ‖QOU.Core.FillingContraction.fillGen c φ k p - QOU.Core.FillingContraction.fillGen c φ k q‖ := by
      rw [Subtype.dist_eq, Complex.dist_eq]
    have e2 : dist p q = ‖(p : ℂ) - q‖ := by rw [Subtype.dist_eq, Complex.dist_eq]
    rw [e1, e2]
    simpa using h
  obtain ⟨p, hp⟩ : ∃ p : S, f p = p :=
    ⟨ContractingWith.fixedPoint f hf, ContractingWith.fixedPoint_isFixedPt hf⟩
  exact ⟨p, hS p, congrArg Subtype.val hp⟩

end QOU.Transcendental.TwistFillingNZ
