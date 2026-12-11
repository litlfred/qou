import QOU.Transcendental.Zeta.CarlsonReduction.HasTypeOnRightSub

/-!
# `CarlsonReduction`, step 3 of 11: `eq_of_eq_on_nat`

Split from `QOU.Transcendental.Zeta.CarlsonReduction` so that each module carries one archimedean step
(issue #12834). The file's overview is in `CarlsonReduction.lean`.

Archimedean step: T3 eq_of_eq_on_nat
-/

namespace QOU.Transcendental.Zeta.CarlsonReduction
open Complex Filter Topology

/-- **Uniqueness of type-`< π` interpolation.** Two functions holomorphic on `Re z > 0`,
continuous on `Re z ≥ 0`, of exponential type `< π` there, that agree at every natural
number agree on the whole closed half-plane. -/
theorem eq_of_eq_on_nat {F G : ℂ → ℂ} {τ σ : ℝ} (hτ : τ < Real.pi)
    (hσ : σ < Real.pi) (hFd : DifferentiableOn ℂ F {z | 0 < z.re})
    (hGd : DifferentiableOn ℂ G {z | 0 < z.re}) (hFc : ContinuousOn F {z | 0 ≤ z.re})
    (hGc : ContinuousOn G {z | 0 ≤ z.re}) (hF : HasTypeOnRight F τ) (hG : HasTypeOnRight G σ)
    (h : ∀ n : ℕ, F n = G n) : ∀ z : ℂ, 0 ≤ z.re → F z = G z := by
  intro z hz
  have := carlsonTheorem (F - G) (max τ σ) (max_lt hτ hσ) (hFd.sub hGd)
    (hFc.sub hGc) (hasTypeOnRight_sub hF hG) (fun n => by simp [h n]) z hz
  exact sub_eq_zero.mp this

end QOU.Transcendental.Zeta.CarlsonReduction
