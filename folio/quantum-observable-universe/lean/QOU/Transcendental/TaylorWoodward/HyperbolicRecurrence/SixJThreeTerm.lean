/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.HyperbolicRecurrence.HeronMid

set_option autoImplicit false

/-!
# HyperbolicRecurrence: `sixJ_three_term`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open MathlibExt.QuantumSixJ

/-- **The three-term recurrence of the `6j` symbols in hyperbolic form.** -/
theorem sixJ_three_term {h : ℝ} (hh : 0 < h) {n : Fin 4 → Fin 4 → ℕ} {p q r p' q' r' : ℕ}
    (h01 : p + q = p' + q') (h12 : n 1 2 = q + r + 2) (h02 : n 0 2 = p + r + 2)
    (h13 : n 1 3 = q' + r' + 2) (h03 : n 0 3 = p' + r' + 2) (hs : ∀ a b, n a b = n b a)
    (he : Even (n 0 2 + n 2 3 + n 0 3)) :
    let x := len h (p + q + 2)
    let a := len h (n 0 2)
    let b := len h (n 1 2)
    let c := len h (n 0 3)
    let d := len h (n 1 3)
    Real.sinh (x - h) * faceRoot (x + h) a b c d * sixJ (Real.exp h) (setE n (p + q + 4)) +
      Real.sinh (x + h) * faceRoot (x - h) a b c d * sixJ (Real.exp h) (setE n (p + q)) =
    2 * Real.sinh x * angleNum h x (len h (n 2 3)) a b c d * sixJ (Real.exp h) (setE n (p + q + 2)) := by
  intro x a b c d
  have S : 0 < Real.sinh h := Real.sinh_pos_iff.2 hh
  have I : ∀ n, 0 < qInt (Real.exp h + (Real.exp h)⁻¹) (n + 1) := fun n => (qInt_qFact_pos hh n).1
  have hm := heron_mid h
  have u1 := norm6_step hh (n := n) (p := p + 1) (q := q + 1) (r := r) (p' := p' + 1) (q' := q' + 1) (r' := r')
    (by omega) (by omega) (by omega) (by omega) (by omega)
  have u2 := norm6_step hh (n := n) (p := p) (q := q) (r := r + 1) (p' := p') (q' := q') (r' := r' + 1)
    (by omega) (by omega) (by omega) (by omega) (by omega)
  dsimp only at u1 u2
  rw [show p + 1 + (q + 1) + 2 = p + q + 4 by ring, show p + 1 + (q + 1) = p + q + 2 by ring,
    show p' + 1 + (q' + 1) = p' + q' + 2 by ring] at u1
  have hW : ∀ (y : ℝ) (P Q R P' Q' R' : ℕ), ((P + Q + 2 : ℕ) : ℝ) * h = y → P + Q = P' + Q' →
      ((P + R + 2 : ℕ) : ℝ) * h = a → ((Q + R + 2 : ℕ) : ℝ) * h = b → ((P' + R' + 2 : ℕ) : ℝ) * h = c →
      ((Q' + R' + 2 : ℕ) : ℝ) * h = d →
      √((qInt (Real.exp h + (Real.exp h)⁻¹) (P + 1) * qInt (Real.exp h + (Real.exp h)⁻¹) (Q + 1) *
          qInt (Real.exp h + (Real.exp h)⁻¹) (R + 1) * qInt (Real.exp h + (Real.exp h)⁻¹) (P + Q + R + 3)) *
        (qInt (Real.exp h + (Real.exp h)⁻¹) (P' + 1) * qInt (Real.exp h + (Real.exp h)⁻¹) (Q' + 1) *
          qInt (Real.exp h + (Real.exp h)⁻¹) (R' + 1) * qInt (Real.exp h + (Real.exp h)⁻¹) (P' + Q' + R' + 3))) *
        Real.sinh h ^ 4 = faceRoot y a b c d / 4 := by
    intro y P Q R P' Q' R' e1 e2 e3 e4 e5 e6
    have k1 := hm P Q R
    have k2 := hm P' Q' R'
    have e7 : ((P' : ℝ) + Q' + 2) * h = y := by rw [← e1]; congr 1; exact_mod_cast congrArg (· + 2) e2.symm
    push_cast at e1 e3 e4 e5 e6
    rw [e1, e3, e4] at k1
    rw [e7, e5, e6] at k2
    unfold faceRoot
    have e8 : √(Real.sinh h ^ 8) = Real.sinh h ^ 4 := by
      rw [show Real.sinh h ^ 8 = (Real.sinh h ^ 4) ^ 2 by ring, Real.sqrt_sq (by positivity)]
    have e9 : √(16 : ℝ) = 4 := by rw [show (16 : ℝ) = 4 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
    rw [← e8, ← Real.sqrt_mul (mul_pos (mul_pos (mul_pos (mul_pos (I _) (I _)) (I _)) (I _))
      (mul_pos (mul_pos (mul_pos (I _) (I _)) (I _)) (I _))).le, ← e9, ← Real.sqrt_div' _ (by norm_num)]
    congr 1
    linear_combination (qInt (Real.exp h + (Real.exp h)⁻¹) (P' + 1) * qInt (Real.exp h + (Real.exp h)⁻¹) (Q' + 1) *
      qInt (Real.exp h + (Real.exp h)⁻¹) (R' + 1) * qInt (Real.exp h + (Real.exp h)⁻¹) (P' + Q' + R' + 3) *
      Real.sinh h ^ 4) * k1 + (triDet y a b / 4) * k2
  have w1 := hW (x + h) (p + 1) (q + 1) r (p' + 1) (q' + 1) r'
    (by simp only [x, len]; push_cast; ring) (by omega) (by simp only [a, len, h02]; push_cast; ring)
    (by simp only [b, len, h12]; push_cast; ring) (by simp only [c, len, h03]; push_cast; ring)
    (by simp only [d, len, h13]; push_cast; ring)
  have w2 := hW (x - h) p q (r + 1) p' q' (r' + 1)
    (by simp only [x, len]; push_cast; ring) (by omega) (by simp only [a, len, h02]; push_cast; ring)
    (by simp only [b, len, h12]; push_cast; ring) (by simp only [c, len, h03]; push_cast; ring)
    (by simp only [d, len, h13]; push_cast; ring)
  rw [show p + 1 + (q + 1) + r + 3 = p + q + r + 5 by ring,
    show p' + 1 + (q' + 1) + r' + 3 = p' + q' + r' + 5 by ring] at w1
  rw [show p + q + 2 + r + 3 = p + q + r + 5 by ring, show p' + q' + 2 + r' + 3 = p' + q' + r' + 5 by ring] at u1
  rw [show p + q + (r + 1) + 3 = p + q + r + 4 by ring, show p' + q' + (r' + 1) + 3 = p' + q' + r' + 4 by ring,
    show r + 1 + 1 = r + 2 by ring, show r' + 1 + 1 = r' + 2 by ring] at w2 u2
  rw [show p + 1 + 1 = p + 2 by ring, show q + 1 + 1 = q + 2 by ring, show p' + 1 + 1 = p' + 2 by ring,
    show q' + 1 + 1 = q' + 2 by ring] at w1 u1
  -- the Racah sums
  obtain ⟨α, hα⟩ := he
  obtain ⟨C, hC⟩ : ∃ C, n 1 2 + n 2 3 + n 1 3 = C + C := ⟨(n 1 2 + n 2 3 + n 1 3) / 2, by omega⟩
  obtain ⟨P, hP⟩ : ∃ P, p + q + 2 + n 2 3 + n 1 2 + n 0 3 = P + P :=
    ⟨(p + q + 2 + n 2 3 + n 1 2 + n 0 3) / 2, by omega⟩
  obtain ⟨Q, hQ⟩ : ∃ Q, p + q + 2 + n 2 3 + n 0 2 + n 1 3 = Q + Q :=
    ⟨(p + q + 2 + n 2 3 + n 0 2 + n 1 3) / 2, by omega⟩
  have rr := racahSum_three_term (Real.exp h + (Real.exp h)⁻¹) (α := α) (A := p + q + r + 3)
    (B := p' + q' + r' + 3) (C := C) (P := P) (Q := Q) (S := p + q + r + r' + 4)
    (by omega) (by omega) (by omega) (by omega) (by omega)
  have sums : ∀ (E A B P' Q' : ℕ), E + n 0 2 + n 1 2 = A + A → E + n 0 3 + n 1 3 = B + B →
      E + n 2 3 + n 1 2 + n 0 3 = P' + P' → E + n 2 3 + n 0 2 + n 1 3 = Q' + Q' →
      racahSum (Real.exp h + (Real.exp h)⁻¹) ![α, A, B, C] ![P', Q', p + q + r + r' + 4] =
        tetraSum (Real.exp h + (Real.exp h)⁻¹) (setE n E) := by
    intro E A B P' Q' e1 e2 e3 e4
    unfold tetraSum
    simp only [setE_01, setE_02, setE_03, setE_12, setE_13, setE_23]
    rw [show (E + n 1 2 + n 0 2) / 2 = A by omega, show (E + n 1 3 + n 0 3) / 2 = B by omega,
      show (n 0 2 + n 2 3 + n 0 3) / 2 = α by omega, show (n 1 2 + n 2 3 + n 1 3) / 2 = C by omega,
      show (E + n 2 3 + n 1 2 + n 0 3) / 2 = P' by omega, show (E + n 2 3 + n 0 2 + n 1 3) / 2 = Q' by omega,
      show (n 1 2 + n 0 3 + n 0 2 + n 1 3) / 2 = p + q + r + r' + 4 by omega]
    refine racahSum_perm _ (Equiv.swap 0 2 * Equiv.swap 1 2) 1 _ _ _ _ ?_ ?_ <;> funext i <;>
      fin_cases i <;> rfl
  rw [sums (p + q + 4) _ _ _ _ (by omega) (by omega) (by omega) (by omega),
    sums (p + q + 2) _ _ _ _ (by omega) (by omega) (by omega) (by omega),
    sums (p + q) _ _ _ _ (by omega) (by omega) (by omega) (by omega)] at rr
  -- the coefficients
  have cM := recMid_mul_sinh (h := h) (x := x) (f := len h (n 2 3)) (a := a) (b := b) (c := c) (d := d)
    (α := α) (A := (p + q + r + 3 : ℕ)) (B := (p' + q' + r' + 3 : ℕ)) (C := C) (P := P) (Q := Q)
    (S := (p + q + r + r' + 4 : ℕ))
    (by have := congrArg (Nat.cast (R := ℝ)) hα; push_cast at this; simp only [a, c, len]; push_cast; linear_combination (-h) * this)
    (by simp only [a, b, x, len, h02, h12]; push_cast; ring)
    (by have := congrArg (Nat.cast (R := ℝ)) h01; push_cast at this; simp only [c, d, x, len, h03, h13]; push_cast; linear_combination (-h) * this)
    (by have := congrArg (Nat.cast (R := ℝ)) hC; push_cast at this; simp only [b, d, len]; push_cast; linear_combination (-h) * this)
    (by have := congrArg (Nat.cast (R := ℝ)) hP; push_cast at this; simp only [b, c, x, len]; push_cast; linear_combination (-h) * this)
    (by have := congrArg (Nat.cast (R := ℝ)) hQ; push_cast at this; simp only [a, d, x, len]; push_cast; linear_combination (-h) * this)
    (by have := congrArg (Nat.cast (R := ℝ)) h01; push_cast at this; simp only [a, b, c, d, len, h02, h03, h12, h13]; push_cast; linear_combination h * this)
  have cU : recUp (Real.exp h + (Real.exp h)⁻¹) α (p + q + r + 3 : ℕ) (p' + q' + r' + 3 : ℕ) C P Q (p + q + r + r' + 4 : ℕ) =
      qInt (Real.exp h + (Real.exp h)⁻¹) (p + q + 2) * (qInt (Real.exp h + (Real.exp h)⁻¹) (q + 2) *
        qInt (Real.exp h + (Real.exp h)⁻¹) (q' + 2)) * (qInt (Real.exp h + (Real.exp h)⁻¹) (p' + 2) *
        qInt (Real.exp h + (Real.exp h)⁻¹) (p + 2)) := by
    unfold recUp
    rw [show ((p + q + r + 3 : ℕ) : ℤ) + (p' + q' + r' + 3 : ℕ) - (p + q + r + r' + 4 : ℕ) = (p + q + 2 : ℕ) by omega,
      show (P : ℤ) - α + 1 = (q + 2 : ℕ) by omega, show (Q : ℤ) - α + 1 = (q' + 2 : ℕ) by omega,
      show (P : ℤ) - C + 1 = (p' + 2 : ℕ) by omega, show (Q : ℤ) - C + 1 = (p + 2 : ℕ) by omega]
    simp only [zInt_natCast]
  have cD : recDown (Real.exp h + (Real.exp h)⁻¹) (p + q + r + 3 : ℕ) (p' + q' + r' + 3 : ℕ) (p + q + r + r' + 4 : ℕ) =
      qInt (Real.exp h + (Real.exp h)⁻¹) (p + q + 4) * (qInt (Real.exp h + (Real.exp h)⁻¹) (r' + 2) *
        qInt (Real.exp h + (Real.exp h)⁻¹) (r + 2)) * (qInt (Real.exp h + (Real.exp h)⁻¹) (p + q + r + 4) *
        qInt (Real.exp h + (Real.exp h)⁻¹) (p' + q' + r' + 4)) := by
    unfold recDown
    rw [show ((p + q + r + 3 : ℕ) : ℤ) + (p' + q' + r' + 3 : ℕ) - (p + q + r + r' + 4 : ℕ) + 2 = (p + q + 4 : ℕ) by omega,
      show ((p + q + r + r' + 4 : ℕ) : ℤ) - (p + q + r + 3 : ℕ) + 1 = (r' + 2 : ℕ) by omega,
      show ((p + q + r + r' + 4 : ℕ) : ℤ) - (p' + q' + r' + 3 : ℕ) + 1 = (r + 2 : ℕ) by omega,
      show ((p + q + r + 3 : ℕ) : ℤ) + 1 = (p + q + r + 4 : ℕ) by omega,
      show ((p' + q' + r' + 3 : ℕ) : ℤ) + 1 = (p' + q' + r' + 4 : ℕ) by omega]
    simp only [zInt_natCast]
  have sE : Real.sinh (x - h) = qInt (Real.exp h + (Real.exp h)⁻¹) (p + q + 2) * Real.sinh h := by
    rw [qInt_mul_sinh]; congr 1; simp only [x, len]; push_cast; ring
  have sE' : Real.sinh (x + h) = qInt (Real.exp h + (Real.exp h)⁻¹) (p + q + 4) * Real.sinh h := by
    rw [qInt_mul_sinh]; congr 1; simp only [x, len]; push_cast; ring
  rw [cU, cD] at rr
  rw [sE, sE', show faceRoot (x + h) a b c d = 4 * (faceRoot (x + h) a b c d / 4) by ring, ← w1,
    show faceRoot (x - h) a b c d = 4 * (faceRoot (x - h) a b c d / 4) by ring, ← w2]
  change _ * _ * _ * (norm6 _ _ * _) + _ * _ * _ * (norm6 _ _ * _) = _ * (norm6 _ _ * _)
  set k₁ := √((qInt (Real.exp h + (Real.exp h)⁻¹) (p + 2) * qInt (Real.exp h + (Real.exp h)⁻¹) (q + 2) *
    qInt (Real.exp h + (Real.exp h)⁻¹) (r + 1) * qInt (Real.exp h + (Real.exp h)⁻¹) (p + q + r + 5)) *
    (qInt (Real.exp h + (Real.exp h)⁻¹) (p' + 2) * qInt (Real.exp h + (Real.exp h)⁻¹) (q' + 2) *
    qInt (Real.exp h + (Real.exp h)⁻¹) (r' + 1) * qInt (Real.exp h + (Real.exp h)⁻¹) (p' + q' + r' + 5))) with hk
  have k1 : k₁ * k₁ = _ := Real.mul_self_sqrt (mul_pos (mul_pos (mul_pos (mul_pos (I _) (I _)) (I _)) (I _))
      (mul_pos (mul_pos (mul_pos (I _) (I _)) (I _)) (I _))).le
  have X : qInt (Real.exp h + (Real.exp h)⁻¹) (r + 1) * qInt (Real.exp h + (Real.exp h)⁻¹) (r' + 1) *
      qInt (Real.exp h + (Real.exp h)⁻¹) (p + q + r + 5) * qInt (Real.exp h + (Real.exp h)⁻¹) (p' + q' + r' + 5) ≠ 0 :=
    (mul_pos (mul_pos (mul_pos (I _) (I _)) (I _)) (I _)).ne'
  have t1 : k₁ * norm6 (Real.exp h + (Real.exp h)⁻¹) (setE n (p + q + 4)) =
      norm6 (Real.exp h + (Real.exp h)⁻¹) (setE n (p + q + 2)) * (qInt (Real.exp h + (Real.exp h)⁻¹) (p + 2) *
        qInt (Real.exp h + (Real.exp h)⁻¹) (q + 2) * qInt (Real.exp h + (Real.exp h)⁻¹) (p' + 2) *
        qInt (Real.exp h + (Real.exp h)⁻¹) (q' + 2)) := by
    refine mul_right_cancel₀ X ?_
    linear_combination k₁ * u1 + norm6 (Real.exp h + (Real.exp h)⁻¹) (setE n (p + q + 2)) * k1
  clear_value k₁
  generalize tetraSum (Real.exp h + (Real.exp h)⁻¹) (setE n (p + q + 4)) = R4 at *
  generalize tetraSum (Real.exp h + (Real.exp h)⁻¹) (setE n (p + q + 2)) = R2 at *
  generalize tetraSum (Real.exp h + (Real.exp h)⁻¹) (setE n (p + q)) = R0 at *
  generalize norm6 (Real.exp h + (Real.exp h)⁻¹) (setE n (p + q + 4)) = T4 at *
  generalize norm6 (Real.exp h + (Real.exp h)⁻¹) (setE n (p + q + 2)) = T2 at *
  generalize norm6 (Real.exp h + (Real.exp h)⁻¹) (setE n (p + q)) = T0 at *
  generalize recMid (Real.exp h + (Real.exp h)⁻¹) _ _ _ _ _ _ _ = M at *
  linear_combination (4 * qInt (Real.exp h + (Real.exp h)⁻¹) (p + q + 2) * Real.sinh h ^ 5 * R4) * t1 -
    (4 * qInt (Real.exp h + (Real.exp h)⁻¹) (p + q + 4) * Real.sinh h ^ 5 * R0) * u2 +
    4 * Real.sinh h ^ 5 * T2 * rr - 4 * T2 * R2 * cM

end QOU.TaylorWoodward
