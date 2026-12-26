import QOU.Core.HyperbolicVolume.GaussianHoroballs
import QOU.Core.HyperbolicVolume.HermAct
import Mathlib.Tactic.LinearCombination

/-!
# The null vector of a vector of `ℂ²`

A vector `v = (a, b)` of `ℂ²` gives the Hermitian matrix `v v*` of determinant zero, here
`(|a|², a b̄, |b|²)`. It is equivariant for `SL₂(ℂ)` (`nullVec_smul`), it does not see the sign of `v`,
and its pairing with a point of the upper half space is the size of `v` there (`two_mul_Bf_nullVec`).
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume

open Mat2 SLtwo Complex
open scoped ComplexConjugate

/-- The null vector `v v*`. -/
def nullVec (v : Vec ℂ) : ℝ × ℂ × ℝ := (normSq v.a, v.a * conj v.b, normSq v.b)

/-- **The null vector is equivariant.** -/
theorem nullVec_smul (g : SLtwo ℂ) (v : Vec ℂ) : nullVec (g • v) = hermAct (ent g) (nullVec v) := by
  refine Prod.ext ?_ (Prod.ext ?_ ?_)
  · rw [nullVec, smul_a, smul_b]
    simp only [hermAct, A00, nullVec, normSq_apply, mul_re, mul_im, add_re, add_im, conj_re, conj_im,
      ofReal_re, ofReal_im]
    ring
  · rw [nullVec, smul_a, smul_b]
    simp only [hermAct, A01, nullVec, map_add, map_mul, conj_conj, normSq_eq_conj_mul_self]
    ring
  · rw [nullVec, smul_a, smul_b]
    simp only [hermAct, A11, nullVec, normSq_apply, mul_re, mul_im, add_re, add_im, conj_re, conj_im,
      ofReal_re, ofReal_im]
    ring

/-- Vectors with the same parabolic matrix have the same null vector. -/
theorem nullVec_eq {v w : Vec ℂ} (h : par v = par w) : nullVec v = nullVec w := by
  have e1 := congrArg (fun g => e01 (ent g)) h
  have e2 := congrArg (fun g => e10 (ent g)) h
  have e3 := congrArg (fun g => e11 (ent g)) h
  simp only [par, ent_mkSL, e01_ofE, e10_ofE, e11_ofE, neg_inj, add_right_inj] at e1 e2 e3
  have h1 : w = v ∨ w = ⟨-v.a, -v.b⟩ := by
    rcases sq_eq_sq_iff_eq_or_eq_neg.1 (show w.a ^ 2 = v.a ^ 2 by linear_combination -e1) with ha | ha <;>
      rcases sq_eq_sq_iff_eq_or_eq_neg.1 (show w.b ^ 2 = v.b ^ 2 by linear_combination -e2) with hb | hb
    · exact Or.inl (Vec.ext ha hb)
    · have : v.a * v.b = 0 := by
        rw [ha, hb] at e3; linear_combination e3 / 2
      rcases mul_eq_zero.1 this with h0 | h0
      · exact Or.inr (Vec.ext (by rw [ha, h0, neg_zero]) hb)
      · exact Or.inl (Vec.ext ha (by rw [hb, h0, neg_zero]))
    · have : v.a * v.b = 0 := by
        rw [ha, hb] at e3; linear_combination e3 / 2
      rcases mul_eq_zero.1 this with h0 | h0
      · exact Or.inl (Vec.ext (by rw [ha, h0, neg_zero]) hb)
      · exact Or.inr (Vec.ext ha (by rw [hb, h0, neg_zero]))
    · exact Or.inr (Vec.ext ha hb)
  rcases h1 with rfl | rfl
  · rfl
  · simp [nullVec]

/-- **The pairing of a null vector with a point** of the upper half space is the size there. -/
theorem two_mul_Bf_nullVec (v : Vec ℂ) (z : ℂ) (t : ℝ) :
    2 * Bf (nullVec v) (normSq z + t ^ 2, z, 1) = sizeAt v.a v.b z t := by
  simp only [Bf, nullVec, sizeAt, normSq_apply, mul_re, mul_im, sub_re, sub_im, conj_re, conj_im]
  ring

end QOU.HyperbolicVolume
