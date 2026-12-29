import QOU.Core.GluingFlags
import QOU.Core.GluingFaceSum

/-!
# Elements of a group at the faces of a gluing

Elements `γ i k` of a group at the faces, inverse to each other at glued faces, are the differences of a function of the faces.
-/

set_option autoImplicit false

namespace QOU.Core.GluingFlags

open QOU.Core.IdealGluingCombinatorics Equiv

variable {n : ℕ} {G : Gluing n}

/-- **The elements of the faces.** -/
theorem exists_face_elements (h : G.WellFormed) {Γ : Type*} [Group Γ] {γ : Fin n → Fin 4 → Γ}
    (hγ : ∀ i k, γ (G.partner i k).1 (G.partner i k).2 * γ i k = 1) :
    ∃ g : TetFlag n → Γ, (∀ x, g (step h 0 x) = g x) ∧ (∀ x, g (step h 1 x) = g x) ∧ ∀ x, g (step h 3 x) = γ x.1 (x.2 3) * g x := by
  let φ : Fin n × Fin 4 → Γ := fun p => if toLex p < toLex (G.partner p.1 p.2) then 1 else γ (G.partner p.1 p.2).1 (G.partner p.1 p.2).2
  have hp : ∀ i k, G.partner (G.partner i k).1 (G.partner i k).2 = (i, k) := h.2.1
  have hφ : ∀ i k, φ (G.partner i k) = γ i k * φ (i, k) := fun i k => by
    have hne : G.partner i k ≠ (i, k) := h.1 i k
    simp only [φ]
    rw [hp]
    rcases lt_or_gt_of_ne (fun e => hne (toLex.injective e) : toLex (G.partner i k) ≠ toLex (i, k)) with h1 | h1
    · rw [if_pos h1, if_neg h1.le.not_gt]
      rw [eq_inv_of_mul_eq_one_left (hγ i k), mul_inv_cancel]
    · rw [if_neg h1.le.not_gt, if_pos h1, mul_one]
  refine ⟨fun x => φ (x.1, x.2 3), fun x => ?_, fun x => ?_, fun ⟨i, σ⟩ => ?_⟩
  · exact congrArg (fun k => φ (x.1, x.2 k)) (show swap (0 : Fin 4) 1 3 = 3 by decide)
  · exact congrArg (fun k => φ (x.1, x.2 k)) (show swap (1 : Fin 4) 2 3 = 3 by decide)
  · rw [← hφ]
    exact congrArg φ (Prod.ext rfl (h.2.2.1 i (σ 3)))

end QOU.Core.GluingFlags
