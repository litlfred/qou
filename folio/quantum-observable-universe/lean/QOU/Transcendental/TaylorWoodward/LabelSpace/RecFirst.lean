/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LabelSpace.ValSwap23

set_option autoImplicit false

/-!
# Labels, their positions, and the recurrence in every edge: `rec_first`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.QuantumSixJ EdgeSpace

noncomputable section

namespace Lab

open MathlibExt.Tetrahedron.Lab

variable (h : ℝ) (N : Lab)

variable {h N}

/-- **The recurrence in the first edge.** -/
theorem rec_first (hh : 0 < h) {x f a b c d : ℕ} (H : Adm (x, f, a, b, c, d)) (t1 : a ≤ x + b) (t2 : b ≤ x + a)
    (t3 : x + 4 ≤ a + b) (t4 : c ≤ x + d) (t5 : d ≤ x + c) (t6 : x + 4 ≤ c + d) :
    Rec h (pos h (x + 2, f, a, b, c, d)) (labValue h (x + 4, f, a, b, c, d)) (labValue h (x + 2, f, a, b, c, d))
      (labValue h (x, f, a, b, c, d)) := by
  obtain ⟨⟨A, hA⟩, ⟨B, hB⟩, ⟨α, hα⟩, h4⟩ := H
  dsimp only at hA hB hα
  obtain ⟨p, hp⟩ := Nat.exists_eq_add_of_le (show b ≤ A by omega)
  obtain ⟨q, hq⟩ := Nat.exists_eq_add_of_le (show a ≤ A by omega)
  obtain ⟨p', hp'⟩ := Nat.exists_eq_add_of_le (show d ≤ B by omega)
  obtain ⟨q', hq'⟩ := Nat.exists_eq_add_of_le (show c ≤ B by omega)
  obtain ⟨r, hr⟩ := Nat.exists_eq_add_of_le (show x + 2 ≤ A by omega)
  obtain ⟨r', hr'⟩ := Nat.exists_eq_add_of_le (show x + 2 ≤ B by omega)
  obtain rfl : x = p + q := by omega
  have k := sixJ_three_term hh (n := six 0 f a b c d) (p := p) (q := q) (r := r) (p' := p') (q' := q') (r' := r')
    (by omega) (show b = _ by omega) (show a = _ by omega) (show d = _ by omega) (show c = _ by omega)
    (six_symm _ _ _ _ _ _) ⟨α, hα⟩
  have e : ∀ v, setE (six 0 f a b c d) v = six v f a b c d := fun v => by
    funext i j; fin_cases i <;> fin_cases j <;> rfl
  simp only [e] at k
  have e1 : √(faceProd (shift (pos h (p + q + 2, f, a, b, c, d)) h)) = faceRoot (len h (p + q + 2) + h) (len h a) (len h b) (len h c) (len h d) := rfl
  have e2 : √(faceProd (shift (pos h (p + q + 2, f, a, b, c, d)) (-h))) = faceRoot (len h (p + q + 2) - h) (len h a) (len h b) (len h c) (len h d) := by
    rw [sub_eq_add_neg]; rfl
  unfold Rec
  rw [e1, e2]
  exact (show ∀ {A B D u v w σ : ℝ}, A * u + B * v = D * w → A * (σ * u) + B * (σ * v) = D * (σ * w) from
    fun {_ _ _ _ _ _ σ} q => by linear_combination σ * q) k

end Lab

end

end QOU.TaylorWoodward
