import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination

/-!
# The Yukawa sandwich: graded covariance, the coupling functional, and two no-gos (bean `qou-zefj`)

Draft (not wired). Setting as in `YukawaCovariantVertexWords.lean`: `S` a commutative ring, `A` an
`S`-algebra, `q * qi = 1`, `h = q - qi`, `sᵢ * sᵢ = 1 + h • sᵢ`. Line projectors of one crossing
`Π_L(s) = s + qi`, `Π_R(s) = q - s`. No braid relation is used anywhere below, no measured value.

Human statements.
* `sandwich_charge`: for every `X`, `Y = Π_L(s₀) X Π_R(s₀)` satisfies `s₀ Y = q Y` and
  `Y s₀ = -qi Y`. The sandwich carries a fixed charge under the old crossing; this is the graded
  form of covariance, derived from the quadratic relation alone.
* `odd_part_cleared`: if `E_L + E_R = c • 1` and `G = E_L - E_R`, then
  `c² X - G X G = 2 (E_L X E_R + E_R X E_L)`: the two sandwiches are exactly the grading-odd part.
* `sandwich_coupling`: for `X = c₀ + c₁ s₀ + c₂ s₁ + c₃ s₀s₁ + c₄ s₁s₀ + c₅ s₀s₁s₀`,
  `Π_L X Π_R = (c₂ + q c₃ - qi c₄ - c₅) • W`, `W = Π_L s₁ Π_R`. So the L→R sandwich of every element
  of `H₃` is a scalar multiple of the one word `W`; the scalar is the coupling functional.
* `pow_lin`, `sandwich_pow`, `coef_closed`: `sⁿ = aₙ + bₙ s`, `Π_L s₁ⁿ Π_R = bₙ W`,
  `(q + qi) bₙ = qⁿ - (-qi)ⁿ`.
* `det_bilinear_three`: a 3×3 array `M i j = uᵢᵀ B vⱼ` with `uᵢ, vⱼ` in a rank-2 module has
  determinant `0`. With `ℓ` the coupling functional and generation words in `span{1, s₁}` (every
  `s₁^{2k}`), `Y i j = ℓ(xᵢ H yⱼ)` is such an array for ANY Higgs word `H`: one family is massless.
-/

namespace QOU.StandardModel.YukawaSandwichCoupling

variable {S A : Type*} [CommRing S] [Ring A] [Algebra S A]

/-- Left eigen-relation: `s Π_L = q Π_L`. -/
theorem s_mul_piL (q qi : S) (s : A) (hq : qi * q = 1) (hs : s * s = 1 + (q - qi) • s) :
    s * (s + qi • (1 : A)) = q • (s + qi • (1 : A)) := by
  rw [mul_add, hs, mul_smul_comm, mul_one, smul_add, smul_smul, mul_comm q qi, hq, one_smul,
    sub_smul]
  abel

/-- Right eigen-relation: `Π_R s = -qi Π_R`. -/
theorem piR_mul_s (q qi : S) (s : A) (hq : qi * q = 1) (hs : s * s = 1 + (q - qi) • s) :
    (q • (1 : A) - s) * s = -(qi • (q • (1 : A) - s)) := by
  rw [sub_mul, hs, smul_mul_assoc, one_mul, smul_sub, smul_smul, hq, one_smul, sub_smul]
  abel

/-- `Π_L Π_R = 0`. -/
theorem piL_mul_piR (q qi : S) (s : A) (hq : qi * q = 1) (hs : s * s = 1 + (q - qi) • s) :
    (s + qi • (1 : A)) * (q • (1 : A) - s) = 0 := by
  have e : (s + qi • (1 : A)) * (q • (1 : A) - s)
      = q • s - s * s + (q * qi) • (1 : A) - qi • s := by
    simp only [add_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_add,
      smul_smul]
    abel
  rw [e, hs, mul_comm q qi, hq, sub_smul, one_smul]
  abel

/-- Graded covariance of the Yukawa sandwich (any middle element `X`). -/
theorem sandwich_charge (q qi : S) (s₀ X : A) (hq : qi * q = 1)
    (h₀ : s₀ * s₀ = 1 + (q - qi) • s₀) :
    s₀ * ((s₀ + qi • (1 : A)) * X * (q • (1 : A) - s₀))
        = q • ((s₀ + qi • (1 : A)) * X * (q • (1 : A) - s₀)) ∧
      ((s₀ + qi • (1 : A)) * X * (q • (1 : A) - s₀)) * s₀
        = -(qi • ((s₀ + qi • (1 : A)) * X * (q • (1 : A) - s₀))) := by
  constructor
  · rw [← mul_assoc, ← mul_assoc, s_mul_piL q qi s₀ hq h₀, smul_mul_assoc, smul_mul_assoc]
  · rw [mul_assoc, piR_mul_s q qi s₀ hq h₀, mul_neg, mul_smul_comm]

