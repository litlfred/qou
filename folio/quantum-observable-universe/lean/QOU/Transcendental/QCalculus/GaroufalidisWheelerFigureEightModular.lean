import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEight
import Mathlib.NumberTheory.ModularForms.JacobiTheta.TwoVariable
import Mathlib.LinearAlgebra.Matrix.FixedDetMatrices
/-!
# QCalculus.GaroufalidisWheelerFigureEightModular — the modular laws of Theorem 1.7

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.7, eqs. (31)–(33).

`GaroufalidisWheelerFigureEight` states Theorem 1.7 as two named hypotheses. This file proves
every clause about the monodromy matrix `M` and its average, so that what stays cited is

* for (a): the connection formula `V⁻¹ U = M` (`GWTheorem17a_iff_monodromy`);
* for (b): the modularity of the cocycle of `V` (`GWTheorem17b_iff_isModular_V`).

**Why the laws hold.** `θ(e(x); e(τ))` is Mathlib's two-variable theta (`th_eq_jacobiTheta₂`), so
its functional equation gives the behaviour under `τ ↦ −1/τ` (`th_S`): a factor `(−iτ)^{1/2}` and
the exponential of a quadratic form in `x`. In `M₂₁` (31), four thetas over six, the quadratic
forms cancel up to a constant and two square roots remain in the denominator, which is weight
`1`. The four factors `θ(±tλq^{±1/4})` are permuted. This gives the laws for `TST` and `STS`
(`M21_TST`, `M21_STS`), and their composite says that `M₂₁` is odd in `(z, u)` (`M21_neg`).

The three laws make the sum over the cosets of `⟨T², STS, TST⟩` in (33) invariant under `T` and
`S`, hence under `SL(2, ℤ)` (`avM21_modular`). So `Ω_{Av(U)} = Ω_V` on the whole modular group
(`cocycle_AvU_eq_V`), using only that `V` is invertible at the point.

Nothing here assumes `M21Den ≠ 0`: with the convention `x/0 = 0` the laws hold at every point of
the upper half-plane.
-/

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight
open MathlibExt.QPochhammerTheta QOU.QCalculus.GaroufalidisWheelerSlash Matrix Complex
noncomputable section

/-- `θ` in additive coordinates: `th x τ = θ(e(x); e(τ))`. -/
def th (x τ : ℂ) : ℂ := MathlibExt.QPochhammerTheta.jacobiTheta (e x) (e τ)

/-- `θ(e(x); e(τ))` is Mathlib's two-variable theta at `x + τ/2 + 1/2`. -/
theorem th_eq_jacobiTheta₂ (x τ : ℂ) : th x τ = jacobiTheta₂ (x + τ / 2 + 1 / 2) τ := by
  unfold th MathlibExt.QPochhammerTheta.jacobiTheta jacobiTheta₂
  refine tsum_congr fun k => ?_
  have htri : (tri k : ℂ) * 2 = k * (k + 1) := by
    have := two_mul_tri k
    have h2 : ((2 * tri k : ℤ) : ℂ) = ((k * (k + 1) : ℤ) : ℂ) := by rw [this]
    push_cast at h2; linear_combination h2
  have hneg : (-1 : ℂ) = Complex.exp (Real.pi * I) := Complex.exp_pi_mul_I.symm
  unfold jacobiThetaTerm jacobiTheta₂_term e
  rw [hneg, ← Complex.exp_int_mul, ← Complex.exp_int_mul, ← Complex.exp_int_mul,
    ← Complex.exp_add, ← Complex.exp_add]
  congr 1
  linear_combination (Real.pi * I * τ) * htri

theorem th_add_one_right (x τ : ℂ) : th x (τ + 1) = th x τ := by
  unfold th; rw [show e (τ + 1) = e τ by exact_mod_cast e_add_int τ 1]

theorem th_add_one_left (x τ : ℂ) : th (x + 1) τ = th x τ := by
  unfold th; rw [show e (x + 1) = e x by exact_mod_cast e_add_int x 1]

