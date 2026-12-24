/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesRecurrence.IsoZero

set_option autoImplicit false

/-!
# The symbols of isosceles tetrahedra satisfy the isosceles recurrence: `iso_one`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open MathlibExt MathlibExt.QuantumSixJ IsoSpace

noncomputable section

variable {h : ℝ} {n : Fin 4 → Fin 4 → ℕ} {A B F : ℕ}

/-- **The second value.** -/
theorem iso_one (hh : 0 < h) (hn : Iso n A B F) (he : Even (A + F + B)) (t1 : A + 2 ≤ B + F) (t2 : B + 2 ≤ A + F)
    (t3 : F + 2 ≤ A + B) : iG (shift (pt h (isoP h A B F) 0) h) * isoU h n 1 =
      iN h (pt h (isoP h A B F) 0) * isoU h n 0 := by
  obtain ⟨T, hT⟩ := he
  obtain ⟨a, ha⟩ := Nat.exists_eq_add_of_le (show A + 1 ≤ T by omega)
  obtain ⟨b, hb⟩ := Nat.exists_eq_add_of_le (show B + 1 ≤ T by omega)
  obtain ⟨c, hc⟩ := Nat.exists_eq_add_of_le (show T + 1 ≤ A + B by omega)
  obtain rfl : A = b + c + 2 := by omega
  obtain rfl : B = a + c + 2 := by omega
  obtain rfl : F = a + b + 2 := by omega
  have S := Real.sinh_pos_iff.2 hh
  set δ := Real.exp h + (Real.exp h)⁻¹ with hδ
  have fa := (qInt_qFact_pos hh (a + 1)).2
  have fb := (qInt_qFact_pos hh (b + 1)).2
  have fc := (qInt_qFact_pos hh (c + 1)).2
  have r1 := racahSum_two_edge δ a b c
  have r0 := racahSum_zero_edge δ (x := b + c + 2) (y := a + c + 2) (T := a + b + c + 3) (by omega) (by omega) (by omega)
  rw [show a + b + c + 3 - (b + c + 2) = a + 1 by omega, show a + b + c + 3 - (a + c + 2) = b + 1 by omega,
    show b + c + 2 + (a + c + 2) - (a + b + c + 3) = c + 1 by omega] at r0
  have s1 : tetraSum δ (setE n (2 * 1)) = racahSum δ ![b + c + 3, a + c + 3, a + b + c + 3, a + b + c + 3]
      ![a + b + c + 4, a + b + c + 4, a + b + 2 * c + 4] := by
    unfold tetraSum
    rw [setE_01, setE_02, setE_03, setE_12, setE_13, setE_23, hn.h02, hn.h12, hn.h03, hn.h13, hn.h23]
    congr 1 <;> funext i <;> fin_cases i <;> simp <;> omega
  have s0 : tetraSum δ (setE n (2 * 0)) = racahSum δ ![b + c + 2, a + c + 2, a + b + c + 3, a + b + c + 3]
      ![a + b + c + 3, a + b + c + 3, b + c + 2 + (a + c + 2)] := by
    unfold tetraSum
    rw [setE_01, setE_02, setE_03, setE_12, setE_13, setE_23, hn.h02, hn.h12, hn.h03, hn.h13, hn.h23]
    congr 1 <;> funext i <;> fin_cases i <;> simp <;> omega
  have key : tetraSum δ (setE n (2 * 1)) = tetraSum δ (setE n (2 * 0)) *
      (qInt δ (a + 1) * qInt δ (b + 1) - qInt δ (a + b + c + 5) * qInt δ (c + 1)) := by
    rw [s1, s0]
    refine mul_right_cancel₀ (mul_pos (mul_pos fa fb) fc).ne' ?_
    rw [r1]; linear_combination (-(qInt δ (a + 1) * qInt δ (b + 1) - qInt δ (a + b + c + 5) * qInt δ (c + 1))) * r0
  have N := norm6_step hh (n := n) (p := 0) (q := 0) (r := b + c + 1) (p' := 0) (q' := 0) (r' := a + c + 1) rfl
    (by rw [hn.h12]; omega) (by rw [hn.h02]; omega) (by rw [hn.h13]; omega) (by rw [hn.h03]; omega)
  dsimp only at N
  rw [← hδ] at N
  simp only [zero_add, qInt_one, one_mul] at N
  rw [show b + c + 1 + 1 = b + c + 2 by ring, show b + c + 1 + 3 = b + c + 4 by ring,
    show a + c + 1 + 1 = a + c + 2 by ring, show a + c + 1 + 3 = a + c + 4 by ring] at N
  set P := qInt δ (b + c + 2) * qInt δ (b + c + 4) * (qInt δ (a + c + 2) * qInt δ (a + c + 4)) with hP
  have P0 : 0 < P := mul_pos (mul_pos (qInt_qFact_pos hh _).1 (qInt_qFact_pos hh _).1)
    (mul_pos (qInt_qFact_pos hh _).1 (qInt_qFact_pos hh _).1)
  have N' : norm6 δ (setE n 2) * √P = norm6 δ (setE n 0) := by
    refine mul_right_cancel₀ (Real.sqrt_pos.2 P0).ne' ?_
    rw [mul_assoc, Real.mul_self_sqrt P0.le, ← N, hP]; ring
  have z := qInt_mul_sinh h
  -- the hyperbolic side
  have g : iG (shift (pt h (isoP h (b + c + 2) (a + c + 2) (a + b + 2)) 0) h) = 2 * √P * Real.sinh h ^ 2 := by
    have : iD (shift (pt h (isoP h (b + c + 2) (a + c + 2) (a + b + 2)) 0) h) = P * (2 * Real.sinh h ^ 2) ^ 2 := by
      have e : ∀ k : ℕ, 2 * Real.cosh (len h (k + 2)) ^ 2 - 1 - Real.cosh ((2 * ((0 : ℕ) : ℝ) + 1) * h + h) =
          2 * (qInt δ (k + 2) * qInt δ (k + 4)) * Real.sinh h ^ 2 := by
        intro k
        have q := sinh_mul_sinh (((k + 4 : ℕ) : ℝ) * h) (((k + 2 : ℕ) : ℝ) * h)
        rw [← z, ← z, ← hδ] at q
        have e1 : ((k + 4 : ℕ) : ℝ) * h + ((k + 2 : ℕ) : ℝ) * h = 2 * len h (k + 2) := by unfold len; push_cast; ring
        have e2 : ((k + 4 : ℕ) : ℝ) * h - ((k + 2 : ℕ) : ℝ) * h = (2 * ((0 : ℕ) : ℝ) + 1) * h + h := by push_cast; ring
        rw [e1, e2, Real.cosh_two_mul] at q
        linear_combination (-2) * q + Real.cosh_sq (len h (k + 2))
      unfold iD shift pt isoP
      dsimp only
      rw [e, e, hP]; ring
    rw [iG, this, Real.sqrt_mul P0.le, Real.sqrt_sq (by positivity)]; ring
  have m : iN h (pt h (isoP h (b + c + 2) (a + c + 2) (a + b + 2)) 0) =
      2 * (qInt δ (a + 1) * qInt δ (b + 1) - qInt δ (a + b + c + 5) * qInt δ (c + 1)) * Real.sinh h ^ 2 := by
    have q1 := sinh_mul_sinh (((a + 1 : ℕ) : ℝ) * h) (((b + 1 : ℕ) : ℝ) * h)
    have q2 := sinh_mul_sinh (((a + b + c + 5 : ℕ) : ℝ) * h) (((c + 1 : ℕ) : ℝ) * h)
    rw [← z, ← z, ← hδ] at q1 q2
    have f1 : ((a + 1 : ℕ) : ℝ) * h + ((b + 1 : ℕ) : ℝ) * h = len h (a + b + 2) - h := by unfold len; push_cast; ring
    have f2 : ((a + 1 : ℕ) : ℝ) * h - ((b + 1 : ℕ) : ℝ) * h = -(len h (b + c + 2) - len h (a + c + 2)) := by
      unfold len; push_cast; ring
    have f3 : ((a + b + c + 5 : ℕ) : ℝ) * h + ((c + 1 : ℕ) : ℝ) * h = len h (b + c + 2) + len h (a + c + 2) := by
      unfold len; push_cast; ring
    have f4 : ((a + b + c + 5 : ℕ) : ℝ) * h - ((c + 1 : ℕ) : ℝ) * h = len h (a + b + 2) + h := by
      unfold len; push_cast; ring
    rw [f1, f2, Real.cosh_neg, Real.cosh_sub, Real.cosh_sub] at q1
    rw [f3, f4, Real.cosh_add, Real.cosh_add] at q2
    unfold iN pt isoP
    dsimp only
    rw [show (2 * ((0 : ℕ) : ℝ) + 1) * h = h by push_cast; ring]
    linarith
  have u : ∀ j, isoU h n j = norm6 δ (setE n (2 * j)) * tetraSum δ (setE n (2 * j)) := fun j => rfl
  rw [g, m, u, u, key, show 2 * 1 = 2 by norm_num, show 2 * 0 = 0 by norm_num, ← N']
  ring

end

end QOU.TaylorWoodward