/-- The two sandwiches are the grading-odd part (cleared of denominators). -/
theorem odd_part_cleared (c : S) (EL ER X : A) (hsum : EL + ER = c • (1 : A)) :
    (c * c) • X - (EL - ER) * X * (EL - ER) = (2 : S) • (EL * X * ER + ER * X * EL) := by
  have hc : (c * c) • X = (EL + ER) * X * (EL + ER) := by
    rw [hsum, smul_mul_assoc, one_mul, mul_smul_comm, mul_one, smul_smul]
  rw [hc, two_smul]
  noncomm_ring

/-- The coupling functional: every element of the span of the six reduced words sandwiches to a
scalar multiple of `W = Π_L s₁ Π_R`. -/
theorem sandwich_coupling (q qi : S) (s₀ s₁ : A) (hq : qi * q = 1)
    (h₀ : s₀ * s₀ = 1 + (q - qi) • s₀) (c₀ c₁ c₂ c₃ c₄ c₅ : S) :
    (s₀ + qi • (1 : A)) *
        (c₀ • (1 : A) + c₁ • s₀ + c₂ • s₁ + c₃ • (s₀ * s₁) + c₄ • (s₁ * s₀) + c₅ • (s₀ * s₁ * s₀))
        * (q • (1 : A) - s₀)
      = (c₂ + q * c₃ - qi * c₄ - c₅) • ((s₀ + qi • (1 : A)) * s₁ * (q • (1 : A) - s₀)) := by
  set L := s₀ + qi • (1 : A) with hL
  set R := q • (1 : A) - s₀ with hR
  have hLR : L * R = 0 := piL_mul_piR q qi s₀ hq h₀
  have hsL : s₀ * L = q • L := s_mul_piL q qi s₀ hq h₀
  have hRs : R * s₀ = -(qi • R) := piR_mul_s q qi s₀ hq h₀
  -- `L s₀ = s₀ L` since `L` is a polynomial in `s₀`
  have hLs : L * s₀ = q • L := by
    rw [← hsL, hL]; noncomm_ring
  have t0 : L * (1 : A) * R = 0 := by rw [mul_one, hLR]
  have t1 : L * s₀ * R = 0 := by rw [hLs, smul_mul_assoc, hLR, smul_zero]
  have t3 : L * (s₀ * s₁) * R = q • (L * s₁ * R) := by
    rw [← mul_assoc, hLs, smul_mul_assoc, smul_mul_assoc]
  have t4 : L * (s₁ * s₀) * R = -(qi • (L * s₁ * R)) := by
    rw [show L * (s₁ * s₀) * R = L * s₁ * (s₀ * R) by noncomm_ring]
    have : s₀ * R = R * s₀ := by rw [hR]; noncomm_ring
    rw [this, hRs, mul_neg, mul_smul_comm]
  have t5 : L * (s₀ * s₁ * s₀) * R = -(L * s₁ * R) := by
    rw [show L * (s₀ * s₁ * s₀) * R = L * (s₀ * s₁) * (s₀ * R) by noncomm_ring]
    have : s₀ * R = R * s₀ := by rw [hR]; noncomm_ring
    rw [this, ← mul_assoc, mul_assoc _ R s₀, hRs, mul_neg, mul_smul_comm, t3, smul_smul, hq,
      one_smul]
  simp only [mul_add, add_mul, mul_smul_comm, smul_mul_assoc]
  rw [t0, t1, t3, t4, t5]
  module

/-- Coefficients of `sⁿ = aₙ + bₙ s`: `(a₀, b₀) = (1, 0)`, `(aₙ₊₁, bₙ₊₁) = (bₙ, aₙ + h bₙ)`. -/
def coef (h : S) : ℕ → S × S
  | 0 => (1, 0)
  | n + 1 => ((coef h n).2, (coef h n).1 + h * (coef h n).2)

theorem pow_lin (h : S) (s : A) (hs : s * s = 1 + h • s) (n : ℕ) :
    s ^ n = (coef h n).1 • (1 : A) + (coef h n).2 • s := by
  induction n with
  | zero => simp [coef]
  | succ n ih =>
    rw [pow_succ, ih]
    simp only [coef, add_mul, smul_mul_assoc, one_mul, hs, smul_add, smul_smul, add_smul]
    module