/-- The `S`-transformation of `θ`, from Mathlib's functional equation. -/
theorem th_S (x : ℂ) {j : ℂ} (hj : j ≠ 0) :
    th (x / j) (-1 / j) =
      (-I * j) ^ (1 / 2 : ℂ) * e ((x + (j - 1) / 2) ^ 2 / (2 * j)) * th x j := by
  have hs : (-I * j) ^ (1 / 2 : ℂ) ≠ 0 := by simp [Complex.cpow_eq_zero_iff, hj]
  have h := jacobiTheta₂_functional_equation (x + (j - 1) / 2) j
  have h1 : th x j = jacobiTheta₂ (x + (j - 1) / 2) j := by
    rw [th_eq_jacobiTheta₂, ← jacobiTheta₂_add_left (x + (j - 1) / 2)]
    congr 1; ring
  have h2 : th (x / j) (-1 / j) = jacobiTheta₂ ((x + (j - 1) / 2) / j) (-1 / j) := by
    rw [th_eq_jacobiTheta₂]; congr 1; field_simp; ring
  have h3 : e ((x + (j - 1) / 2) ^ 2 / (2 * j)) *
      cexp (-Real.pi * I * (x + (j - 1) / 2) ^ 2 / j) = 1 := by
    unfold e; rw [← Complex.exp_add, ← Complex.exp_zero]; congr 1; field_simp; ring
  rw [h1, h, h2]
  generalize jacobiTheta₂ ((x + (j - 1) / 2) / j) (-1 / j) = J
  generalize e ((x + (j - 1) / 2) ^ 2 / (2 * j)) = E at h3 ⊢
  generalize cexp (-Real.pi * I * (x + (j - 1) / 2) ^ 2 / j) = F at h3 ⊢
  calc J = (E * F) * J := by rw [h3, one_mul]
    _ = _ := by field_simp

theorem cpow_half_sq (w : ℂ) : (w ^ (1 / 2 : ℂ)) ^ 2 = w := by
  rw [← Complex.cpow_nat_mul]; norm_num

/-- `θ(e(y − τ)) = −e(y) θ(e(y))`. -/
theorem th_sub (y : ℂ) {τ : ℂ} (hτ : 0 < τ.im) : th (y - τ) τ = -e y * th y τ := by
  have h0 : ∀ x, e x ≠ 0 := fun x => Complex.exp_ne_zero _
  have hq : ‖e τ‖ < 1 := by
    unfold e; rw [Complex.norm_exp, Real.exp_lt_one_iff]
    have : (2 * Real.pi * I * τ).re = -(2 * Real.pi * τ.im) := by simp
    rw [this]; have := Real.pi_pos; nlinarith [mul_pos this hτ]
  unfold th
  rw [← jacobiTheta_div_q (h0 y) (h0 τ) hq]; congr 1
  rw [eq_inv_mul_iff_mul_eq₀ (h0 τ), ← e_add]; congr 1; ring

theorem neg_e (x : ℂ) : -e x = e (x + 1 / 2) := by rw [e_add, e_half, mul_neg_one]

theorem M21_eq_th (z u τ : ℂ) : M21 z u τ =
    (th (z + τ) τ * th (z + u) τ * th (z + u - τ / 2) τ * th (z + 2 * u - τ / 2) τ) /
    (th (z + u + τ / 4) τ * th (z + u + τ / 4 + 1 / 2) τ * th (z + u - τ / 4) τ *
      th (z + u - τ / 4 + 1 / 2) τ * th (u - τ) τ * th (u - 3 * τ / 2) τ) := by
  unfold M21 M21Num M21Den th
  simp only [neg_e, sq, ← e_add]
  congr! 4 <;> ring_nf

theorem e_neg_quarter : e (-(1 / 4)) = -I := by
  unfold e
  rw [show 2 * (Real.pi : ℂ) * I * -(1 / 4) = -(Real.pi / 2 * I) by ring, Complex.exp_neg,
    Complex.exp_pi_div_two_mul_I, Complex.inv_I]

theorem e_neg (x : ℂ) : e (-x) = (e x)⁻¹ := by
  refine eq_inv_of_mul_eq_one_left ?_
  rw [← e_add, neg_add_cancel]; simp [e]

