import MathlibExt.SurrealNumbers.Dyadic

/-!
# The exact birthday of a dyadic rational

* `birthday_dyadic_le`: if `|a| ≤ j·2ᵏ` then `a/2ᵏ` is born by day `j + k`.
* `birthday_odd_div_two_pow`: if `a` is odd and `j < a/2ᵏ⁺¹ < j + 1`, then `a/2ᵏ⁺¹` is born on day
  `j + k + 2` exactly.

* `birthday_nearest_dyadic_le`: a nearest dyadic of level `k` to a number `r` with `|r| ≤ j` is born
  by day `j + k`.

So the birthday of a dyadic `x` that is not an integer is `⌈|x|⌉` plus the exponent of its
denominator, and the birthdays of the nearest dyadics with denominator at most `n` are at most
`⌈|r|⌉ + log₂ n` for every real `r`, algebraic or transcendental.

-- Ref: [conway1976] Ch. 2, Theorem 12.
-/

set_option autoImplicit false

open Ordinal SetTheory

universe u

namespace MathlibExt.SurrealNumbers

private theorem dy_two_pow_pos (k : ℕ) : (0 : Surreal.{u}) < 2 ^ k := by positivity

private theorem dy_left_lt (k : ℕ) (a : ℤ) :
    (a : Surreal.{u}) / 2 ^ k < ((2 * a + 1 : ℤ) : Surreal.{u}) / 2 ^ (k + 1) := by
  have hp := dy_two_pow_pos.{u} k
  rw [div_lt_div_iff₀ hp (dy_two_pow_pos _), pow_succ]; push_cast; nlinarith

private theorem dy_lt_right (k : ℕ) (a : ℤ) :
    ((2 * a + 1 : ℤ) : Surreal.{u}) / 2 ^ (k + 1) < ((a + 1 : ℤ) : Surreal.{u}) / 2 ^ k := by
  have hp := dy_two_pow_pos.{u} k
  rw [div_lt_div_iff₀ (dy_two_pow_pos _) hp, pow_succ]; push_cast; nlinarith