/-- `Π_L s₁ⁿ Π_R = bₙ W`. -/
theorem sandwich_pow (q qi : S) (s₀ s₁ : A) (hq : qi * q = 1)
    (h₀ : s₀ * s₀ = 1 + (q - qi) • s₀) (h₁ : s₁ * s₁ = 1 + (q - qi) • s₁) (n : ℕ) :
    (s₀ + qi • (1 : A)) * s₁ ^ n * (q • (1 : A) - s₀)
      = (coef (q - qi) n).2 • ((s₀ + qi • (1 : A)) * s₁ * (q • (1 : A) - s₀)) := by
  rw [pow_lin (q - qi) s₁ h₁ n, mul_add, add_mul, mul_smul_comm, smul_mul_assoc, mul_one,
    piL_mul_piR q qi s₀ hq h₀, smul_zero, zero_add, mul_smul_comm, smul_mul_assoc]

/-- Closed form `(q + qi) bₙ = qⁿ - (-qi)ⁿ` and `(q + qi) aₙ = qi qⁿ + q (-qi)ⁿ`. -/
theorem coef_closed (q qi : S) (hq : qi * q = 1) (n : ℕ) :
    (q + qi) * (coef (q - qi) n).2 = q ^ n - (-qi) ^ n ∧
      (q + qi) * (coef (q - qi) n).1 = qi * q ^ n + q * (-qi) ^ n := by
  induction n with
  | zero => constructor <;> simp [coef]; ring
  | succ n ih =>
    obtain ⟨ihb, iha⟩ := ih
    simp only [coef, pow_succ]
    constructor
    · linear_combination iha + (q - qi) * ihb
    · linear_combination ihb - (q ^ n - (-qi) ^ n) * hq

/-- A 3×3 array `M i j = uᵢᵀ B vⱼ` with 2-component `uᵢ, vⱼ` has determinant zero. -/
theorem det_bilinear_three (B₁₁ B₁₂ B₂₁ B₂₂ : S) (u v : Fin 3 → S × S) :
    let M : Fin 3 → Fin 3 → S := fun i j =>
      (u i).1 * (B₁₁ * (v j).1 + B₁₂ * (v j).2) + (u i).2 * (B₂₁ * (v j).1 + B₂₂ * (v j).2)
    M 0 0 * (M 1 1 * M 2 2 - M 1 2 * M 2 1) - M 0 1 * (M 1 0 * M 2 2 - M 1 2 * M 2 0)
      + M 0 2 * (M 1 0 * M 2 1 - M 1 1 * M 2 0) = 0 := by
  intro M
  simp only [M]
  ring

/-- Generation words in `span{1, s₁}` enter bilinearly: if the four sandwiches
`Π_L eₖ H eₗ Π_R` (`e₁ = 1`, `e₂ = s₁`) are `Bₖₗ • W`, then for `x = u₁ + u₂ s₁`, `y = v₁ + v₂ s₁`,
`Π_L x H y Π_R = (uᵀ B v) • W`. With `det_bilinear_three`, the 3×3 Yukawa array is singular. -/
theorem sandwich_bilinear (L R H W : A) (s₁ : A) (B₁₁ B₁₂ B₂₁ B₂₂ u₁ u₂ v₁ v₂ : S)
    (h11 : L * H * R = B₁₁ • W) (h12 : L * (H * s₁) * R = B₁₂ • W)
    (h21 : L * (s₁ * H) * R = B₂₁ • W) (h22 : L * (s₁ * H * s₁) * R = B₂₂ • W) :
    L * ((u₁ • (1 : A) + u₂ • s₁) * H * (v₁ • (1 : A) + v₂ • s₁)) * R
      = (u₁ * (B₁₁ * v₁ + B₁₂ * v₂) + u₂ * (B₂₁ * v₁ + B₂₂ * v₂)) • W := by
  have e : L * ((u₁ • (1 : A) + u₂ • s₁) * H * (v₁ • (1 : A) + v₂ • s₁)) * R
      = (u₁ * v₁) • (L * H * R) + (u₁ * v₂) • (L * (H * s₁) * R)
        + (u₂ * v₁) • (L * (s₁ * H) * R) + (u₂ * v₂) • (L * (s₁ * H * s₁) * R) := by
    simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one,
      mul_assoc]
    module
  rw [e, h11, h12, h21, h22]
  module

end QOU.StandardModel.YukawaSandwichCoupling