/-- Bookkeeping for a quotient of four thetas by six, each scaled by `s` and an exponential. -/
theorem theta_ratio {s j a₁ a₂ a₃ a₄ b₁ b₂ b₃ b₄ b₅ b₆ : ℂ} {x₁ x₂ x₃ x₄ y₁ y₂ y₃ y₄ y₅ y₆ : ℂ}
    (hs : s ≠ 0) (hs2 : s ^ 2 = -I * j) (hj : j ≠ 0) (h₁ : b₁ ≠ 0) (h₂ : b₂ ≠ 0) (h₃ : b₃ ≠ 0)
    (h₄ : b₄ ≠ 0) (h₅ : b₅ ≠ 0) (h₆ : b₆ ≠ 0)
    (h : a₁ * a₂ * a₃ * a₄ = -I * (b₁ * b₂ * b₃ * b₄ * b₅ * b₆)) :
    (s * a₁ * x₁ * (s * a₂ * x₂) * (s * a₃ * x₃) * (s * a₄ * x₄)) /
      (s * b₁ * y₁ * (s * b₂ * y₂) * (s * b₃ * y₃) * (s * b₄ * y₄) * (s * b₅ * y₅) *
        (s * b₆ * y₆)) =
    x₁ * x₂ * x₃ * x₄ / (y₁ * y₄ * y₃ * y₂ * y₅ * y₆) / j := by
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

/-- **The `TST` clause of (32) for `M₂₁`**: weight `1` under `τ ↦ τ/(τ + 1)`. -/
theorem M21_TST (z u : ℂ) {τ : ℂ} (hj : τ + 1 ≠ 0) :
    M21 (z / (τ + 1)) (u / (τ + 1)) (τ / (τ + 1)) = M21 z u τ / (τ + 1) := by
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

/-- `(z/(τ−1), u/(τ−1), −τ/(τ−1))` for `M₂₁`: weight `1`, the `STS` clause of (32). -/
theorem M21_STS (z u : ℂ) {τ : ℂ} (hτ : 0 < τ.im) (hj : τ - 1 ≠ 0) :
    M21 (z / (τ - 1)) (u / (τ - 1)) (-τ / (τ - 1)) = M21 z u τ / (τ - 1) := by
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

theorem jfac_TST (τ : ℂ) : jfac (T * S * T) τ = τ + 1 := by
  simp [jfac, T, S, Matrix.mul_apply, Fin.sum_univ_two]

theorem actT_TST (τ : ℂ) : actT (T * S * T) τ = τ / (τ + 1) := by
  unfold actT; rw [jfac_TST]; simp [T, S, Matrix.mul_apply, Fin.sum_univ_two]

theorem jfac_STS (τ : ℂ) : jfac (S * T * S) τ = τ - 1 := by
  simp [jfac, T, S, Matrix.mul_apply, Fin.sum_univ_two]; ring

theorem actT_STS (τ : ℂ) : actT (S * T * S) τ = -τ / (τ - 1) := by
  unfold actT; rw [jfac_STS]; simp [T, S, Matrix.mul_apply, Fin.sum_univ_two]

/-- The monodromy law for `M` is weight `1` for `M₂₁`. -/
theorem monodromyLaw_of_M21 {γ : Matrix.SpecialLinearGroup (Fin 2) ℤ} {z u τ : ℂ}
    (hj : jfac γ τ ≠ 0)
    (h : M21 (z / jfac γ τ) (u / jfac γ τ) (actT γ τ) = M21 z u τ / jfac γ τ) :
    MonodromyLawAt kappa kappa (P := ℂ) Mmat γ z u τ := by
  unfold MonodromyLawAt Delta slash
  rw [show (jfac γ τ)⁻¹ • u = u / jfac γ τ by rw [smul_eq_mul]; ring]
  rw [← Matrix.mul_assoc]
  ext i k
  rw [mul_diagonal, diagonal_mul]
  fin_cases i <;> fin_cases k <;> simp [Mmat, kappa, h, hj, mul_div_cancel₀]

theorem add_real_ne_zero {τ : ℂ} (hτ : 0 < τ.im) (r : ℝ) : τ + r ≠ 0 := fun h => by
  have := congrArg Complex.im h; simp at this; exact hτ.ne' this

