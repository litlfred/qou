import QOU.BraidsAndKnots.CasimirMonodromyData

/-!
# What commutes with the adjacent residues and the lifts commutes with all residues

Let residues `Ω_ab` and lifts `S_j` of the adjacent transpositions be given (`BraidedResidues`), over an arbitrary ring.

* `commute_S`: `S_j` commutes with `Ω_{j,j+1}`.
* `commute_Ω`: an element that commutes with all `S_j` and all `Ω_{j,j+1}` commutes with all `Ω_ab`, `a ≠ b`.

*Proof.* `S_j` carries `Ω_{a,j}` to `Ω_{a,j+1}` for `a < j`. Use induction on `b − a`. ∎
-/

set_option autoImplicit false

namespace KZHolonomy.BraidedResidues

variable {m : ℕ} {A : Type*} [Ring A] (D : BraidedResidues m A)

theorem commute_S (j : Fin m) : Commute (D.S j : A) (D.Ω j.castSucc j.succ) := by
  have h := D.carries j j.castSucc j.succ
  rwa [adjSwap, Equiv.swap_apply_left, Equiv.swap_apply_right, D.fourT.symm j.succ] at h

theorem commute_Ω {c : A} (hS : ∀ j, Commute c (D.S j)) (hΩ : ∀ j : Fin m, Commute c (D.Ω j.castSucc j.succ)) (a b : Fin (m + 1)) (hab : a ≠ b) :
    Commute c (D.Ω a b) := by
  have step : ∀ (j : Fin m) (a b : Fin (m + 1)), Commute c (D.Ω a b) → Commute c (D.Ω (adjSwap j a) (adjSwap j b)) := fun j a b h1 => by
    have h3 : D.Ω (adjSwap j a) (adjSwap j b) = D.S j * D.Ω a b * (↑(D.S j)⁻¹ : A) := by
      rw [D.carries j a b, mul_assoc, Units.mul_inv, mul_one]
    rw [h3]
    exact ((hS j).mul_right h1).mul_right (Commute.units_inv_right (hS j))
  have up : ∀ (r : ℕ) (a b : Fin (m + 1)), b.val = a.val + r + 1 → Commute c (D.Ω a b) := fun r => by
    induction r with
    | zero =>
      intro a b e
      let i : Fin m := ⟨a.val, by omega⟩
      rw [show a = i.castSucc from rfl, show b = i.succ from Fin.ext (by simp [i]; omega)]
      exact hΩ i
    | succ r ih =>
      intro a b e
      let i : Fin m := ⟨a.val + r + 1, by omega⟩
      have h1 := step i a i.castSucc (ih a i.castSucc rfl)
      have h2 : adjSwap i a = a := Equiv.swap_apply_of_ne_of_ne (fun e => by have := congrArg Fin.val e; simp [i] at this; omega)
        fun e => by have := congrArg Fin.val e; simp [i] at this; omega
      have h3 : adjSwap i i.castSucc = b := (Equiv.swap_apply_left _ _).trans (Fin.ext (by simp [i]; omega))
      rwa [h2, h3] at h1
  rcases lt_or_gt_of_ne hab with h1 | h1
  · exact up (b.val - a.val - 1) a b (by have : a.val < b.val := h1; omega)
  · rw [D.fourT.symm]; exact up (a.val - b.val - 1) b a (by have : b.val < a.val := h1; omega)

end KZHolonomy.BraidedResidues
