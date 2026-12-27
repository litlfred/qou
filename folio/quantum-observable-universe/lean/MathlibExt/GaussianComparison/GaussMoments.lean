/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import MathlibExt.GaussianComparison.QuadSum
import MathlibExt.GaussianComparison.Interpolation

/-!
# The moments of a quadratic Gauss sum

The moment of order `2 j` of the quadratic Gauss sum is divisible by `(ζ - 1) ^ (h - j)`, for
`p = 2 h + 1`, and its leading part is the moment of a formal Gaussian integral. Both facts come
from the generating function: the sum of `ζ ^ (c a² + n a)` over `a` is computed for every `n` by
completing the square, and the moments are found by interpolation in `n`.
-/

set_option autoImplicit false

namespace MathlibExt.GaussianComparison

open Finset Polynomial

variable {p : ℕ} [hp : Fact p.Prime]
variable {R : Type*} [CommRing R] [IsDomain R] [Algebra ℚ R]

/-- The multiples of `t ^ n` in the subring `V`. -/
def mult {E : Type*} [CommRing E] (V : Subring E) (t : E) (n : ℕ) : AddSubgroup E where
  carrier := {x | ∃ d ∈ V, x = t ^ n * d}
  add_mem' := by
    rintro _ _ ⟨d, hd, rfl⟩ ⟨d', hd', rfl⟩
    exact ⟨d + d', V.add_mem hd hd', by ring⟩
  zero_mem' := ⟨0, V.zero_mem, by simp⟩
  neg_mem' := by
    rintro _ ⟨d, hd, rfl⟩
    exact ⟨-d, V.neg_mem hd, by ring⟩

section Mult

variable {E : Type*} [CommRing E] {V : Subring E} {t : E}

theorem mult_mul {n : ℕ} {x y : E} (hx : x ∈ mult V t n) (hy : y ∈ V) : x * y ∈ mult V t n := by
  obtain ⟨d, hd, rfl⟩ := hx
  exact ⟨d * y, V.mul_mem hd hy, by ring⟩

theorem mult_mul_left {n : ℕ} {x y : E} (hx : x ∈ mult V t n) (hy : y ∈ V) :
    y * x ∈ mult V t n := mul_comm x y ▸ mult_mul hx hy

theorem mult_mul_mult {m n : ℕ} {x y : E} (hx : x ∈ mult V t m) (hy : y ∈ mult V t n) :
    x * y ∈ mult V t (m + n) := by
  obtain ⟨d, hd, rfl⟩ := hx
  obtain ⟨d', hd', rfl⟩ := hy
  exact ⟨d * d', V.mul_mem hd hd', by ring⟩