/-- **All three modular laws (32)** of Theorem 1.7(a), at every `(z, u, τ)` with `Im τ > 0`. -/
theorem monodromyLaw_generators {γ : Matrix.SpecialLinearGroup (Fin 2) ℤ}
    (hγ : γ ∈ ({T2, S * T * S, T * S * T} : Set (Matrix.SpecialLinearGroup (Fin 2) ℤ)))
    (z u : ℂ) {τ : ℂ} (hτ : 0 < τ.im) :
    MonodromyLawAt kappa kappa (P := ℂ) Mmat γ z u τ := by
  have hp : τ + 1 ≠ 0 := by simpa using add_real_ne_zero hτ 1
  have hm : τ - 1 ≠ 0 := by simpa [sub_eq_add_neg] using add_real_ne_zero hτ (-1)
  rcases hγ with rfl | rfl | rfl
  · exact monodromyLaw_T2 z u τ
  · refine monodromyLaw_of_M21 (by rwa [jfac_STS]) ?_
    rw [jfac_STS, actT_STS]; exact M21_STS z u hτ hm
  · refine monodromyLaw_of_M21 (by rwa [jfac_TST]) ?_
    rw [jfac_TST, actT_TST]; exact M21_TST z u hp

/-- Theorem 1.7(a) is equivalent to its monodromy formula (30)–(31): the modular laws hold. -/
theorem GWTheorem17a_iff_monodromy :
    GWTheorem17a ↔ ∀ z u τ, Valid z u τ → (V z u τ)⁻¹ * U z u τ = Mmat z u τ :=
  ⟨fun h => h.1, fun h => ⟨h, fun _ hγ z u _ hτ _ _ => monodromyLaw_generators hγ z u hτ⟩⟩

/-! ## The averaged monodromy and the full modular group -/

/-- `M₂₁(−z, −u, τ) = −M₂₁(z, u, τ)`: apply the `STS` law, then the `TST` law. -/
theorem M21_neg (z u : ℂ) {τ : ℂ} (hτ : 0 < τ.im) : M21 (-z) (-u) τ = -M21 z u τ := by
  have hm := add_real_ne_zero hτ (-1)
  push_cast at hm; rw [← sub_eq_add_neg] at hm
  have h1 := M21_STS z u hτ hm
  have hs : -τ / (τ - 1) + 1 = -1 / (τ - 1) := by field_simp; ring
  have h2 := M21_TST (z / (τ - 1)) (u / (τ - 1)) (τ := -τ / (τ - 1))
    (by rw [hs]; exact div_ne_zero (by norm_num) hm)
  rw [hs, h1, show z / (τ - 1) / (-1 / (τ - 1)) = -z by field_simp,
    show u / (τ - 1) / (-1 / (τ - 1)) = -u by field_simp,
    show -τ / (τ - 1) / (-1 / (τ - 1)) = τ by field_simp] at h2
  rw [h2]; field_simp

/-- The lower-left entry of `Av(M)` (33). -/
def avM21 (z u τ : ℂ) : ℂ :=
  1 / 3 * (M21 z u τ + M21 z u (τ + 1) + τ * M21 (z / τ) (u / τ) (-1 / τ))

