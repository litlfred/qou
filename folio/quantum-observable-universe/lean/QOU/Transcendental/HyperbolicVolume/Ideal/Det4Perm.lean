import QOU.Transcendental.HyperbolicVolume.Ideal.SumIVolFaces

set_option autoImplicit false

/-!
# The orientation of four vectors under permutations

Archimedean step: T3 `det4_perm`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open IdealTetrahedronConcavity BlochWignerLobachevsky ClausenFunctionMathlibFiller
  QOU.Archimedean.FiveTermProof

namespace QOU.HyperbolicVolume

/-- The orientation of four vectors changes by the sign of a permutation. -/
theorem det4_perm (X : Fin 4 → ℝ × ℂ × ℝ) (π : Equiv.Perm (Fin 4)) :
    det4 (X ∘ π) = ((Equiv.Perm.sign π : ℤ) : ℝ) * det4 X := by
  induction π using Equiv.Perm.swap_induction_on' generalizing X with
  | one => simp
  | mul_swap f x y hxy ih =>
    have h1 : X ∘ (f * Equiv.swap x y) = (X ∘ f) ∘ Equiv.swap x y := rfl
    have h2 : ∀ Y : Fin 4 → ℝ × ℂ × ℝ, det4 (Y ∘ Equiv.swap x y) = -det4 Y := by
      intro Y
      unfold det4 d4
      fin_cases x <;> fin_cases y <;>
        first
          | exact absurd rfl hxy
          | (simp only [Function.comp, Equiv.swap_apply_def, Fin.zero_eta, Fin.mk_one,
              Fin.reduceFinMk, Fin.reduceEq, if_true, if_false]
             ring)
    rw [h1, h2, ih, Equiv.Perm.sign_mul, Equiv.Perm.sign_swap hxy]
    push_cast; ring

end QOU.HyperbolicVolume
