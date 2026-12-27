/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import MathlibExt.GaussianComparison.ArithmeticSide

/-!
# The Gauss sum of a binomial polynomial

The normalised Gauss sum of `(a - v choose k)`, multiplied by `(ζ - 1) ^ (k / 2)`, is congruent
to the polynomial `cmp h ρ v k` for every `k ≤ p`, and lies in the ring `disk p (ζ - 1)` for
`k / 2 ≥ h`.
-/

set_option autoImplicit false

namespace MathlibExt.GaussianComparison

open Finset Polynomial

variable {p : ℕ} [hp : Fact p.Prime]

/-- The polynomial to which both the normalised Gauss sum and the formal Gaussian moment of
`(X - v choose k)`, multiplied by `t ^ (k / 2)`, are congruent. -/
noncomputable def cmp (h : ℕ) (ρ v : ratAt p) (k : ℕ) : (ratAt p)[X] :=
  if k < p then ∑ j ∈ range (k / 2 + 1),
    C ((binO p k v).coeff (2 * j)) * (X ^ (k / 2 - j) * momP p ρ j)
  else C (-(v + h) * invF p (2 * h)) * momP p ρ h

variable {R : Type*} [CommRing R] [IsDomain R] [Algebra ℚ R]
variable {ζ : R} (hζ : IsPrimitiveRoot ζ p)

include hζ in
/-- A `p`-integral rational number is congruent to an integer with the same residue. -/
theorem algebraMap_sub_intCast_mem {r : ratAt p} {m : ℤ} (hr : red p r = m) {c : ℕ}
    (hc : c ≤ p - 1) : algebraMap ℚ R r - m ∈ mult (disk p (ζ - 1)) (ζ - 1) c := by
  have := ev_eq_pow_mul hζ (f := C (r - (m : ratAt p))) hc (fun n _ => by
    rw [← red_eq_zero_iff, coeff_C]
    split_ifs
    · rw [map_sub, hr, map_intCast, sub_self]
    · exact map_zero _)
  rwa [ev_C, show ((r - (m : ratAt p) : ratAt p) : ℚ) = r - m by push_cast; rfl, map_sub,
    map_intCast] at this

omit [IsDomain R] in
theorem chr_sub_one_mem (a : ZMod p) : chr hζ a - 1 ∈ mult (disk p (ζ - 1)) (ζ - 1) 1 := by
  refine ⟨∑ i ∈ range a.val, ζ ^ i, Subring.sum_mem _ fun i _ =>
    Subring.pow_mem _ (root_mem_disk p ζ) _, ?_⟩
  rw [← ZMod.natCast_zmod_val a, chr_natCast, ZMod.natCast_zmod_val, pow_one, mul_geom_sum]

/-- A sum weighted by the character is congruent to the residue of the sum of its weights. -/
theorem sum_chr_sub_mem (g : ZMod p → ℤ) (f : ZMod p → ZMod p) {m : ℤ}
    (hm : ((∑ a, g a : ℤ) : ZMod p) = m) :
    ∑ a, chr hζ (f a) * (g a : R) - m ∈ mult (disk p (ζ - 1)) (ζ - 1) 1 := by
  have h2 := hp.out.two_le
  have h1 := algebraMap_sub_intCast_mem hζ (r := ((∑ a, g a : ℤ) : ratAt p)) (m := m)
    (by rw [map_intCast, hm]) (c := 1) (by omega)
  have h3 : ∑ a, (chr hζ (f a) - 1) * (g a : R) ∈ mult (disk p (ζ - 1)) (ζ - 1) 1 :=
    AddSubgroup.sum_mem _ fun a _ => mult_mul (chr_sub_one_mem hζ _) (intCast_mem _ _)
  have := AddSubgroup.add_mem _ h3 h1
  convert this using 1
  push_cast
  simp only [sub_mul, one_mul, sum_sub_distrib, map_intCast]
  ring

omit [IsDomain R] in
theorem lin_momA_binP (c : ZMod p) (k : ℕ) (v : ℤ) :
    lin (momA hζ c) (binP k v) = (∑ a : ZMod p, chr hζ (c * a ^ 2) *
      ((Ring.choose (a.valMinAbs - v) k : ℤ) : R)) * quadInv hζ c := by
  rw [lin_momA]
  congr 1
  exact sum_congr rfl fun a _ => by rw [eval_binP, map_intCast]

theorem arith_mem {h : ℕ} (hh : p = 2 * h + 1) {c : ZMod p} (hc : c ≠ 0) {k : ℕ}
    (hk : h ≤ k / 2) (v : ℤ) :
    (ζ - 1) ^ (k / 2) * lin (momA hζ c) (binP k v) ∈ disk p (ζ - 1) := by
  have h1 : (ζ - 1) ^ (k / 2) * lin (momA hζ c) (binP k v) = (ζ - 1) ^ (k / 2 - h) *
      (∑ a : ZMod p, chr hζ (c * a ^ 2) * ((Ring.choose (a.valMinAbs - v) k : ℤ) : R)) *
        ((ζ - 1) ^ h * quadInv hζ c) := by
    rw [lin_momA_binP]
    conv_lhs => rw [← Nat.sub_add_cancel hk, pow_add]
    ring
  rw [h1]
  exact Subring.mul_mem _ (Subring.mul_mem _ (Subring.pow_mem _ (self_mem_disk _) _)
    (Subring.sum_mem _ fun a _ => Subring.mul_mem _ (chr_mem_disk hζ _) (intCast_mem _ _)))
    (pow_mul_quadInv hζ hh hc)

