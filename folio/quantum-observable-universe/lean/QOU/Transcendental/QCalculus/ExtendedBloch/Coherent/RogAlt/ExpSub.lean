import QOU.Transcendental.QCalculus.ExtendedBloch.Coherent.RogQuad
import QOU.Transcendental.QCalculus.ExtendedBloch.Coherent.RogInv
import QOU.Transcendental.QCalculus.ExtendedBloch.Coherent.RogReflect

/-!
# The order of the four labels, generic case: `exp_sub`

Archimedean step: T3 IsLogPair.exp_sub
-/

set_option autoImplicit false

namespace ExtendedBloch

open Complex

variable {A : Type*}

/-- `0` if `c i j` is a logarithm of `p i j`, else `1`. -/
noncomputable def logSign (p c : A → A → ℂ) (i j : A) : ℤ :=
  if exp (c i j) = p i j then 0 else 1

/-- **The Rogers dilogarithm of four labels, corrected for the signs of the logarithms.** -/
noncomputable def rogAlt (p c : A → A → ℂ) (i j k l : A) : CModPiSq :=
  rogQuad p c i j k l + cls ((logSign p c i k + logSign p c j l : ℤ) * Real.pi ^ 2 / 2)

theorem IsLogPair.exp_sub {p c : A → A → ℂ} {i j : A} (h : IsLogPair p c i j) : exp (c i j - logSign p c i j * (Real.pi * I)) = p i j := by
  unfold logSign
  split_ifs with e
  · simpa using e
  · have h1 : (exp (c i j) - p i j) * (exp (c i j) + p i j) = 0 := by
      have := h.2
      rw [two_mul, Complex.exp_add] at this
      linear_combination this
    have h2 := (mul_eq_zero.1 h1).resolve_left (sub_ne_zero.2 e)
    rw [Int.cast_one, one_mul, Complex.exp_sub, exp_pi_mul_I, div_neg, div_one]
    linear_combination -h2

end ExtendedBloch
