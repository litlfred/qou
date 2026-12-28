/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import MathlibExt.GaussianComparison.Functional

/-!
# The normalised moments of the Gauss sum

`momA hζ c` are the moments of the quadratic Gauss sum, divided by the sum itself. After
multiplication by `(ζ - 1) ^ j`, the moment of order `2 j` is congruent to the polynomial
`momP p ρ j`, with `4 c ρ = -1` modulo `p`.
-/

set_option autoImplicit false

namespace MathlibExt.GaussianComparison

open Finset Polynomial

variable {p : ℕ} [hp : Fact p.Prime]
variable {R : Type*} [CommRing R] [IsDomain R] [Algebra ℚ R]
variable {ζ : R} (hζ : IsPrimitiveRoot ζ p)

theorem near_iff {E : Type*} [CommRing E] [Algebra ℚ E] {V : Subring E} {t : E} {c : ℕ}
    {f : (ratAt p)[X]} {b : E} : Near V t c f b ↔ b - ev p t f ∈ mult V t c := Iff.rfl

include hζ in
/-- Polynomials congruent modulo `p` have congruent values. -/
theorem Near.congr {c : ℕ} (hc : c ≤ p - 1) {f f' : (ratAt p)[X]}
    (hf : f.map (red p) = f'.map (red p))
    {b : R} (h : Near (disk p (ζ - 1)) (ζ - 1) c f b) :
    Near (disk p (ζ - 1)) (ζ - 1) c f' b := by
  rw [near_iff] at h ⊢
  have h1 : ev p (ζ - 1) (f - f') ∈ mult (disk p (ζ - 1)) (ζ - 1) c := by
    refine ev_eq_pow_mul hζ hc fun n _ => ?_
    rw [← red_eq_zero_iff, coeff_sub, map_sub, ← coeff_map, ← coeff_map, hf, sub_self]
  have := AddSubgroup.add_mem _ h h1
  rw [map_sub] at this
  convert this using 1; ring

/-- The inverse of the Gauss sum. -/
noncomputable def quadInv (c : ZMod p) : R := quad hζ (-c) * algebraMap ℚ R (p : ℚ)⁻¹

omit [IsDomain R] in
theorem algebraMap_prime_mul_inv : (p : R) * algebraMap ℚ R (p : ℚ)⁻¹ = 1 := by
  rw [← map_natCast (algebraMap ℚ R), ← map_mul, mul_inv_cancel₀, map_one]
  exact_mod_cast hp.out.ne_zero

theorem quad_mul_quadInv (h2 : p ≠ 2) {c : ZMod p} (hc : c ≠ 0) :
    quad hζ c * quadInv hζ c = 1 := by
  rw [quadInv, ← mul_assoc, quad_mul_quad_neg hζ h2 hc, algebraMap_prime_mul_inv]

theorem pow_mul_quadInv {h : ℕ} (hh : p = 2 * h + 1) {c : ZMod p} (hc : c ≠ 0) :
    (ζ - 1) ^ h * quadInv hζ c ∈ disk p (ζ - 1) := by
  obtain ⟨g, hg, e⟩ := quad_mem_mult hζ h hh (neg_ne_zero.2 hc)
  obtain ⟨d, hd, e'⟩ := pow_eq_prime_mul hζ
  have h1 : (ζ - 1) ^ h * quadInv hζ c = d * g := by
    rw [quadInv, e]
    rw [show p - 1 = h + h by omega, pow_add] at e'
    linear_combination (g * algebraMap ℚ R (p : ℚ)⁻¹) * e' +
      d * g * algebraMap_prime_mul_inv (R := R) (p := p)
  rw [h1]
  exact Subring.mul_mem _ hd hg

/-- The normalised moments of the Gauss sum. -/
noncomputable def momA (c : ZMod p) (l : ℕ) : R := mom hζ c l * quadInv hζ c

theorem momA_odd (h2 : p ≠ 2) (c : ZMod p) (l : ℕ) (hl : Odd l) : momA hζ c l = 0 := by
  have : CharZero R := algebraRat.charZero R
  rw [momA, mom_odd hζ h2 c hl, zero_mul]

omit [IsDomain R] in
theorem lin_momA (c : ZMod p) (f : ℚ[X]) :
    lin (momA hζ c) f =
      (∑ a, chr hζ (c * a ^ 2) * algebraMap ℚ R (f.eval (a.valMinAbs : ℚ))) * quadInv hζ c := by
  rw [lin_eq _ (Nat.lt_succ_self _)]
  simp_rw [momA, mom, ← mul_assoc, ← sum_mul, eval_eq_sum_range, map_sum, mul_sum]
  congr 1
  rw [sum_comm]
  refine sum_congr rfl fun a _ => sum_congr rfl fun l _ => ?_
  rw [map_mul (algebraMap ℚ R), map_pow (algebraMap ℚ R), map_intCast (algebraMap ℚ R)]; ring

/-- **The moments of the Gauss sum.** For `4 c ρ = -1` modulo `p` and `j ≤ h = (p - 1) / 2`,
`(ζ - 1) ^ j` times the normalised moment of order `2 j` is congruent to
`(2 j)! / j! · ρ ^ j · ((ζ - 1) / log ζ) ^ j` modulo `(ζ - 1) ^ (h + 1 - j)`. -/
theorem near_momA {h : ℕ} (hh : p = 2 * h + 1) {c : ZMod p} (hc : c ≠ 0) {ρ : ratAt p}
    (hcr : 4 * c * red p ρ = -1) {j : ℕ} (hj : j ≤ h) :
    Near (disk p (ζ - 1)) (ζ - 1) (h + 1 - j) (momP p ρ j) ((ζ - 1) ^ j * momA hζ c (2 * j)) := by
  have h2 : p ≠ 2 := by omega
  have h1' : 1 ≤ h := by have := hp.out.two_le; omega
  have hπ0 := sub_one_ne_zero hζ
  set D := disk p (ζ - 1)
  set π := ζ - 1 with hπ
  have hπD : π ∈ D := self_mem_disk _
  -- it is enough to treat a natural number congruent to `ρ`
  set r := red p ρ with hr
  have hcongr : (momP p ((r.val : ℕ) : ratAt p) j).map (red p) = (momP p ρ j).map (red p) := by
    rw [momP, momP, Polynomial.map_mul, Polynomial.map_mul, map_C, map_C,
      map_mul (red p), map_mul (red p) _ (ρ ^ j), map_pow (red p), map_pow (red p),
      map_natCast (red p), ZMod.natCast_zmod_val, ← hr]
  refine Near.congr hζ (c := h + 1 - j) (by omega) hcongr ?_
  have h1 := coeff_moment hζ h hh hc hcr (l := 2 * j) (by omega)
  rw [if_pos (even_two_mul j), Nat.mul_div_cancel_left j two_pos] at h1
  set L := ev p π (lg p) with hL
  set W := ev p π (lgi p) with hW
  have hWD : W ∈ D := ev_mem_disk _ _
  have hLW : L * W - π ∈ mult D π (p + 1) := by
    have := ev_mem_mult (t := π) (lgq_mul_lgi (p := p))
    rw [map_sub, map_mul, map_one] at this
    obtain ⟨d, hd, e⟩ := this
    refine ⟨d, hd, ?_⟩
    rw [hL, lg_eq, map_mul, ev_X, pow_succ]
    linear_combination π * e
  -- powers of `L W`
  have hLWp : ∀ i, (L * W) ^ i - π ^ i ∈ mult D π (p + i) := by
    obtain ⟨d, hd, e⟩ := hLW
    intro i
    induction i with
    | zero => simp
    | succ i ih =>
      obtain ⟨d', hd', e'⟩ := ih
      refine ⟨d' * (1 + π ^ p * d) + d, D.add_mem (D.mul_mem hd' (D.add_mem D.one_mem
        (D.mul_mem (D.pow_mem hπD _) hd))) hd, ?_⟩
      have e1 : L * W = π + π ^ (p + 1) * d := by linear_combination e
      have e2 : (L * W) ^ i = π ^ i + π ^ (p + i) * d' := by linear_combination e'
      rw [pow_succ, e2, e1]; ring
  have hMD : mom hζ c (2 * j) ∈ D := Subring.sum_mem _ fun a _ =>
    Subring.mul_mem _ (chr_mem_disk hζ _) (Subring.pow_mem _ (intCast_mem D a.valMinAbs) _)
  have hGD : quad hζ c ∈ D := Subring.sum_mem _ fun a _ => chr_mem_disk hζ _
  have hf := congrArg (algebraMap ℚ R ∘ Subtype.val)
    (factorial_mul_invF (p := p) (n := 2 * j) (by omega))
  simp only [Function.comp_apply, Subring.coe_mul, Subring.coe_natCast, Subring.coe_one, map_mul,
    map_natCast, map_one] at hf
  set F := algebraMap ℚ R (invF p (2 * j)) with hF
  set Fj := algebraMap ℚ R (invF p j) with hFj
  have hFjD : Fj ∈ D := algebraMap_mem_disk _ (SetLike.coe_mem _)
  -- multiply the coefficient relation by `(2 j)! W ^ (2 j)`
  have h3 := mult_mul h1 (D.mul_mem (natCast_mem D (2 * j).factorial) (D.pow_mem hWD (2 * j)))
  have h4 := mult_mul (mult_mono hπD (Nat.le_add_right p (2 * j)) (hLWp (2 * j))) hMD
  have h5 := mult_mul (mult_mono hπD (Nat.le_add_right p j) (hLWp j))
    (D.mul_mem (D.mul_mem hGD (D.mul_mem hFjD (D.pow_mem (natCast_mem D r.val) j)))
      (D.mul_mem (natCast_mem D (2 * j).factorial) (D.pow_mem hWD j)))
  obtain ⟨d, hd, e⟩ := AddSubgroup.add_mem _ (AddSubgroup.sub_mem _ h3 h4) h5
  have h6 : π ^ j * mom hζ c (2 * j) -
      quad hζ c * (((2 * j).factorial : R) * Fj * (r.val : R) ^ j * W ^ j) = π ^ (p - j) * d := by
    apply mul_left_cancel₀ (pow_ne_zero j hπ0)
    rw [← mul_assoc (π ^ j) (π ^ (p - j)), ← pow_add, Nat.add_sub_cancel' (by omega), ← e]
    linear_combination (-(L ^ (2 * j) * mom hζ c (2 * j) * W ^ (2 * j))) * hf
  refine ⟨d * (π ^ h * quadInv hζ c), D.mul_mem hd (pow_mul_quadInv hζ hh hc), ?_⟩
  have h7 : ev p π (momP p ((r.val : ℕ) : ratAt p) j) =
      ((2 * j).factorial : R) * Fj * (r.val : R) ^ j * W ^ j := by
    rw [momP, map_mul, map_pow, ev_C]
    push_cast [map_mul, map_pow, map_natCast]
    rfl
  have h8 := quad_mul_quadInv hζ h2 hc
  have h9 : π ^ (h + 1 - j) * π ^ h = π ^ (p - j) := by
    rw [← pow_add]; congr 1; omega
  rw [h7, momA]
  linear_combination (quadInv hζ c) * h6 +
    (((2 * j).factorial : R) * Fj * (r.val : R) ^ j * W ^ j) * h8 - d * quadInv hζ c * h9

end MathlibExt.GaussianComparison
