import QOU.Transcendental.MathlibExt.QPochhammerTheta.Reflection
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

/-!
# `GaroufalidisWheelerFigureEightModular`, step 2 of 5: `M21_generators`

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.7, eqs. (31)–(33).

In `M₂₁` (31), four thetas over six, the quadratic exponentials of `th_S` cancel up to a constant
and two square roots remain in the denominator, which is weight `1`. The four factors
`θ(±tλq^{±1/4})` are permuted. `M₂₁` is odd in `(z, u)` because `θ(t⁻¹) = −t θ(t)`, and the law
under `STS` is the law under `TST` at `−τ/(τ − 1)` together with that sign.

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
  -- the reflection `θ(t⁻¹) = −t θ(t)` and the shift by `τ` bring every factor back
  have M21_odd : M21 (-z) (-u) τ = -M21 z u τ := by
    have neg : ∀ x, th (-x) τ = -e x * th x τ := fun x => by
      unfold th; rw [e_neg, MathlibExt.QPochhammerTheta.jacobiTheta_inv (e_ne_zero x)]
    have up : ∀ x, th x τ = -e (-x) * th (x - τ) τ := fun x => by
      rw [th_sub x hτ, e_neg, ← mul_assoc, neg_mul_neg, inv_mul_cancel₀ (e_ne_zero x), one_mul]
    have half : ∀ x, th (x - 1 / 2) τ = th (x + 1 / 2) τ := fun x => by
      rw [← th_add_one_left (x - 1 / 2)]; congr 1; ring
    have refl : ∀ x, th (-(x + τ)) τ = th x τ := fun x => by
      rw [neg, ← th_sub _ hτ, add_sub_cancel_right]
    have r1 : th (-z + τ) τ = -e (3 * z) * th (z + τ) τ := by
      rw [show -z + τ = -(z - τ) by ring, neg, th_sub z hτ, up (z + τ), add_sub_cancel_right,
        show 3 * z = (z - τ) + z + (z + τ) by ring, e_add, e_add, e_neg]
      have := e_ne_zero (z + τ); field_simp
    have r2 : ∀ x, th (-x + 1 / 2) τ = e x * th (x + 1 / 2) τ := fun x => by
      rw [show -x + 1 / 2 = -(x - 1 / 2) by ring, neg, half, neg_e, sub_add_cancel]
    have r3 : th (-u - 3 * τ / 2) τ = e (-(2 * u)) * th (u - 3 * τ / 2) τ := by
      rw [show -u - 3 * τ / 2 = -(u + τ / 2 + τ) by ring, refl, up, up (u + τ / 2 - τ),
        ← mul_assoc, neg_mul_neg, ← e_add]
      congr 2 <;> ring
    have hE : e (z + u - τ / 4) * e (z + u - τ / 4) * e (z + u + τ / 4) * e (z + u + τ / 4) *
        e (-u) * e (-(2 * u)) = e (3 * z) * e (z + u) := by
      simp only [← e_add]; congr 1; ring
    rw [M21_eq_th, M21_eq_th, r1, r3, show -z + -u = -(z + u) by ring, neg (z + u),
      show -(z + u) - τ / 2 = -(z + u - τ / 2 + τ) by ring, refl,
      show -z + 2 * -u - τ / 2 = -(z + 2 * u - τ / 2 + τ) by ring, refl,
      show -(z + u) + τ / 4 = -(z + u - τ / 4) by ring, r2, neg,
      show -(z + u) - τ / 4 = -(z + u + τ / 4) by ring, r2, neg,
      show -u - τ = -(u + τ) by ring, refl, up u, ← div_neg]
    refine Eq.trans ?_
      (mul_div_mul_left _ _ (mul_ne_zero (e_ne_zero (3 * z)) (e_ne_zero (z + u))))
    congr 1
    · ring
    · rw [← hE]; ring
  -- `STS` is `TST` at `−τ/(τ − 1)`, up to that sign
  refine ⟨M21_TST z u hp, ?_, M21_odd⟩
  have hs : -τ / (τ - 1) + 1 = -1 / (τ - 1) := by field_simp; ring
  have h := M21_TST (z / (τ - 1)) (u / (τ - 1)) (τ := -τ / (τ - 1))
    (by rw [hs]; exact div_ne_zero (by norm_num) hm)
  rw [hs, show z / (τ - 1) / (-1 / (τ - 1)) = -z by field_simp,
    show u / (τ - 1) / (-1 / (τ - 1)) = -u by field_simp,
    show -τ / (τ - 1) / (-1 / (τ - 1)) = τ by field_simp, M21_odd] at h
  rw [eq_div_iff (div_ne_zero (by norm_num) hm)] at h
  rw [← h]; field_simp

end

end QOU.QCalculus.GaroufalidisWheelerFigureEight