private theorem dy_even (k : ℕ) (a : ℤ) :
    ((2 * a : ℤ) : Surreal.{u}) / 2 ^ (k + 1) = (a : Surreal.{u}) / 2 ^ k := by
  rw [pow_succ']; push_cast; exact mul_div_mul_left _ _ two_ne_zero

private theorem dy_isCut (k : ℕ) (a : ℤ) : IsCut (((2 * a + 1 : ℤ) : Surreal.{u}) / 2 ^ (k + 1))
    (fun _ : PUnit.{u + 1} => ((a : ℤ) : Surreal.{u}) / 2 ^ k)
    (fun _ : PUnit.{u + 1} => ((a + 1 : ℤ) : Surreal.{u}) / 2 ^ k) := by
  have := isCut_midpoint.{u} k a
  push_cast
  exact this

/-- If `|a| ≤ j·2ᵏ`, then `a/2ᵏ` is born by day `j + k`. -/
theorem birthday_dyadic_le (j k : ℕ) (a : ℤ) (h : |a| ≤ j * 2 ^ k) :
    birthday ((a : Surreal.{u}) / 2 ^ k) ≤ ((j + k : ℕ) : Ordinal.{u}) := by
  induction k generalizing a with
  | zero =>
    have hn : birthday (((a.natAbs : ℕ) : Surreal.{u})) ≤ ((j : ℕ) : Ordinal.{u}) := by
      rw [birthday_natCast]
      have : a.natAbs ≤ j := by
        rw [pow_zero, mul_one, Int.abs_eq_natAbs] at h; exact_mod_cast h
      exact_mod_cast this
    rw [pow_zero, _root_.div_one, add_zero]
    rcases Int.natAbs_eq a with ha | ha
    · have e : (a : Surreal.{u}) = ((a.natAbs : ℕ) : Surreal.{u}) := by
        conv_lhs => rw [ha]
        exact Int.cast_natCast _
      rw [e]; exact hn
    · have e : (a : Surreal.{u}) = -((a.natAbs : ℕ) : Surreal.{u}) := by
        conv_lhs => rw [ha]
        rw [Int.cast_neg, Int.cast_natCast]
      rw [e, birthday_neg]; exact hn
  | succ k ih =>
    obtain ⟨c, hc | hc⟩ := Int.even_or_odd' a
    · subst hc
      rw [dy_even]
      refine (ih c ?_).trans (by exact_mod_cast (by omega : j + k ≤ j + (k + 1)))
      rw [abs_mul, pow_succ] at h; simp only [Nat.abs_ofNat] at h; linarith
    · subst hc
      have h' := abs_le.mp h
      rw [pow_succ] at h'
      have e : (j : ℤ) * (2 ^ k * 2) = 2 * (j * 2 ^ k) := by ring
      rw [e] at h'
      have h1 : |c| ≤ j * 2 ^ k := abs_le.mpr ⟨by omega, by omega⟩
      have h2 : |c + 1| ≤ j * 2 ^ k := abs_le.mpr ⟨by omega, by omega⟩
      have hlt : ((j + k : ℕ) : Ordinal.{u}) < ((j + (k + 1) : ℕ) : Ordinal.{u}) := by
        exact_mod_cast (by omega : j + k < j + (k + 1))
      exact (dy_isCut.{u} k c).birthday_le_of_lt (fun _ => (ih c h1).trans_lt hlt)
        fun _ => (ih (c + 1) h2).trans_lt hlt

/-- **The exact birthday of a dyadic rational.** If `a` is odd and `j < a/2ᵏ⁺¹ < j + 1`, then
`a/2ᵏ⁺¹` is born on day `j + k + 2`. -/
theorem birthday_odd_div_two_pow (j k : ℕ) (c : ℤ) (h1 : (j : ℤ) * 2 ^ (k + 1) < 2 * c + 1)
    (h2 : 2 * c + 1 < (j + 1 : ℤ) * 2 ^ (k + 1)) :
    birthday (((2 * c + 1 : ℤ) : Surreal.{u}) / 2 ^ (k + 1)) = ((j + k + 2 : ℕ) : Ordinal.{u}) := by
  have habs : |2 * c + 1| ≤ ((j + 1 : ℕ) : ℤ) * 2 ^ (k + 1) := by
    have : (0 : ℤ) ≤ j * 2 ^ (k + 1) := by positivity
    rw [abs_of_nonneg (by linarith)]; push_cast; exact h2.le
  have hup := birthday_dyadic_le.{u} (j + 1) (k + 1) _ habs
  have eup : j + 1 + (k + 1) = j + k + 2 := by omega
  rw [eup] at hup
  refine hup.antisymm ?_
  have succ_le : ∀ {m : ℕ} {y z : Surreal.{u}}, birthday y = ((m : ℕ) : Ordinal.{u}) →
      birthday y < birthday z → ((m + 1 : ℕ) : Ordinal.{u}) ≤ birthday z := by
    intro m y z hy hlt
    rw [hy] at hlt
    push_cast
    exact Order.succ_le_of_lt hlt
  induction k generalizing c with
  | zero =>
    have hcj : c = j := by omega
    subst hcj
    have hl := dy_left_lt.{u} 0 (j : ℤ)
    have hr := dy_lt_right.{u} 0 (j : ℤ)
    simp only [pow_zero, _root_.div_one, Int.cast_natCast] at hl hr
    refine succ_le (y := (j : Surreal.{u}) + 1) (m := j + 1) ?_
      ((isCut_natCast_succ.{u} j).birthday_lt_of_ne (fun _ => hl) (fun i => i.elim) ?_)
    · have := birthday_natCast.{u} (j + 1); push_cast at this ⊢; exact this
    · intro h; rw [h] at hr; push_cast at hr; exact lt_irrefl _ hr
  | succ k ih =>
    have e1 : (j : ℤ) * 2 ^ (k + 1 + 1) = 2 * (j * 2 ^ (k + 1)) := by ring
    have e2 : (j + 1 : ℤ) * 2 ^ (k + 1 + 1) = 2 * ((j + 1) * 2 ^ (k + 1)) := by ring
    have e3 : (j : ℤ) * 2 ^ (k + 1) = 2 * (j * 2 ^ k) := by ring
    have e4 : (j + 1 : ℤ) * 2 ^ (k + 1) = 2 * ((j + 1) * 2 ^ k) := by ring
    rw [e1] at h1; rw [e2] at h2
    have hl := dy_left_lt.{u} (k + 1) c
    have hr := dy_lt_right.{u} (k + 1) c
    -- the odd neighbour one level up is older than `x`
    have key : ∀ d : ℤ, (j : ℤ) * 2 ^ (k + 1) < 2 * d + 1 → 2 * d + 1 < (j + 1 : ℤ) * 2 ^ (k + 1) →
        ((d : ℤ) : Surreal.{u}) / 2 ^ k < ((2 * c + 1 : ℤ) : Surreal.{u}) / 2 ^ (k + 1 + 1) →
        ((2 * c + 1 : ℤ) : Surreal.{u}) / 2 ^ (k + 1 + 1) < ((d + 1 : ℤ) : Surreal.{u}) / 2 ^ k →
        ((2 * c + 1 : ℤ) : Surreal.{u}) / 2 ^ (k + 1 + 1)
          ≠ ((2 * d + 1 : ℤ) : Surreal.{u}) / 2 ^ (k + 1) →
        ((j + (k + 1) + 2 : ℕ) : Ordinal.{u})
          ≤ birthday (((2 * c + 1 : ℤ) : Surreal.{u}) / 2 ^ (k + 1 + 1)) := by
      intro d hd1 hd2 hdl hdr hne
      have habs' : |2 * d + 1| ≤ ((j + 1 : ℕ) : ℤ) * 2 ^ (k + 1) := by
        have : (0 : ℤ) ≤ j * 2 ^ (k + 1) := by positivity
        rw [abs_of_nonneg (by linarith)]; push_cast; exact hd2.le
      have hup' := birthday_dyadic_le.{u} (j + 1) (k + 1) _ habs'
      rw [show j + 1 + (k + 1) = j + k + 2 by omega] at hup'
      have hd := hup'.antisymm (ih d hd1 hd2 habs' hup' (by omega))
      have := succ_le hd ((dy_isCut.{u} k d).birthday_lt_of_ne (fun _ => hdl) (fun _ => hdr) hne)
      rwa [show j + k + 2 + 1 = j + (k + 1) + 2 by omega] at this
    obtain ⟨d, hd | hd⟩ := Int.even_or_odd' c
    · -- `c = 2d`: the odd neighbour is `c + 1`
      subst hd
      refine key d (by omega) (by omega) ?_ ?_ hr.ne
      · rw [← dy_even]; exact hl
      · exact hr.trans (dy_lt_right.{u} k d)
    · subst hd
      refine key d (by omega) (by omega) ((dy_left_lt.{u} k d).trans hl) ?_ hl.ne'
      · rw [← dy_even k (d + 1), show 2 * (d + 1) = 2 * d + 1 + 1 by ring]; exact hr

/-- **The birthdays of the nearest dyadics grow at one rate for every number.** Let `r` lie in an
ordered ring with `|r| ≤ j`, and let `a/2ᵏ` be a nearest dyadic of level `k` (`2|r·2ᵏ − a| ≤ 1`).
Then `a/2ᵏ` is born by day `j + k`. Nothing about `r` enters but its size. -/
theorem birthday_nearest_dyadic_le {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {r : K} {j k : ℕ} {a : ℤ} (hj : |r| ≤ j) (ha : 2 * |r * 2 ^ k - a| ≤ 1) :
    birthday ((a : Surreal.{u}) / 2 ^ k) ≤ ((j + k : ℕ) : Ordinal.{u}) := by
  refine birthday_dyadic_le j k a ?_
  have hp : (0 : K) < 2 ^ k := by positivity
  have h1 : |r * 2 ^ k| ≤ j * 2 ^ k := by
    rw [abs_mul, abs_of_pos hp]; exact mul_le_mul_of_nonneg_right hj hp.le
  have h2 : |(a : K)| ≤ |r * 2 ^ k| + |r * 2 ^ k - a| := by
    have := abs_sub_abs_le_abs_sub (a : K) (r * 2 ^ k)
    rw [abs_sub_comm] at this; linarith
  have h3 : ((2 * |a| : ℤ) : K) ≤ ((2 * (j * 2 ^ k) + 1 : ℤ) : K) := by
    push_cast; linarith
  have h4 : 2 * |a| ≤ 2 * (j * 2 ^ k) + 1 := by exact_mod_cast h3
  omega

end MathlibExt.SurrealNumbers