theorem mult_mono (ht : t ∈ V) {m n : ℕ} (h : m ≤ n) {x : E} (hx : x ∈ mult V t n) :
    x ∈ mult V t m := by
  obtain ⟨d, hd, rfl⟩ := hx
  exact ⟨t ^ (n - m) * d, V.mul_mem (V.pow_mem ht _) hd, by
    rw [← mul_assoc, ← pow_add, Nat.add_sub_cancel' h]⟩

end Mult

omit [IsDomain R] in
theorem ev_mem_mult {t : R} {n : ℕ} {f : (ratAt p)[X]} (h : X ^ n ∣ f) :
    ev p t f ∈ mult (disk p t) t n := by
  obtain ⟨g, rfl⟩ := h
  exact ⟨ev p t g, ev_mem_disk _ _, by rw [map_mul, map_pow, ev_X]⟩

variable {ζ : R} (hζ : IsPrimitiveRoot ζ p)

omit [IsDomain R] in
theorem chr_mem_disk (a : ZMod p) : chr hζ a ∈ disk p (ζ - 1) := by
  rw [← ZMod.natCast_zmod_val a, chr_natCast]
  exact Subring.pow_mem _ (root_mem_disk p ζ) _

omit [IsDomain R] in
/-- `exp (m log (1 + X))` at `ζ - 1` is `ζ ^ m` modulo `(ζ - 1) ^ p`. -/
theorem ev_pw_intCast (m : ℤ) :
    ev p (ζ - 1) (pw (m : ratAt p)) - chr hζ m ∈ mult (disk p (ζ - 1)) (ζ - 1) p := by
  have hnat : ∀ n : ℕ, ev p (ζ - 1) (pw (n : ratAt p)) - chr hζ n ∈
      mult (disk p (ζ - 1)) (ζ - 1) p := by
    intro n
    have := ev_mem_mult (t := ζ - 1) (pw_natCast (p := p) n)
    rw [map_sub, map_pow, map_add, map_one, ev_X, add_sub_cancel] at this
    rwa [chr_natCast]
  obtain ⟨n, rfl | rfl⟩ := m.eq_nat_or_neg
  · simpa using hnat n
  · have h1 := ev_mem_mult (t := ζ - 1) (pw_add (p := p) (n : ratAt p) (-(n : ratAt p)))
    rw [add_neg_cancel, pw_zero, map_sub, map_mul, map_one] at h1
    have h2 := chr_mul_neg hζ (n : ZMod p)
    push_cast
    have e : ev p (ζ - 1) (pw (-(n : ratAt p))) - chr hζ (-(n : ZMod p)) =
        (ev p (ζ - 1) (pw (n : ratAt p)) * ev p (ζ - 1) (pw (-(n : ratAt p))) - 1) *
            chr hζ (-(n : ZMod p)) -
          (ev p (ζ - 1) (pw (n : ratAt p)) - chr hζ n) *
            (ev p (ζ - 1) (pw (-(n : ratAt p))) * chr hζ (-(n : ZMod p))) := by
      linear_combination (-ev p (ζ - 1) (pw (-(n : ratAt p)))) * h2
    rw [e]
    exact AddSubgroup.sub_mem _ (mult_mul h1 (chr_mem_disk hζ _))
      (mult_mul (hnat n) (Subring.mul_mem _ (ev_mem_disk _ _) (chr_mem_disk hζ _)))

theorem quad_mem_mult (h : ℕ) (hh : p = 2 * h + 1) {c : ZMod p} (hc : c ≠ 0) :
    quad hζ c ∈ mult (disk p (ζ - 1)) (ζ - 1) h := by
  have h2 : p ≠ 2 := by omega
  obtain ⟨d, hd, e⟩ := prime_eq_pow_mul hζ
  refine pow_dvd_of_sq hζ (a := quad hζ c)
    (Subring.sum_mem _ fun a _ => chr_mem_disk hζ _) (by omega)
    (d := (quadraticChar (ZMod p) (-1) : R) * d)
    (Subring.mul_mem _ (intCast_mem _ _) hd) ?_
  rw [quad_sq hζ h2 hc, e, show p - 1 = 2 * h by omega]; ring

/-- The comparison of coefficients that computes the moments. -/
theorem coeff_moment (h : ℕ) (hh : p = 2 * h + 1) {c r : ZMod p} (hc : c ≠ 0)
    (hcr : 4 * c * r = -1) {l : ℕ} (hl : l < p) :
    algebraMap ℚ R (invF p l) * ev p (ζ - 1) (lg p) ^ l * mom hζ c l -
      (if Even l then quad hζ c * (algebraMap ℚ R (invF p (l / 2)) * (r.val : R) ^ (l / 2) *
        ev p (ζ - 1) (lg p) ^ (l / 2)) else 0) ∈ mult (disk p (ζ - 1)) (ζ - 1) p := by
  set D := disk p (ζ - 1)
  set π := ζ - 1 with hπ
  set L := ev p π (lg p) with hL
  have hLm : ∀ i, L ^ i ∈ mult D π i := fun i => by
    rw [hL, ← map_pow]; exact ev_mem_mult (pow_dvd_pow_of_dvd X_dvd_lg i)
  refine coeff_mem_of_values (p := p) (mult D π p)
    (fun s hs x hx => mult_mul_left hx (algebraMap_mem_disk _ hs))
    (a := fun l => algebraMap ℚ R (invF p l) * L ^ l * mom hζ c l -
      (if Even l then quad hζ c * (algebraMap ℚ R (invF p (l / 2)) * (r.val : R) ^ (l / 2) *
        L ^ (l / 2)) else 0)) ?_ hl
  intro n _
  have hpw : ∀ a : ratAt p, ev p π (pw a) =
      ∑ l ∈ range p, algebraMap ℚ R ((a : ℚ) ^ l * (invF p l : ratAt p)) * L ^ l := by
    intro a
    rw [pw, map_sum]
    refine sum_congr rfl fun l _ => ?_
    rw [map_mul, map_pow, ev_C]; push_cast; rfl
  -- the left side, summed over `l`
  have h1 : ∑ l ∈ range p, (n : R) ^ l * (algebraMap ℚ R (invF p l) * L ^ l * mom hζ c l) -
      ∑ a, chr hζ (c * a ^ 2 + n * a) ∈ mult D π p := by
    have e : ∑ l ∈ range p, (n : R) ^ l * (algebraMap ℚ R (invF p l) * L ^ l * mom hζ c l) =
        ∑ a : ZMod p, chr hζ (c * a ^ 2) * ev p π (pw ((n * a.valMinAbs : ℤ) : ratAt p)) := by
      simp_rw [hpw, mom, mul_sum]
      rw [sum_comm]
      refine sum_congr rfl fun a _ => sum_congr rfl fun l _ => ?_
      push_cast
      simp only [map_intCast]
      ring
    rw [e, ← sum_sub_distrib]
    refine AddSubgroup.sum_mem _ fun a _ => ?_
    have h2 := ev_pw_intCast hζ (n * a.valMinAbs)
    have h3 : ((n * a.valMinAbs : ℤ) : ZMod p) = n * a := by push_cast [ZMod.coe_valMinAbs]; rfl
    rw [h3] at h2
    rw [AddChar.map_add_eq_mul, ← mul_sub]
    exact mult_mul_left h2 (chr_mem_disk hζ _)
  -- the right side
  have h2 : ∑ l ∈ range p, (n : R) ^ l * (if Even l then quad hζ c *
      (algebraMap ℚ R (invF p (l / 2)) * (r.val : R) ^ (l / 2) * L ^ (l / 2)) else 0) -
      quad hζ c * chr hζ (r * n ^ 2) ∈ mult D π p := by
    have e : ∑ l ∈ range p, (n : R) ^ l * (if Even l then quad hζ c *
        (algebraMap ℚ R (invF p (l / 2)) * (r.val : R) ^ (l / 2) * L ^ (l / 2)) else 0) =
        quad hζ c * ∑ j ∈ range (h + 1),
          algebraMap ℚ R (((r.val * n ^ 2 : ℕ) : ℚ) ^ j * (invF p j : ratAt p)) * L ^ j := by
      simp_rw [mul_ite, mul_zero]
      rw [← sum_filter, mul_sum]
      symm
      refine sum_nbij' (fun j => 2 * j) (fun l => l / 2) ?_ ?_ ?_ ?_ ?_
      · intro j hj; have := mem_range.1 hj; simp; omega
      · intro l hl; have := mem_range.1 (mem_filter.1 hl).1; simp; omega
      · intro j _; simp
      · intro l hl; exact Nat.two_mul_div_two_of_even (mem_filter.1 hl).2
      · intro j _
        rw [Nat.mul_div_cancel_left j two_pos]
        push_cast [map_mul, map_pow, map_natCast]
        ring
    have h3 := ev_pw_intCast hζ ((r.val * n ^ 2 : ℕ) : ℤ)
    have h4 : (((r.val * n ^ 2 : ℕ) : ℤ) : ZMod p) = r * n ^ 2 := by
      push_cast; rw [ZMod.natCast_zmod_val]
    rw [h4, hpw, ← sum_range_add_sum_Ico _ (show h + 1 ≤ p by omega)] at h3
    have h5 : ∑ j ∈ Ico (h + 1) p, algebraMap ℚ R
        (((((r.val * n ^ 2 : ℕ) : ℤ) : ratAt p) : ℚ) ^ j * (invF p j : ratAt p)) * L ^ j ∈
          mult D π (h + 1) := by
      refine AddSubgroup.sum_mem _ fun j hj => ?_
      exact mult_mul_left (mult_mono (self_mem_disk _) (mem_Ico.1 hj).1 (hLm j))
        (algebraMap_mem_disk _ (Subring.mul_mem _ (Subring.pow_mem _ (SetLike.coe_mem _) _)
          (SetLike.coe_mem _)))
    have h6 := AddSubgroup.sub_mem _ (mult_mono (self_mem_disk _) (show h + 1 ≤ p by omega) h3) h5
    have h7 := mult_mul_mult (quad_mem_mult hζ h hh hc) h6
    rw [show h + (h + 1) = p by omega] at h7
    rw [e, ← mul_sub]
    convert h7 using 2
    push_cast
    ring
  have h3 := sum_quad_add hζ hcr (n : ZMod p)
  have h4 := AddSubgroup.sub_mem _ h1 h2
  rw [h3] at h4
  convert h4 using 1
  simp_rw [mul_sub]
  rw [sum_sub_distrib]; ring

end MathlibExt.GaussianComparison
