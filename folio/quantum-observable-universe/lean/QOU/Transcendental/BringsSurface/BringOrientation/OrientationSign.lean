/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringOrientation.ConstantSign
import QOU.Transcendental.BringsSurface.BringOrientation.FifthRoot

/-!
# The sign of the ratio of the two integrals

Let `(l², 1, l⁴, l³, l)` be the first corner of the fundamental triangle, with `l⁵ = 1`. Then
`l = exp (± 2πi/5)`, and the sign determines the sign of the imaginary part of `α/β`.

**Why.** Let `m` be the integral of the form of `x₁` along the third side, and `N` the integral of
the form of `x₀ + x₄`. The first is real, and `α = m + 2 N`, `β = 5 (N - m)`, `2 Re N = -m`. So the
sign of `Im (α/β)` is the opposite of the sign of `m Im N`. The real part of `x₀/x₁ + 1/4` and the
imaginary part of `(x₀ + x₄)/x₁` have no zeros on the side, by the equations of the curve. So their
signs at the corner are the signs of the integrals.

Archimedean step: T3 `ChamberIntegrals.sign_im_ratio`
-/

set_option autoImplicit false

open Set ComplexConjugate

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
    CompactSurface

open QOU.Brings.CurveChambers QOU.Brings.ChamberTable QOU.Brings.TriangleSides

namespace RiemannSurfaceField

variable {X : CompactRiemannSurface} {B : BringSetup X} (I : ChamberIntegrals B)

