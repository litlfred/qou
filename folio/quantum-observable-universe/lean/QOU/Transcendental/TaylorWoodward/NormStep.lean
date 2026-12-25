import MathlibExt.TetrahedronLengths
import MathlibExt.QuantumSixJ.TetrahedronLabels
import QOU.Transcendental.TaylorWoodward.MiddleCoefficient
import QOU.Transcendental.TaylorWoodward.Defs
import QOU.Transcendental.TaylorWoodward.QuantumFactorialPos

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron
open MathlibExt.QuantumSixJ

/-- the normalisation of the `6j` symbol -/
noncomputable def norm6 (δ : ℝ) (n : Fin 4 → Fin 4 → ℕ) : ℝ := √(tetraNum δ n / tetraDen δ n)

/-- one step in the edge `01` -/
theorem norm6_step {t : ℝ} (ht : 0 < t) {n : Fin 4 → Fin 4 → ℕ} {p q r p' q' r' : ℕ}
    (h01 : p + q = p' + q') (h12 : n 1 2 = q + r + 1) (h02 : n 0 2 = p + r + 1)
    (h13 : n 1 3 = q' + r' + 1) (h03 : n 0 3 = p' + r' + 1) :
    let δ := Real.exp t + (Real.exp t)⁻¹
    norm6 δ (setE n (p + q + 2)) * (qInt δ (r + 1) * qInt δ (r' + 1) * qInt δ (p + q + r + 3) *
      qInt δ (p' + q' + r' + 3)) =
    norm6 δ (setE n (p + q)) * √((qInt δ (p + 1) * qInt δ (q + 1) * qInt δ (r + 1) * qInt δ (p + q + r + 3)) *
      (qInt δ (p' + 1) * qInt δ (q' + 1) * qInt δ (r' + 1) * qInt δ (p' + q' + r' + 3))) := by
  intro δ
  have F : ∀ n, 0 < qFact δ n := fun n => (qInt_qFact_pos ht n).2
  have I : ∀ n, 0 < qInt δ (n + 1) := fun n => (qInt_qFact_pos ht n).1
  have pN : ∀ x y z, 0 < triNum δ x y z := fun x y z => mul_pos (mul_pos (F _) (F _)) (F _)
  have pD : ∀ x y z, 0 < triDen δ x y z := fun x y z => F _
  have s1 := triNum_step δ p q r
  have s2 := triDen_step δ p q r
  have s3 := triNum_step δ p' q' r'
  have s4 := triDen_step δ p' q' r'
  rw [← h01] at s3 s4
  rw [show p + q + r' + 3 = p' + q' + r' + 3 by omega] at s4
  have key : tetraNum δ (setE n (p + q + 2)) / tetraDen δ (setE n (p + q + 2)) *
      (qInt δ (r + 1) * qInt δ (r' + 1) * qInt δ (p + q + r + 3) * qInt δ (p' + q' + r' + 3)) =
      tetraNum δ (setE n (p + q)) / tetraDen δ (setE n (p + q)) *
        ((qInt δ (p + 1) * qInt δ (q + 1)) * (qInt δ (p' + 1) * qInt δ (q' + 1))) := by
    unfold tetraNum tetraDen
    simp only [setE_01, setE_02, setE_03, setE_12, setE_13, setE_23]
    rw [h12, h02, h13, h03, s2, s4]
    have q1 := (pD (p + q) (q + r + 1) (p + r + 1)).ne'
    have q2 := (pD (p + q) (q' + r' + 1) (p' + r' + 1)).ne'
    have q3 := (pD (p + r + 1) (n 2 3) (p' + r' + 1)).ne'
    have q4 := (pD (q + r + 1) (n 2 3) (q' + r' + 1)).ne'
    have q5 := (I (p + q + r + 2)).ne'
    have q6 := (I (p' + q' + r' + 2)).ne'
    generalize triDen δ (p + q) (q + r + 1) (p + r + 1) = d1 at *
    generalize triDen δ (p + q) (q' + r' + 1) (p' + r' + 1) = d2 at *
    generalize triDen δ (p + r + 1) (n 2 3) (p' + r' + 1) = d3 at *
    generalize triDen δ (q + r + 1) (n 2 3) (q' + r' + 1) = d4 at *
    generalize triNum δ (p + r + 1) (n 2 3) (p' + r' + 1) = c1 at *
    generalize triNum δ (q + r + 1) (n 2 3) (q' + r' + 1) = c2 at *
    rw [div_mul_eq_mul_div, div_mul_eq_mul_div, div_eq_div_iff (by positivity) (by positivity)]
    linear_combination (c1 * c2 * d1 * d2 * d3 * d4 * qInt δ (p + q + r + 3) * qInt δ (p' + q' + r' + 3)) *
      ((triNum δ (p + q + 2) (q' + r' + 1) (p' + r' + 1) * qInt δ (r' + 1)) * s1 +
        (triNum δ (p + q) (q + r + 1) (p + r + 1) * (qInt δ (p + 1) * qInt δ (q + 1))) * s3)
  have g : ∀ X Y Q P : ℝ, 0 < Q → 0 < P → 0 ≤ X → X * Q = Y * P → √X * Q = √Y * √(P * Q) := by
    intro X Y Q P hQ hP hX h
    have hY : 0 ≤ Y := by
      have := mul_nonneg hX hQ.le; rw [h] at this; exact nonneg_of_mul_nonneg_left this hP
    rw [← Real.sqrt_mul hY, ← mul_assoc, ← h, mul_assoc, Real.sqrt_mul hX, Real.sqrt_mul_self hQ.le]
  unfold norm6
  rw [g _ _ _ _ (mul_pos (mul_pos (mul_pos (I _) (I _)) (I _)) (I _))
    (mul_pos (mul_pos (I _) (I _)) (mul_pos (I _) (I _))) ?_ key]
  · congr 2; ring
  · exact div_nonneg (mul_pos (mul_pos (mul_pos (pN _ _ _) (pN _ _ _)) (pN _ _ _)) (pN _ _ _)).le
      (mul_pos (mul_pos (mul_pos (pD _ _ _) (pD _ _ _)) (pD _ _ _)) (pD _ _ _)).le

end QOU.TaylorWoodward
