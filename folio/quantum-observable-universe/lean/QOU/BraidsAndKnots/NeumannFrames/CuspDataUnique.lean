import QOU.Transcendental.HyperbolicVolume.Neumann.Existence.CuspData
import QOU.BraidsAndKnots.NeumannFrames.FrameFieldTranslate
import QOU.BraidsAndKnots.NeumannFrames.Lin

/-!
# The coordinates of a point near a cusp are unique up to the translations of the cusp
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.QuaternionPoincare
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- Two frames that agree up to sign have the same action. -/
theorem SameFrame.smul_eq {g h : SL2C} (e : SameFrame g h) (p : Fin 3 → ℝ) : g • p = h • p := by
  rcases e with e | e
  · rw [e]
  · rw [e, neg_smul_eq]

/-- **The coordinates of a point near a cusp.** -/
theorem CuspData.coord_unique {Γ : Subgroup SL2C} (C : CuspData Γ) {i j : Fin C.n} {γ γ' : SL2C} (hγ : γ ∈ Γ) (hγ' : γ' ∈ Γ) {p q : Fin 3 → ℝ}
    (hp : p ∈ upperHalfSpace) (hq : q ∈ upperHalfSpace) (h1 : C.T i < p 2) (h2 : C.T j < q 2) (e : γ • C.g i • p = γ' • C.g j • q) :
    i = j ∧ ∃ σ, SameFrame (γ'⁻¹ * γ * C.g i) (C.g i * transl σ) ∧ q = transl σ • p ∧ q 2 = p 2 := by
  have e' : (γ'⁻¹ * γ) • C.g i • p = C.g j • q := by rw [mul_smul, e, inv_smul_smul]
  obtain ⟨rfl, σ, hσ⟩ := C.eq_of_meet i j _ (mul_mem (inv_mem hγ') hγ) p hp q hq h1 h2 e'
  have h3 : q = transl σ • p := smul_left_cancel (C.g i) (by rw [← e', ← mul_smul, ← mul_smul, hσ.smul_eq])
  exact ⟨rfl, σ, hσ, h3, by rw [h3, transl_smul σ hp]; rfl⟩

end QOU.HyperbolicVolume.Neumann
