import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

/-!
# `GaroufalidisWheelerFigureEightModular`, step 2 of 5: `M21_generators`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.7, eqs. (31)–(33).

In `M₂₁` (31), four thetas over six, the quadratic exponentials of `th_S` cancel up to a constant
and two square roots remain in the denominator, which is weight `1`. The four factors
`θ(±tλq^{±1/4})` are permuted. The composite of the two laws says that `M₂₁` is odd in `(z, u)`.

Archimedean step: T3 M21_generators
-/

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open QOU.QCalculus.GaroufalidisWheelerSlash Complex
open scoped MatrixGroups

noncomputable section

/-- **The laws of `M₂₁` under `TST : τ ↦ τ/(τ + 1)` and `STS : τ ↦ −τ/(τ − 1)`**, weight `1`,
and `M₂₁(−z, −u, τ) = −M₂₁(z, u, τ)`. -/
theorem M21_generators (z u : ℂ) {τ : ℂ} (hτ : 0 < τ.im) :
    M21 (z / (τ + 1)) (u / (τ + 1)) (τ / (τ + 1)) = M21 z u τ / (τ + 1) ∧
    M21 (z / (τ - 1)) (u / (τ - 1)) (-τ / (τ - 1)) = M21 z u τ / (τ - 1) ∧
    M21 (-z) (-u) τ = -M21 z u τ := by
  have th_add_one_right : ∀ x τ, th x (τ + 1) = th x τ := by
    intro x τ
    unfold th; rw [show e (τ + 1) = e τ by exact_mod_cast e_add_int τ 1]
  have th_add_one_left : ∀ x τ, th (x + 1) τ = th x τ := by
    intro x τ
    unfold th; rw [show e (x + 1) = e x by exact_mod_cast e_add_int x 1]
  have cpow_half_sq : ∀ w : ℂ, (w ^ (1 / 2 : ℂ)) ^ 2 = w := by
    intro w
    rw [← Complex.cpow_nat_mul]; norm_num
  have th_sub : ∀ (y : ℂ) {τ : ℂ}, 0 < τ.im → th (y - τ) τ = -e y * th y τ := by
    intro y τ hτ
    have h0 : ∀ x, e x ≠ 0 := fun x => Complex.exp_ne_zero _
    have hq : ‖e τ‖ < 1 := by
      unfold e; rw [Complex.norm_exp, Real.exp_lt_one_iff]
      have : (2 * Real.pi * I * τ).re = -(2 * Real.pi * τ.im) := by simp
      rw [this]; have := Real.pi_pos; nlinarith [mul_pos this hτ]
    unfold th
    rw [← MathlibExt.QPochhammerTheta.jacobiTheta_div_q (h0 y) (h0 τ) hq]; congr 1
    rw [eq_inv_mul_iff_mul_eq₀ (h0 τ), ← e_add]; congr 1; ring
  have neg_e : ∀ x, -e x = e (x + 1 / 2) := by
    intro x
    rw [e_add, e_half, mul_neg_one]
  have M21_eq_th : ∀ z u τ, M21 z u τ =
    (th (z + τ) τ * th (z + u) τ * th (z + u - τ / 2) τ * th (z + 2 * u - τ / 2) τ) /
    (th (z + u + τ / 4) τ * th (z + u + τ / 4 + 1 / 2) τ * th (z + u - τ / 4) τ *
      th (z + u - τ / 4 + 1 / 2) τ * th (u - τ) τ * th (u - 3 * τ / 2) τ) := by
    intro z u τ
    unfold M21 M21Num M21Den th
    simp only [neg_e, sq, ← e_add]
    congr! 4 <;> ring_nf
  have e_neg_quarter : e (-(1 / 4)) = -I := by
    unfold e
    rw [show 2 * (Real.pi : ℂ) * I * -(1 / 4) = -(Real.pi / 2 * I) by ring, Complex.exp_neg,
      Complex.exp_pi_div_two_mul_I, Complex.inv_I]
  have e_neg : ∀ x, e (-x) = (e x)⁻¹ := by
    intro x
    refine eq_inv_of_mul_eq_one_left ?_
    rw [← e_add, neg_add_cancel]; simp [e]
  have theta_ratio : ∀ {s j a₁ a₂ a₃ a₄ b₁ b₂ b₃ b₄ b₅ b₆ : ℂ} {x₁ x₂ x₃ x₄ y₁ y₂ y₃ y₄ y₅ y₆ : ℂ}
    (hs : s ≠ 0) (hs2 : s ^ 2 = -I * j) (hj : j ≠ 0) (h₁ : b₁ ≠ 0) (h₂ : b₂ ≠ 0) (h₃ : b₃ ≠ 0)
    (h₄ : b₄ ≠ 0) (h₅ : b₅ ≠ 0) (h₆ : b₆ ≠ 0)
    (h : a₁ * a₂ * a₃ * a₄ = -I * (b₁ * b₂ * b₃ * b₄ * b₅ * b₆)),
      (s * a₁ * x₁ * (s * a₂ * x₂) * (s * a₃ * x₃) * (s * a₄ * x₄)) /
        (s * b₁ * y₁ * (s * b₂ * y₂) * (s * b₃ * y₃) * (s * b₄ * y₄) * (s * b₅ * y₅) *
          (s * b₆ * y₆)) =
      x₁ * x₂ * x₃ * x₄ / (y₁ * y₄ * y₃ * y₂ * y₅ * y₆) / j := by
    intro s j a₁ a₂ a₃ a₄ b₁ b₂ b₃ b₄ b₅ b₆ x₁ x₂ x₃ x₄ y₁ y₂ y₃ y₄ y₅ y₆ hs hs2 hj h₁ h₂ h₃ h₄ h₅ h₆ h
    have hB : b₁ * b₂ * b₃ * b₄ * b₅ * b₆ ≠ 0 := by simp [h₁, h₂, h₃, h₄, h₅, h₆]
    rw [show s * a₁ * x₁ * (s * a₂ * x₂) * (s * a₃ * x₃) * (s * a₄ * x₄) =
        (s ^ 4 * (a₁ * a₂ * a₃ * a₄)) * (x₁ * x₂ * x₃ * x₄) by ring,
      show s * b₁ * y₁ * (s * b₂ * y₂) * (s * b₃ * y₃) * (s * b₄ * y₄) * (s * b₅ * y₅) *
          (s * b₆ * y₆) = (s ^ 4 * s ^ 2 * (b₁ * b₂ * b₃ * b₄ * b₅ * b₆)) *
            (y₁ * y₄ * y₃ * y₂ * y₅ * y₆) by ring, mul_div_mul_comm, h, hs2,
      show s ^ 4 * (-I * (b₁ * b₂ * b₃ * b₄ * b₅ * b₆)) /
        (s ^ 4 * (-I * j) * (b₁ * b₂ * b₃ * b₄ * b₅ * b₆)) = 1 / j by
        have := I_ne_zero; field_simp]
    ring
  have M21_TST : ∀ (z u : ℂ) {τ : ℂ}, τ + 1 ≠ 0 →
      M21 (z / (τ + 1)) (u / (τ + 1)) (τ / (τ + 1)) = M21 z u τ / (τ + 1) := by
    intro z u τ hj
    have key : ∀ y x, y = x / (τ + 1) → th y (τ / (τ + 1)) =
        (-I * (τ + 1)) ^ (1 / 2 : ℂ) * e ((x + τ / 2) ^ 2 / (2 * (τ + 1))) * th x τ := by
      rintro _ x rfl
      rw [← th_add_one_right x τ, ← show -1 / (τ + 1) + 1 = τ / (τ + 1) by field_simp; ring,
        th_add_one_right, th_S x hj]
      congr 4; ring
    have hs : (-I * (τ + 1)) ^ (1 / 2 : ℂ) ≠ 0 := by simp [Complex.cpow_eq_zero_iff, hj]
    have hs2 := cpow_half_sq (-I * (τ + 1))
    have half : ∀ y : ℂ, th (y + 1 / 2) (τ / (τ + 1)) = th (y - 1 / 2) (τ / (τ + 1)) := fun y => by
      rw [← th_add_one_left (y - 1 / 2)]; congr 1; ring
    rw [M21_eq_th, M21_eq_th,
      half (z / (τ + 1) + u / (τ + 1) + τ / (τ + 1) / 4),
      key _ (z + τ) (by ring), key _ (z + u) (by ring), key _ (z + u - τ / 2) (by ring),
      key _ (z + 2 * u - τ / 2) (by ring), key _ (z + u + τ / 4) (by ring),
      key _ (z + u - τ / 4 - 1 / 2) (by field_simp; ring), key _ (z + u - τ / 4) (by ring),
      key _ (z + u + τ / 4 + 1 / 2) (by field_simp; ring), key _ (u - τ) (by ring),
      key _ (u - 3 * τ / 2) (by ring),
      ← show th (z + u - τ / 4 - 1 / 2) τ = th (z + u - τ / 4 + 1 / 2) τ by
        rw [← th_add_one_left (z + u - τ / 4 - 1 / 2)]; congr 1; ring]
    have hE : e ((z + τ + τ / 2) ^ 2 / (2 * (τ + 1))) * e ((z + u + τ / 2) ^ 2 / (2 * (τ + 1))) *
        e ((z + u - τ / 2 + τ / 2) ^ 2 / (2 * (τ + 1))) *
        e ((z + 2 * u - τ / 2 + τ / 2) ^ 2 / (2 * (τ + 1))) =
        -I * (e ((z + u + τ / 4 + τ / 2) ^ 2 / (2 * (τ + 1))) *
        e ((z + u - τ / 4 - 1 / 2 + τ / 2) ^ 2 / (2 * (τ + 1))) *
        e ((z + u - τ / 4 + τ / 2) ^ 2 / (2 * (τ + 1))) *
        e ((z + u + τ / 4 + 1 / 2 + τ / 2) ^ 2 / (2 * (τ + 1))) *
        e ((u - τ + τ / 2) ^ 2 / (2 * (τ + 1))) *
        e ((u - 3 * τ / 2 + τ / 2) ^ 2 / (2 * (τ + 1)))) := by
      rw [← e_neg_quarter]; simp only [← e_add]; congr 1; field_simp; ring
    exact theta_ratio hs (by rw [hs2]) hj (e_ne_zero _) (e_ne_zero _) (e_ne_zero _) (e_ne_zero _)
      (e_ne_zero _) (e_ne_zero _) hE
  have hp : τ + 1 ≠ 0 := fun h => by simpa [hτ.ne'] using congrArg Complex.im h
  have hm : τ - 1 ≠ 0 := fun h => by simpa [hτ.ne'] using congrArg Complex.im h
  have M21_STS : M21 (z / (τ - 1)) (u / (τ - 1)) (-τ / (τ - 1)) = M21 z u τ / (τ - 1) := by
    have hj := hm
    have per : ∀ x, th x (τ - 1) = th x τ := fun x => by
      rw [← th_add_one_right x (τ - 1), sub_add_cancel]
    have key : ∀ y x, y = x / (τ - 1) → th y (-τ / (τ - 1)) =
        (-I * (τ - 1)) ^ (1 / 2 : ℂ) * e ((x + τ / 2 - 1) ^ 2 / (2 * (τ - 1))) * th x τ := by
      rintro _ x rfl
      rw [← th_add_one_right _ (-τ / (τ - 1)), show -τ / (τ - 1) + 1 = -1 / (τ - 1) by
        field_simp; ring, th_S x hj, per]
      congr 4; ring
    have hs : (-I * (τ - 1)) ^ (1 / 2 : ℂ) ≠ 0 := by simp [Complex.cpow_eq_zero_iff, hj]
    have hs2 := cpow_half_sq (-I * (τ - 1))
    have half : ∀ y : ℂ, th (y - 1 / 2) τ = th (y + 1 / 2) τ := fun y => by
      rw [← th_add_one_left (y - 1 / 2)]; congr 1; ring
    have half' : ∀ y : ℂ, th (y + 1 / 2) (-τ / (τ - 1)) = th (y - 1 / 2) (-τ / (τ - 1)) :=
      fun y => by rw [← th_add_one_left (y - 1 / 2)]; congr 1; ring
    have s1 : th (z - τ) τ = e (2 * z + τ) * th (z + τ) τ := by
      have h := th_sub (z + τ) hτ
      rw [th_sub z hτ, show th z τ = -e (z + τ) * th (z + τ) τ by rw [← h]; congr 1; ring,
        show 2 * z + τ = z + (z + τ) by ring, e_add z (z + τ)]; ring
    have s2 : ∀ a, th (a + τ / 2) τ = -e (-(a + τ / 2)) * th (a - τ / 2) τ := fun a => by
      have h := th_sub (a + τ / 2) hτ
      rw [show a - τ / 2 = a + τ / 2 - τ by ring, h, e_neg, ← mul_assoc, neg_mul_neg,
        inv_mul_cancel₀ (e_ne_zero _), one_mul]
    have s5 : th (u + τ) τ = e (-(2 * u + τ)) * th (u - τ) τ := by
      have h := th_sub (u + τ) hτ
      rw [add_sub_cancel_right] at h
      rw [th_sub u hτ, h, show 2 * u + τ = u + (u + τ) by ring, e_neg, e_add u (u + τ)]
      have := e_ne_zero u; have := e_ne_zero (u + τ); field_simp
    have s6 : th (u + 3 * τ / 2) τ = -e (-(3 * u + 3 * τ / 2)) * th (u - 3 * τ / 2) τ := by
      have h1 := th_sub (u + 3 * τ / 2) hτ
      have h2 := th_sub (u + τ / 2) hτ
      have h3 := th_sub (u - τ / 2) hτ
      rw [show u + 3 * τ / 2 - τ = u + τ / 2 by ring] at h1
      rw [show u + τ / 2 - τ = u - τ / 2 by ring] at h2
      rw [show u - τ / 2 - τ = u - 3 * τ / 2 by ring] at h3
      rw [h3, h2, h1, show 3 * u + 3 * τ / 2 = (u + 3 * τ / 2) + (u + τ / 2) + (u - τ / 2) by ring,
        e_neg, e_add, e_add]
      have hA := e_ne_zero (u + 3 * τ / 2)
      have hB := e_ne_zero (u + τ / 2)
      have hC := e_ne_zero (u - τ / 2)
      generalize e (u + 3 * τ / 2) = A at hA ⊢
      generalize e (u + τ / 2) = B at hB ⊢
      generalize e (u - τ / 2) = C at hC ⊢
      generalize th (u + 3 * τ / 2) τ = X
      field_simp
    rw [M21_eq_th, M21_eq_th,
      half' (z / (τ - 1) + u / (τ - 1) - -τ / (τ - 1) / 4),
      key _ (z - τ) (by ring), key _ (z + u) (by ring), key _ (z + u + τ / 2) (by ring),
      key _ (z + 2 * u + τ / 2) (by ring), key _ (z + u - τ / 4) (by ring),
      key _ (z + u + τ / 4 - 1 / 2) (by field_simp; ring), key _ (z + u + τ / 4) (by ring),
      key _ (z + u - τ / 4 + 1 / 2) (by field_simp; ring), key _ (u + τ) (by ring),
      key _ (u + 3 * τ / 2) (by ring), half (z + u + τ / 4), s1, s2 (z + u), s2 (z + 2 * u), s5, s6]
    have hE : (e ((z - τ + τ / 2 - 1) ^ 2 / (2 * (τ - 1))) * e (2 * z + τ)) *
        e ((z + u + τ / 2 - 1) ^ 2 / (2 * (τ - 1))) *
        (e ((z + u + τ / 2 + τ / 2 - 1) ^ 2 / (2 * (τ - 1))) * -e (-(z + u + τ / 2))) *
        (e ((z + 2 * u + τ / 2 + τ / 2 - 1) ^ 2 / (2 * (τ - 1))) * -e (-(z + 2 * u + τ / 2))) =
        -I * (e ((z + u - τ / 4 + τ / 2 - 1) ^ 2 / (2 * (τ - 1))) *
        e ((z + u + τ / 4 - 1 / 2 + τ / 2 - 1) ^ 2 / (2 * (τ - 1))) *
        e ((z + u + τ / 4 + τ / 2 - 1) ^ 2 / (2 * (τ - 1))) *
        e ((z + u - τ / 4 + 1 / 2 + τ / 2 - 1) ^ 2 / (2 * (τ - 1))) *
        (e ((u + τ + τ / 2 - 1) ^ 2 / (2 * (τ - 1))) * e (-(2 * u + τ))) *
        (e ((u + 3 * τ / 2 + τ / 2 - 1) ^ 2 / (2 * (τ - 1))) * -e (-(3 * u + 3 * τ / 2)))) := by
      rw [← e_neg_quarter]
      simp only [neg_e, ← e_add]
      refine Eq.trans ?_ (e_add_int _ 2)
      congr 1; push_cast; field_simp; ring
    refine Eq.trans ?_ ((theta_ratio (x₁ := th (z + τ) τ) (x₂ := th (z + u) τ)
      (x₃ := th (z + u - τ / 2) τ) (x₄ := th (z + 2 * u - τ / 2) τ)
      (y₁ := th (z + u - τ / 4) τ) (y₂ := th (z + u + τ / 4 + 1 / 2) τ)
      (y₃ := th (z + u + τ / 4) τ) (y₄ := th (z + u - τ / 4 + 1 / 2) τ)
      (y₅ := th (u - τ) τ) (y₆ := th (u - 3 * τ / 2) τ) hs hs2 hj (e_ne_zero _) (e_ne_zero _)
      (e_ne_zero _) (e_ne_zero _) (mul_ne_zero (e_ne_zero _) (e_ne_zero _))
      (mul_ne_zero (e_ne_zero _) (neg_ne_zero.mpr (e_ne_zero _))) hE).trans ?_)
    · congr 1 <;> ring
    · congr 2; ring
  refine ⟨M21_TST z u hp, M21_STS, ?_⟩
  have h1 := M21_STS
  have hs : -τ / (τ - 1) + 1 = -1 / (τ - 1) := by field_simp; ring
  have h2 := M21_TST (z / (τ - 1)) (u / (τ - 1)) (τ := -τ / (τ - 1))
    (by rw [hs]; exact div_ne_zero (by norm_num) hm)
  rw [hs, h1, show z / (τ - 1) / (-1 / (τ - 1)) = -z by field_simp,
    show u / (τ - 1) / (-1 / (τ - 1)) = -u by field_simp,
    show -τ / (τ - 1) / (-1 / (τ - 1)) = τ by field_simp] at h2
  rw [h2]; field_simp

end

end QOU.QCalculus.GaroufalidisWheelerFigureEight
