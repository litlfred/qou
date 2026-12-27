import QOU.Transcendental.QCalculus.ExtendedBloch.Coherent.RogQuad
import QOU.Transcendental.QCalculus.ExtendedBloch.Coherent.RogInv
import QOU.Transcendental.QCalculus.ExtendedBloch.Coherent.RogReflect

/-!
# The order of the four labels, generic case

The Rogers dilogarithm of four labels, with a term `½ π²` for the signs of the logarithms, changes its sign when two neighbours change places, up to a
constant that does not depend on the signs. Here the cross ratio is not real.

Archimedean step: T3 rogAlt_swap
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

/-- **Two neighbours change places**, if the cross ratio is not real. -/
theorem rogAlt_swap {p c : A → A → ℂ} (hp : ∀ a b, p b a = -p a b) (hc : ∀ a b, c b a = c a b) {i j k l : A} (h01 : IsLogPair p c i j)
    (h02 : IsLogPair p c i k) (h03 : IsLogPair p c i l) (h12 : IsLogPair p c j k) (h13 : IsLogPair p c j l) (h23 : IsLogPair p c k l)
    (hP : Plucker p i j k l) (hz : (p i l * p j k / (p i k * p j l)).im ≠ 0) :
    rogAlt p c j i k l = -rogAlt p c i j k l ∧ rogAlt p c k j i l = -rogAlt p c i j k l + cls (Real.pi ^ 2 / 3) := by
  have n := fun (a b : A) (h : IsLogPair p c a b) => h.1
  have hz1 : 1 - p i l * p j k / (p i k * p j l) = p i j * p k l / (p i k * p j l) := by
    unfold Plucker at hP
    have := n _ _ h02
    have := n _ _ h13
    field_simp
    linear_combination -hP
  have hl : IsLift (quadLift p c i j k l) := by
    refine isLift_of_exp (fun h => hz (by rw [h, zero_im])) (fun h => hz (by rw [← sub_eq_zero.1 h, one_im])) ?_ ?_
    · rw [show 2 * (c i l + c j k - c i k - c j l) = (2 * c i l + 2 * c j k) - (2 * c i k + 2 * c j l) by ring, Complex.exp_sub, Complex.exp_add, Complex.exp_add,
        h03.2, h12.2, h02.2, h13.2]
      ring
    · rw [hz1, show 2 * -(-(c i j + c k l - c i k - c j l)) = (2 * c i j + 2 * c k l) - (2 * c i k + 2 * c j l) by ring, Complex.exp_sub, Complex.exp_add,
        Complex.exp_add, h01.2, h23.2, h02.2, h13.2]
      ring
  have hs : logSign p c k i = 1 - logSign p c i k := by
    have h1 := h02.exp_sub
    have h2 := h02.2
    have h0 := n _ _ h02
    unfold logSign at h1 ⊢
    rw [hp i k, hc i k]
    split_ifs with a b b
    · exact absurd (show p i k = 0 by linear_combination (a - b) / 2) h0
    · rfl
    · rfl
    · exfalso
      rw [if_neg b] at h1
      rw [Int.cast_one, one_mul, Complex.exp_sub, exp_pi_mul_I, div_neg, div_one] at h1
      exact a (by linear_combination -h1)
  constructor
  · have h1 := rog_inv hz hl (p := logSign p c i l + logSign p c j k - logSign p c i k - logSign p c j l) (by
      push_cast
      rw [show c i l + c j k - c i k - c j l - (logSign p c i l + logSign p c j k - logSign p c i k - logSign p c j l) * (Real.pi * I) =
        ((c i l - logSign p c i l * (Real.pi * I)) + (c j k - logSign p c j k * (Real.pi * I))) -
          ((c i k - logSign p c i k * (Real.pi * I)) + (c j l - logSign p c j l * (Real.pi * I))) by ring, Complex.exp_sub, Complex.exp_add, Complex.exp_add,
        h03.exp_sub, h12.exp_sub, h02.exp_sub, h13.exp_sub])
    have e : quadLift p c j i k l = ((p i l * p j k / (p i k * p j l))⁻¹, -(c i l + c j k - c i k - c j l),
        -(c i j + c k l - c i k - c j l) + (c i l + c j k - c i k - c j l)) := by
      unfold quadLift
      rw [inv_div, hc i j]
      refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp only <;> ring
    unfold rogAlt rogQuad
    rw [e, h1, neg_add, ← map_neg, add_assoc, ← map_add]
    refine congrArg _ (cls_eq (logSign p c i l + logSign p c j k) ?_)
    push_cast
    ring
  · have h1 := rog_reflect hz hl
    have e : quadLift p c k j i l = (1 - p i l * p j k / (p i k * p j l), - -(c i j + c k l - c i k - c j l), -(c i l + c j k - c i k - c j l)) := by
      unfold quadLift
      rw [hz1, hc i j, hc i k, hc j k, hp i j, hp i k]
      refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp only
      · rw [mul_neg, neg_mul, neg_div_neg_eq]
        ring
      · ring
      · ring
    unfold rogAlt rogQuad
    rw [e, h1, hs, neg_add, ← map_neg, add_assoc, ← map_add, add_assoc, ← map_add]
    refine congrArg _ (cls_eq (logSign p c j l) ?_)
    push_cast
    ring

end ExtendedBloch