theorem avM21_T (z u : ℂ) {τ : ℂ} (hτ : 0 < τ.im) : avM21 z u (τ + 1) = avM21 z u τ := by
  have h0 : τ ≠ 0 := by simpa using add_real_ne_zero hτ 0
  have h1 : τ + 1 ≠ 0 := by simpa using add_real_ne_zero hτ 1
  have him : 0 < (-1 / τ).im := by
    rw [show -1 / τ = -τ⁻¹ by ring]
    simpa [Complex.inv_im, neg_div] using div_pos hτ (Complex.normSq_pos.mpr h0)
  have hs : -1 / τ - 1 = -(τ + 1) / τ := by field_simp; ring
  have h := M21_STS (z / τ) (u / τ) him
    (by rw [hs]; exact div_ne_zero (neg_ne_zero.mpr h1) h0)
  rw [hs, show z / τ / (-(τ + 1) / τ) = -(z / (τ + 1)) by field_simp,
    show u / τ / (-(τ + 1) / τ) = -(u / (τ + 1)) by field_simp,
    show -(-1 / τ) / (-(τ + 1) / τ) = -1 / (τ + 1) by field_simp,
    M21_neg _ _ (by
      have h1' := Complex.normSq_pos.mpr h1
      rw [show -1 / (τ + 1) = -(τ + 1)⁻¹ by ring]
      simpa [Complex.inv_im, neg_div] using div_pos hτ h1')] at h
  have h' : (τ + 1) * M21 (z / (τ + 1)) (u / (τ + 1)) (-1 / (τ + 1)) =
      τ * M21 (z / τ) (u / τ) (-1 / τ) := by
    rw [← neg_neg (M21 (z / (τ + 1)) (u / (τ + 1)) (-1 / (τ + 1))), h]; field_simp
  unfold avM21
  rw [h', show τ + 1 + 1 = τ + 2 by ring, M21_add_two]; ring

theorem avM21_S (z u : ℂ) {τ : ℂ} (hτ : 0 < τ.im) :
    avM21 (z / τ) (u / τ) (-1 / τ) = avM21 z u τ / τ := by
  have h0 : τ ≠ 0 := by simpa using add_real_ne_zero hτ 0
  have h := M21_TST z u (τ := τ - 1) (by rwa [sub_add_cancel])
  rw [sub_add_cancel, ← M21_add_two z u (τ - 1), show τ - 1 + 2 = τ + 1 by ring] at h
  unfold avM21
  rw [show -1 / τ + 1 = (τ - 1) / τ by field_simp; ring, h,
    show z / τ / (-1 / τ) = -z by field_simp, show u / τ / (-1 / τ) = -u by field_simp,
    show -1 / (-1 / τ) = τ by field_simp, M21_neg z u hτ]
  field_simp; ring

theorem AvM_eq (z u : ℂ) {τ : ℂ} (h0 : τ ≠ 0) : AvM z u τ = !![-1, 0; avM21 z u τ, 1] := by
  have hT : jfac T τ = 1 := by simp [jfac, T]
  have hT' : actT T τ = τ + 1 := by simp [actT, jfac, T]
  have hS : jfac S τ = τ := by simp [jfac, S]
  have hS' : actT S τ = -1 / τ := by simp [actT, jfac, S]
  have hu : ∀ j : ℂ, j⁻¹ • u = u / j := fun j => by rw [smul_eq_mul]; ring
  unfold AvM Delta slash
  rw [hT, hT', hS, hS', hu, hu, div_one, div_one, ← Matrix.mul_assoc, ← Matrix.mul_assoc]
  ext i k
  simp only [Matrix.smul_apply, Matrix.add_apply, mul_diagonal, diagonal_mul, smul_eq_mul]
  fin_cases i <;> fin_cases k <;> simp [Mmat, kappa, avM21, h0] <;> ring

theorem jfac_mul (γ δ : Matrix.SpecialLinearGroup (Fin 2) ℤ) {τ : ℂ} (h : jfac δ τ ≠ 0) :
    jfac (γ * δ) τ = jfac γ (actT δ τ) * jfac δ τ := by
  unfold actT jfac at *
  simp only [Matrix.SpecialLinearGroup.coe_mul, Matrix.mul_apply, Fin.sum_univ_two]
  push_cast; field_simp; ring

theorem actT_mul (γ δ : Matrix.SpecialLinearGroup (Fin 2) ℤ) {τ : ℂ} (h : jfac δ τ ≠ 0)
    : actT (γ * δ) τ = actT γ (actT δ τ) := by
  have hnum : ((((γ * δ : Matrix.SpecialLinearGroup (Fin 2) ℤ) : Matrix (Fin 2) (Fin 2) ℤ) 0 0 : ℤ) : ℂ) * τ +
      (((γ * δ : Matrix.SpecialLinearGroup (Fin 2) ℤ) : Matrix (Fin 2) (Fin 2) ℤ) 0 1 : ℤ) =
      (((γ : Matrix (Fin 2) (Fin 2) ℤ) 0 0 : ℤ) * actT δ τ +
        ((γ : Matrix (Fin 2) (Fin 2) ℤ) 0 1 : ℤ)) * jfac δ τ := by
    rw [actT, add_mul, mul_assoc, div_mul_cancel₀ _ h]
    unfold jfac
    simp only [Matrix.SpecialLinearGroup.coe_mul, Matrix.mul_apply, Fin.sum_univ_two]
    push_cast; ring
  rw [actT, jfac_mul γ δ h, hnum, mul_div_mul_right _ _ h]; rfl

theorem det_cast (γ : Matrix.SpecialLinearGroup (Fin 2) ℤ) :
    ((γ 0 0 : ℤ) : ℝ) * (γ 1 1 : ℤ) - (γ 0 1 : ℤ) * (γ 1 0 : ℤ) = 1 := by
  have h := γ.det_coe
  rw [Matrix.det_fin_two] at h
  exact_mod_cast h

theorem jfac_ne_zero (γ : Matrix.SpecialLinearGroup (Fin 2) ℤ) {τ : ℂ} (hτ : 0 < τ.im) :
    jfac γ τ ≠ 0 := by
  intro h
  have him := congrArg Complex.im h
  have hre := congrArg Complex.re h
  simp [jfac] at him hre
  rcases him with hc | hc
  · have hdet := det_cast γ
    simp [hc] at hre hdet
    simp [hre] at hdet
  · exact hτ.ne' hc

theorem actT_im_pos (γ : Matrix.SpecialLinearGroup (Fin 2) ℤ) {τ : ℂ} (hτ : 0 < τ.im) :
    0 < (actT γ τ).im := by
  have hN := Complex.normSq_pos.mpr (jfac_ne_zero γ hτ)
  have hdet := det_cast γ
  have : (actT γ τ).im = τ.im / Complex.normSq (jfac γ τ) := by
    rw [actT, Complex.div_im, ← sub_div]
    congr 1
    simp [jfac]
    linear_combination τ.im * hdet
  rw [this]; exact div_pos hτ hN

/-- `Av(M)₂₁` has weight `1` for every `γ ∈ SL(2, ℤ)`. -/
theorem avM21_modular (γ : Matrix.SpecialLinearGroup (Fin 2) ℤ) :
    ∀ (z u : ℂ) {τ : ℂ}, 0 < τ.im →
      avM21 (z / jfac γ τ) (u / jfac γ τ) (actT γ τ) = avM21 z u τ / jfac γ τ := by
  have hmem : γ ∈ Subgroup.closure {ModularGroup.S, ModularGroup.T} := by
    rw [SpecialLinearGroup.SL2Z_generators]; trivial
  induction hmem using Subgroup.closure_induction with
  | mem γ h =>
    intro z u τ hτ
    rcases h with rfl | rfl
    · have h1 : jfac ModularGroup.S τ = τ := by simp [jfac, ModularGroup.S]
      have h2 : actT ModularGroup.S τ = -1 / τ := by simp [actT, jfac, ModularGroup.S]
      rw [h1, h2]; exact avM21_S z u hτ
    · have h1 : jfac ModularGroup.T τ = 1 := by simp [jfac, ModularGroup.T]
      have h2 : actT ModularGroup.T τ = τ + 1 := by simp [actT, jfac, ModularGroup.T]
      rw [h1, h2, div_one, div_one, div_one]; exact avM21_T z u hτ
  | one => intro z u τ _; simp [jfac, actT]
  | mul γ δ _ _ hγ hδ =>
    intro z u τ hτ
    have hd := jfac_ne_zero δ hτ
    have hg := jfac_ne_zero γ (actT_im_pos δ hτ)
    have h := hγ (z / jfac δ τ) (u / jfac δ τ) (actT_im_pos δ hτ)
    rw [hδ z u hτ, div_div, div_div, div_div] at h
    rw [jfac_mul γ δ hd, actT_mul γ δ hd, mul_comm (jfac γ (actT δ τ))]; exact h
  | inv γ _ hγ =>
    intro z u τ hτ
    have hd := jfac_ne_zero γ⁻¹ hτ
    have h1 := jfac_mul γ γ⁻¹ hd
    have h2 := actT_mul γ γ⁻¹ hd
    rw [mul_inv_cancel] at h1 h2
    have e1 : jfac (1 : Matrix.SpecialLinearGroup (Fin 2) ℤ) τ = 1 := by simp [jfac]
    have e2 : actT (1 : Matrix.SpecialLinearGroup (Fin 2) ℤ) τ = τ := by simp [actT, jfac]
    rw [e1] at h1; rw [e2] at h2
    have h := hγ (z / jfac γ⁻¹ τ) (u / jfac γ⁻¹ τ) (actT_im_pos γ⁻¹ hτ)
    rw [div_div, div_div, mul_comm, ← h1, div_one, div_one, ← h2] at h
    rw [h, div_div, ← h1, div_one]

/-- **The monodromy law for `Av(M)` on all of `SL(2, ℤ)`**, on the upper half-plane. -/
theorem monodromyLaw_AvM (γ : Matrix.SpecialLinearGroup (Fin 2) ℤ) (z u : ℂ) {τ : ℂ}
    (hτ : 0 < τ.im) : MonodromyLawAt kappa kappa (P := ℂ) AvM γ z u τ := by
  have hj := jfac_ne_zero γ hτ
  have h0 : actT γ τ ≠ 0 := fun h => (actT_im_pos γ hτ).ne' (by rw [h, Complex.zero_im])
  have h1 : τ ≠ 0 := by simpa using add_real_ne_zero hτ 0
  unfold MonodromyLawAt Delta slash
  rw [show (jfac γ τ)⁻¹ • u = u / jfac γ τ by rw [smul_eq_mul]; ring, AvM_eq _ _ h0,
    AvM_eq _ _ h1,
    avM21_modular γ z u hτ, ← Matrix.mul_assoc]
  ext i k
  rw [mul_diagonal, diagonal_mul]
  fin_cases i <;> fin_cases k <;> simp [kappa, hj, mul_div_cancel₀]

theorem det_AvM (z u : ℂ) {τ : ℂ} (h0 : τ ≠ 0) : (AvM z u τ).det = -1 := by
  rw [AvM_eq z u h0]; simp [Matrix.det_fin_two]

theorem AvU_eq (z u τ : ℂ) : AvU z u τ = V z u τ * AvM z u τ := rfl

/-- **First clause of Theorem 1.7(b)**: `Ω_{Av(U),γ} = Ω_{V,γ}` for every `γ ∈ SL(2, ℤ)`,
wherever `V` is invertible at the point. -/
theorem cocycle_AvU_eq_V (γ : Matrix.SpecialLinearGroup (Fin 2) ℤ) {z u τ : ℂ}
    (hτ : 0 < τ.im) (hV : IsUnit (V z u τ).det) :
    cocycle kappa (P := ℂ) AvU γ z u τ = cocycle kappa (P := ℂ) V γ z u τ := by
  have hM : IsUnit (AvM z u τ).det := by
    rw [det_AvM z u (by simpa using add_real_ne_zero hτ 0)]; exact isUnit_one.neg
  exact cocycle_eq_of_monodromy_modular kappa kappa AvU V AvM γ (jfac_ne_zero γ hτ)
    (AvU_eq z u τ) (AvU_eq (z / jfac γ τ) ((jfac γ τ)⁻¹ • u) (actT γ τ))
    (monodromyLaw_AvM γ z u hτ) hV hM

theorem cocycle_AvU_eq_V_of_valid {γ : Matrix.SpecialLinearGroup (Fin 2) ℤ} {z u τ : ℂ}
    (hv : CocycleValid γ z u τ) :
    cocycle kappa (P := ℂ) AvU γ z u τ = cocycle kappa (P := ℂ) V γ z u τ :=
  cocycle_AvU_eq_V γ hv.1.1 (by
    have h := hv.1.2.2.2
    rwa [show V z 0 τ = V z u τ by simp only [V]] at h)

/-- Theorem 1.7(b) is equivalent to one statement: the cocycle of `V` is modular. -/
theorem GWTheorem17b_iff_isModular_V :
    GWTheorem17b ↔ IsModular (cocycle kappa (P := ℂ) V) fun γ z u τ =>
      VValid z τ ∧ VValid (img γ z u τ).1 (img γ z u τ).2.2 := by
  refine ⟨fun h => h.2.2, fun h => ⟨?_, ?_, h⟩⟩
  · intro γ z u τ hv; exact cocycle_AvU_eq_V_of_valid hv
  · intro γ u
    obtain ⟨S, F, h1, h2⟩ := h γ u
    refine ⟨S, F, fun z τ hv hz => ?_, h2⟩
    rw [h1 z τ ⟨hv.1, hv.2.1⟩ hz]; exact (cocycle_AvU_eq_V_of_valid hv).symm

end
end QOU.QCalculus.GaroufalidisWheelerFigureEight