/-- **The arithmetic side.** -/
theorem arith_near {h : ℕ} (hh : p = 2 * h + 1) {c : ZMod p} (hc : c ≠ 0) {ρ : ratAt p}
    (hcr : 4 * c * red p ρ = -1) {k : ℕ} (hk : k ≤ p) {v : ℤ} {v' : ratAt p}
    (hv : red p v' = v) :
    Near (disk p (ζ - 1)) (ζ - 1) (h + 1 - k / 2) (cmp h ρ v' k)
      ((ζ - 1) ^ (k / 2) * lin (momA hζ c) (binP k v)) := by
  have h2 : p ≠ 2 := by omega
  have h1' : 1 ≤ h := by have := hp.out.two_le; omega
  rcases hk.lt_or_eq with hk | rfl
  · rw [cmp, if_pos hk]
    have h1 := near_lin (V := disk p (ζ - 1)) (ev_mem_disk _) (momA_odd hζ h2 c)
      (fun j hj => near_momA hζ hh hc hcr hj) (k := k) (by omega)
      (natDegree_binO_le k (v : ratAt p))
    rw [map_binO hk] at h1
    push_cast at h1
    refine Near.congr hζ (c := h + 1 - k / 2) (by omega) ?_ h1
    rw [Polynomial.map_sum, Polynomial.map_sum]
    refine sum_congr rfl fun j _ => ?_
    have e := congrArg (fun f => f.coeff (2 * j))
      (map_red_binO k (v := (v : ratAt p)) (w := v') (by rw [hv, map_intCast]))
    simp only [coeff_map] at e
    simp only [Polynomial.map_mul, map_C, e]
  · rw [cmp, if_neg (lt_irrefl _), show k / 2 = h by omega, show h + 1 - h = 1 by omega]
    set D := disk k (ζ - 1)
    set π := ζ - 1
    have hG := pow_mul_quadInv hζ hh hc
    have n1 : π ^ h * momA hζ c (2 * h) - ev k π (momP k ρ h) ∈ mult D π 1 := by
      have := near_momA hζ hh hc hcr le_rfl
      rwa [show h + 1 - h = 1 by omega] at this
    have n2 : mom hζ c (2 * h) - ((-1 : ℤ) : R) ∈ mult D π 1 := by
      have := sum_chr_sub_mem hζ (fun a => a.valMinAbs ^ (2 * h)) (fun a => c * a ^ 2) (m := -1) (by
        push_cast [ZMod.coe_valMinAbs]
        rw [show 2 * h = k - 1 by omega]
        simp_rw [ZMod.pow_card_sub_one]
        rw [sum_ite, sum_const_zero, add_zero, sum_const, filter_ne' univ (0 : ZMod k),
          card_erase_of_mem (mem_univ _), card_univ, ZMod.card, nsmul_eq_mul, mul_one,
          Nat.cast_sub hp.out.one_lt.le, ZMod.natCast_self]
        simp)
      simpa only [mom, Int.cast_pow] using this
    have n3 : ∑ a : ZMod k, chr hζ (c * a ^ 2) * ((Ring.choose (a.valMinAbs - v) k : ℤ) : R) -
        ((-(v + h) : ℤ) : R) ∈ mult D π 1 :=
      sum_chr_sub_mem hζ (fun a => Ring.choose (a.valMinAbs - v) k) (fun a => c * a ^ 2)
        (by rw [sum_choose_prime hh]; push_cast; rfl)
    have hw : red k (invF k (2 * h)) = -1 := by
      have h3 := congrArg (red k) (factorial_mul_invF (p := k) (n := 2 * h) (by omega))
      rw [map_mul, map_natCast, map_one, show 2 * h = k - 1 by omega, ZMod.wilsons_lemma] at h3
      rw [show 2 * h = k - 1 by omega]
      linear_combination -h3
    have n4 := algebraMap_sub_intCast_mem hζ (r := -(v' + h) * invF k (2 * h)) (m := v + h)
      (by rw [map_mul, hw, map_neg, map_add, hv, map_natCast]; push_cast; ring) (c := 1) (by omega)
    have hP : ev k π (momP k ρ h) ∈ D := ev_mem_disk _ _
    rw [lin_momA_binP, near_iff, map_mul, ev_C]
    have m1 := mult_mul n3 hG
    have m2 := mult_mul (AddSubgroup.sub_mem _ (mult_mul n2 hG) n1) (intCast_mem D (v + h))
    have m3 := mult_mul n4 hP
    have := AddSubgroup.sub_mem _ (AddSubgroup.sub_mem _ m1 m2) m3
    convert this using 1
    rw [momA]
    push_cast
    ring

end MathlibExt.GaussianComparison