theorem ChamberIntegrals.sign_im_ratio : ∃ l : ℂ, (∃ c : ℂ, c ≠ 0 ∧
    B.F (B.s (cor 0)) (B.s (cor 0)) = c • ![l ^ 2, 1, l ^ 4, l ^ 3, l]) ∧
    ((l = Complex.exp (2 * Real.pi * Complex.I / 5) ∧ (I.α / I.β).im < 0) ∨
      (l = Complex.exp (-(2 * Real.pi * Complex.I / 5)) ∧ 0 < (I.α / I.β).im)) := by
  obtain ⟨l, h5, h1, c, hc, hF'⟩ := B.exists_corner_root
  have hF : B.F (B.s (cor 0)) (B.s (cor 0)) = c • ![l ^ 2, 1, l ^ 4, l ^ 3, l] := hF'
  have hq : ∀ u ∈ Ico (0 : ℝ) 1, ∃ p q r s : ℝ, BringRealSide.IsReal p q r s ∧
      B.F (B.s (sideT u)) (B.s (sideT u)) 0 / B.F (B.s (sideT u)) (B.s (sideT u)) 1 = ⟨p, q⟩ ∧
      B.F (B.s (sideT u)) (B.s (sideT u)) 4 / B.F (B.s (sideT u)) (B.s (sideT u)) 1 = ⟨r, -s⟩ :=
    fun u hu => B.exists_side_coordinates (sideT u).2
    (sideT_apply (Ico_subset_Icc_self hu)).2 fun h =>
      (sub_pos.2 hu.2).ne' ((sideT_apply (Ico_subset_Icc_self hu)).1.symm.trans h)
  -- the two signs
  have g1 := I.sign_of_ratio ![1, 1 / 4, 0, 0, 0] fun u hu => by
    obtain ⟨p, q, r, s, hr, e0, e4⟩ := hq u hu
    have hx : B.F (B.s (sideT u)) (B.s (sideT u)) 1 ≠ 0 := B.coord_one_ne (sideT u).2
      (sideT_apply (Ico_subset_Icc_self hu)).2 fun h =>
        (sub_pos.2 hu.2).ne' ((sideT_apply (Ico_subset_Icc_self hu)).1.symm.trans h)
    have e : (∑ j, (![1, 1 / 4, 0, 0, 0] : Fin 5 → ℂ) j * B.F (B.s (sideT u)) (B.s (sideT u)) j) /
        B.F (B.s (sideT u)) (B.s (sideT u)) 1 = ⟨p, q⟩ + ((1 / 4 : ℝ) : ℂ) := by
      refine Eq.trans ?_ (congrArg (· + ((1 / 4 : ℝ) : ℂ)) e0)
      simp only [Fin.sum_univ_five, Matrix.cons_val]
      push_cast
      field_simp
      ring
    rw [e, Complex.add_re, Complex.ofReal_re]
    exact fun h => hr.ne_quarter (by linear_combination 4 * h)
  have g2 := I.sign_of_ratio ![-Complex.I, 0, 0, 0, -Complex.I] fun u hu => by
    obtain ⟨p, q, r, s, hr, e0, e4⟩ := hq u hu
    have e : (∑ j, (![-Complex.I, 0, 0, 0, -Complex.I] : Fin 5 → ℂ) j *
        B.F (B.s (sideT u)) (B.s (sideT u)) j) / B.F (B.s (sideT u)) (B.s (sideT u)) 1 =
        -Complex.I * (⟨p, q⟩ + ⟨r, -s⟩) := by
      refine Eq.trans ?_ (congrArg₂ (fun a b => -Complex.I * (a + b)) e0 e4)
      simp only [Fin.sum_univ_five, Matrix.cons_val]
      ring
    rw [e]
    simp only [neg_mul, Complex.neg_re, Complex.mul_re, Complex.I_re, Complex.I_im, Complex.add_re,
      Complex.add_im]
    exact fun h => hr.ne (by linear_combination h)
  have v1 : (∑ j, (![1, 1 / 4, 0, 0, 0] : Fin 5 → ℂ) j * B.F (B.s (cor 0)) (B.s (cor 0)) j) /
      B.F (B.s (cor 0)) (B.s (cor 0)) 1 = l ^ 2 + ((1 / 4 : ℝ) : ℂ) := by
    rw [hF]
    simp only [Pi.smul_apply, smul_eq_mul, Fin.sum_univ_five, Matrix.cons_val]
    push_cast
    field_simp
    ring
  have v2 : (∑ j, (![-Complex.I, 0, 0, 0, -Complex.I] : Fin 5 → ℂ) j *
      B.F (B.s (cor 0)) (B.s (cor 0)) j) / B.F (B.s (cor 0)) (B.s (cor 0)) 1 =
      -Complex.I * (l ^ 2 + l) := by
    rw [hF]
    simp only [Pi.smul_apply, smul_eq_mul, Fin.sum_univ_five, Matrix.cons_val]
    field_simp
    ring
  rw [v1, Complex.add_re, Complex.ofReal_re] at g1
  rw [v2, neg_mul, Complex.neg_re, Complex.I_mul_re, neg_neg] at g2
  simp only [Fin.sum_univ_five, Matrix.cons_val, one_mul, zero_mul, add_zero, neg_mul] at g1 g2
  -- the relations at the second corner
  have c12 : (cor 1).1 2 = 0 := corner_ne (R := ℝ) (k := 1) (e := 2) (by decide)
  have c10 : (cor 1).1 0 = 0 := corner_ne (R := ℝ) (k := 1) (e := 0) (by decide)
  have c2 : ∀ j, conj (I.P j (cor 1)) = I.P (s2 j) (cor 1) := fun j => by
    rw [← I.Q_eq]; exact I.side2 (cor 1) c12 j
  have c0 : ∀ j, I.P (s2 j) (cor 1) + I.P (s5 j) (cor 1) = I.α * (cA j / 3) + I.β * (cB j / 15) :=
    fun j => by
      rw [← I.side2 (cor 1) c12 j]
      exact I.side0 (cor 1) c10 j
  have a0 : I.P 3 (cor 1) + I.P 0 (cor 1) = I.α * (((-3 : ℤ) : ℂ) / 3) + I.β *
      (((6 : ℤ) : ℂ) / 15) := c0 0
  have a1 : I.P 1 (cor 1) + I.P 1 (cor 1) = I.α * (((2 : ℤ) : ℂ) / 3) + I.β *
      (((-4 : ℤ) : ℂ) / 15) := c0 1
  have a2 : I.P 4 (cor 1) + I.P 2 (cor 1) = I.α * (((2 : ℤ) : ℂ) / 3) + I.β *
      (((-4 : ℤ) : ℂ) / 15) := c0 2
  have a3 : I.P 0 (cor 1) + I.P 4 (cor 1) = I.α * (((1 : ℤ) : ℂ) / 3) + I.β *
      (((1 : ℤ) : ℂ) / 15) := c0 3
  have b0 : conj (I.P 0 (cor 1)) = I.P 3 (cor 1) := c2 0
  have b1 : conj (I.P 1 (cor 1)) = I.P 1 (cor 1) := c2 1
  have b4 : conj (I.P 4 (cor 1)) = I.P 2 (cor 1) := c2 4
  rw [← b0] at a0
  rw [← b4] at a2
  push_cast at a0 a1 a2 a3
  have hα : I.α = I.P 1 (cor 1) + 2 * (I.P 0 (cor 1) + I.P 4 (cor 1)) := by
    linear_combination (-1 / 2) * a1 - 2 * a3
  have hβ : I.β = 5 * (I.P 0 (cor 1) + I.P 4 (cor 1)) - 5 * I.P 1 (cor 1) := by
    linear_combination (5 / 2) * a1 - 5 * a3
  have r0 : (I.P 0 (cor 1)).re = -3 / 2 * (I.P 1 (cor 1)).re := by
    have h := congrArg Complex.re (show conj (I.P 0 (cor 1)) + I.P 0 (cor 1) = -3 * I.P 1 (cor 1) by
      linear_combination a0 + (3 / 2) * a1)
    simp at h
    linarith
  have r4 : (I.P 4 (cor 1)).re = (I.P 1 (cor 1)).re := by
    have h := congrArg Complex.re (show I.P 4 (cor 1) + conj (I.P 4 (cor 1)) = 2 * I.P 1 (cor 1) by
      linear_combination a2 - a1)
    simp at h
    linarith
  have i1 : (I.P 1 (cor 1)).im = 0 := Complex.conj_eq_iff_im.1 b1
  generalize I.P 0 (cor 1) = P0 at *
  generalize I.P 1 (cor 1) = P1 at *
  generalize I.P 4 (cor 1) = P4 at *
  have t1 : (P0 + 1 / 4 * P1).re = -5 / 4 * P1.re := by
    simp only [Complex.add_re, r0, show ((1 : ℂ) / 4 * P1).re = 1 / 4 * P1.re by
      rw [show (1 : ℂ) / 4 = ((1 / 4 : ℝ) : ℂ) by push_cast; ring, Complex.re_ofReal_mul]]
    ring
  have t2 : (-(Complex.I * P0) + -(Complex.I * P4)).re = (P0 + P4).im := by
    simp
  rw [t1] at g1
  rw [t2] at g2
  have hm : P1.re ≠ 0 := fun h => by rw [h] at g1; simp at g1
  have hl : (l ^ 2).re < -1 / 4 := by
    by_contra h
    have h2 : 0 ≤ ((l ^ 2).re + 1 / 4) * P1.re ^ 2 := mul_nonneg (by linarith) (sq_nonneg _)
    linarith [show ((l ^ 2).re + 1 / 4) * (P1.re * (-5 / 4 * P1.re)) =
      -(5 / 4) * (((l ^ 2).re + 1 / 4) * P1.re ^ 2) by ring]
  have kα : I.α.re = 0 ∧ I.α.im = 2 * (P0 + P4).im := by
    rw [hα]
    constructor
    · simp [r0, r4]; ring
    · simp [i1]
  have kβ : I.β.re = -15 / 2 * P1.re := by
    rw [hβ]
    simp [r0, r4]; ring
  have hN : 0 < Complex.normSq I.β := Complex.normSq_pos.2 fun h => hm (by
    rw [h, Complex.zero_re] at kβ; linarith)
  have him : (I.α / I.β).im = -(15 / Complex.normSq I.β) * (P1.re * (P0 + P4).im) := by
    rw [Complex.div_im, kα.1, kα.2, kβ]; ring
  have hN' : 0 < 15 / Complex.normSq I.β := by positivity
  refine ⟨l, ⟨c, hc, hF⟩, ?_⟩
  rcases eq_exp_of_pow_five h5 h1 hl with ⟨e, h⟩ | ⟨e, h⟩
  · refine Or.inl ⟨e, ?_⟩
    rw [him, neg_mul]
    exact neg_neg_of_pos (mul_pos hN' ((mul_pos_iff_of_pos_left h).1 g2))
  · refine Or.inr ⟨e, ?_⟩
    rw [him]
    exact mul_pos_of_neg_of_neg (neg_neg_of_pos hN') ((mul_pos_iff.1 g2).resolve_left fun k =>
        lt_asymm h k.1).2

end RiemannSurfaceField
