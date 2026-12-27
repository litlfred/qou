import QOU.Core.GluingDirections
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.LabelData
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.SignExp
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.DataSigns.ExistsSigns

/-!
# The signs of the logarithms of a surgery

Archimedean step: T1 LabelData.exists_signs
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.GluingFlags QOU.Core.GluingSignParity QOU.Core.SignOf Equiv TilePt ExtendedBloch

open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {Γ : Subgroup SL2C} {z : Fin n → ℂ}

/-- **The edges of the triangulation can be directed.** -/
theorem LabelData.exists_directions (E : LabelData h Γ z) : Nonempty (Directions h) := by
  have s0 : ∀ x : TetFlag n, (step h 0 x).2 0 = x.2 1 ∧ (step h 0 x).2 1 = x.2 0 := fun x =>
    ⟨congrArg x.2 (show Equiv.swap (0 : Fin 4) 1 0 = 1 by decide), congrArg x.2 (show Equiv.swap (0 : Fin 4) 1 1 = 0 by decide)⟩
  have s2 : ∀ x : TetFlag n, (step h 2 x).2 0 = x.2 0 ∧ (step h 2 x).2 1 = x.2 1 := fun x =>
    ⟨congrArg x.2 (show Equiv.swap (2 : Fin 4) 3 0 = 0 by decide), congrArg x.2 (show Equiv.swap (2 : Fin 4) 3 1 = 1 by decide)⟩
  have h3 : ∀ (x : TetFlag n) (j : Fin 4), j ≠ 3 → (E.g (step h 3 x))⁻¹ • E.v (step h 3 x).1 ((step h 3 x).2 j) = (E.g x)⁻¹ • E.v x.1 (x.2 j) := fun x j hj => by
    have e1 : E.v (step h 3 x).1 ((step h 3 x).2 j) = E.γ x.1 (x.2 3) • E.v x.1 (x.2 j) := E.v_cross _ _ _ fun e => hj (x.2.injective e)
    rw [e1, E.g_three, mul_inv_rev, mul_smul, inv_smul_smul]
  refine QOU.Core.GluingSignParity.exists_directions h (a := fun x => (E.g x)⁻¹ • E.v x.1 (x.2 0)) (b := fun x => (E.g x)⁻¹ • E.v x.1 (x.2 1))
    (fun x e => E.v_ne x.1 _ _ (fun e' => absurd (x.2.injective e') (by decide)) (smul_left_cancel _ e)) (fun x => ?_) (fun x => ?_)
    fun x => ⟨h3 x 0 (by decide), h3 x 1 (by decide)⟩
  · beta_reduce; rw [E.g_zero, (s0 x).1, (s0 x).2]; exact ⟨rfl, rfl⟩
  · beta_reduce; rw [E.g_two, (s2 x).1, (s2 x).2]; exact ⟨rfl, rfl⟩

end QOU.HyperbolicVolume.Neumann
