/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import BraidKnotOctonion.RozanskyOhtsuki.Surgery
import Mathlib.RingTheory.Localization.FractionRing

/-!
# The congruence that characterises Ohtsuki's invariants

The invariant exists, is unique, and lies in `ℤ[ζ]`. Its coefficients in powers of `x = ζ - 1`, up
to degree `(p - 1) / 2` and modulo `p`, are those of the loop series, up to the factor `|H|` times
its Legendre symbol.
-/

set_option autoImplicit false

namespace BraidKnotOctonion.RozanskyOhtsuki

open Finset PowerSeries MathlibExt MathlibExt.GaussianComparison
open scoped LaurentPolynomial

variable {p : ℕ} [hp : Fact p.Prime]
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
variable {R : Type*} [CommRing R] [IsDomain R] [Algebra ℚ R]
variable {ζ : R} (hζ : IsPrimitiveRoot ζ p)

theorem lnS_ne_zero : lnS ≠ 0 := fun h => by
  have := congrArg (coeff 1) h
  rw [lnS, show (1 : ℕ) = 0 + 1 from rfl, coeff_succ_X_mul, coeff_mk, invSucc_eq] at this
  simp at this

/-- `|H|` times the Legendre symbol of `|H|`, for `|H| = ∏ |f_j|`, times the invariant is given,
to order `(p + 1) / 2`, by the expansion of the formal Gaussian integral. -/
theorem exists_common_invariant (h2 : p ≠ 2) (L : ColouredJones ι) {f : ι → ℤ}
    (hf : ∀ j, ¬ (p : ℤ) ∣ f j) {z : R} (hz : IsSurgeryInvariant hζ L f z) {h : ℕ}
    (hh : p = 2 * h + 1) :
    ∃ G : Polynomial (ratAt p),
      (∀ n ≤ h, coeff n (toX (loopSeries L f)) = G.coeff n) ∧
      Near (disk p (ζ - 1)) (ζ - 1) (h + 1) G (((∏ j, |f j| : ℤ) : R) *
        (quadraticChar (ZMod p) ((∏ j, |f j| : ℤ) : ZMod p) : R) * z) := by
  have hinj : Function.Injective (algebraMap ℚ⟦X⟧ (FractionRing ℚ⟦X⟧)) :=
    IsFractionRing.injective _ _
  have hu : (algebraMap ℚ⟦X⟧ (FractionRing ℚ⟦X⟧) lnS)⁻¹ *
      algebraMap ℚ⟦X⟧ (FractionRing ℚ⟦X⟧) lnS = 1 :=
    inv_mul_cancel₀ fun h0 => lnS_ne_zero (hinj (by rw [h0, map_zero]))
  obtain ⟨G, hG, hG'⟩ := exists_common hζ h2 L hf hh hu
  refine ⟨G, fun n hn => ?_, by rwa [invariant_eq hζ h2 L hf hz]⟩
  obtain ⟨_, ⟨d, rfl⟩, e⟩ := hG
  rw [← algebraMap_toS, ← map_sub, xE, ← map_pow, ← map_mul] at e
  have := X_pow_dvd_iff.1 ⟨d, hinj e⟩ n (Nat.lt_succ_of_le hn)
  rwa [map_sub, coeff_toS, sub_eq_zero] at this

/-- **The congruence (1.14).** If the invariant is the value at `x = ζ - 1` of a polynomial `g`
with integer coefficients, then the coefficients of the formal Gaussian integral, as a power
series in `x`, are `p`-integral up to degree `(p - 1) / 2`, and congruent to those of `g`, up to
the factor `|H|` times its Legendre symbol. -/
theorem coeff_congr (h2 : p ≠ 2) (L : ColouredJones ι) {f : ι → ℤ}
    (hf : ∀ j, ¬ (p : ℤ) ∣ f j) {z : R} (hz : IsSurgeryInvariant hζ L f z)
    {g : Polynomial ℤ} (hg : Polynomial.aeval (ζ - 1) g = z) {n : ℕ} (hn : 2 * n + 1 ≤ p) :
    coeff n (toX (loopSeries L f)) ∈ ratAt p ∧
      ((coeff n (toX (loopSeries L f)) : ℚ) : ZMod p) = ((∏ j, |f j| : ℤ) : ZMod p) *
        (quadraticChar (ZMod p) ((∏ j, |f j| : ℤ) : ZMod p) : ZMod p) * (g.coeff n : ZMod p) := by
  obtain ⟨h, hh⟩ : ∃ h, p = 2 * h + 1 := (hp.out.odd_of_ne_two h2)
  have h1' : 1 ≤ h := by have := hp.out.two_le; omega
  obtain ⟨G, hG, d, hd, e⟩ := exists_common_invariant hζ h2 L hf hz hh
  have hnh : n ≤ h := by omega
  rw [hG n hnh]
  refine ⟨(G.coeff n).2, ?_⟩
  set c : ℤ := (∏ j, |f j|) * quadraticChar (ZMod p) ((∏ j, |f j| : ℤ) : ZMod p) with hc
  have h3 : ev p (ζ - 1) (Polynomial.C (c : ratAt p) * g.map (Int.castRingHom (ratAt p)) - G) =
      (ζ - 1) ^ (h + 1) * d := by
    rw [map_sub, ← e, map_mul, ev_C]
    have h4 : ev p (ζ - 1) (g.map (Int.castRingHom (ratAt p))) = z := by
      have : (ev p (ζ - 1)).comp (Polynomial.mapRingHom (Int.castRingHom (ratAt p))) =
          (Polynomial.aeval (ζ - 1) : Polynomial ℤ →ₐ[ℤ] R).toRingHom :=
        Polynomial.ringHom_ext (fun a => by simp) (by simp)
      rw [← hg]; exact RingHom.congr_fun this g
    rw [h4, hc]
    generalize (∏ j, |f j|) = H
    simp
  have h5 := dvd_coeff_of_ev hζ (by omega) hd h3 (Nat.lt_succ_of_le hnh)
  rw [← red_eq_zero_iff, Polynomial.coeff_sub, map_sub, sub_eq_zero, Polynomial.coeff_C_mul,
    Polynomial.coeff_map, map_mul, map_intCast, eq_intCast, map_intCast] at h5
  rw [← red_apply, ← h5, hc]
  push_cast
  ring

/-- **The invariant exists and is unique.** -/
theorem existsUnique_invariant (h2 : p ≠ 2) (L : ColouredJones ι) {f : ι → ℤ}
    (hf : ∀ j, ¬ (p : ℤ) ∣ f j) : ∃! z : R, IsSurgeryInvariant hζ L f z := by
  have h3 : ∀ j, quad hζ ((f j).sign : ZMod p) * quadInv hζ ((f j).sign : ZMod p) = 1 := fun j =>
    quad_mul_quadInv hζ h2 fun h => intCast_ne_zero' (hf j) (by
      rw [← Int.sign_mul_abs (f j), Int.cast_mul, h, zero_mul])
  have h4 : (2 : R) * algebraMap ℚ R (2⁻¹ : ℚ) = 1 := by
    rw [← map_ofNat (algebraMap ℚ R) 2, ← map_mul]; norm_num
  have h5 : (∏ j, 2 * quad hζ ((f j).sign : ZMod p)) *
      ∏ j, algebraMap ℚ R (2⁻¹ : ℚ) * quadInv hζ ((f j).sign : ZMod p) = 1 := by
    rw [← prod_mul_distrib]
    exact prod_eq_one fun j _ => by linear_combination (2 * algebraMap ℚ R (2⁻¹ : ℚ)) * h3 j + h4
  refine ⟨(∏ j, algebraMap ℚ R (2⁻¹ : ℚ) * quadInv hζ ((f j).sign : ZMod p)) *
    ∑ b : ι → ZMod p, (∏ j, ((f j).sign : R) *
      chr hζ (3 * 4⁻¹ * (f j).sign + f j * (b j ^ 2 + b j)) *
        (chr hζ (-(b j + 2⁻¹)) - chr hζ (b j + 2⁻¹))) * valueAt hζ L b, ?_, fun z hz => ?_⟩
  · beta_reduce
    unfold IsSurgeryInvariant
    rw [← mul_assoc, h5, one_mul]
  · have hz : _ = _ := hz
    rw [← hz, ← mul_assoc, mul_comm (∏ j, algebraMap ℚ R _ * _), h5, one_mul]

/-- The values at `x = ζ - 1` of the polynomials with integer coefficients: the ring `ℤ[ζ]`. -/
noncomputable def cycInt (ζ : R) : Subring R :=
  (Polynomial.aeval (ζ - 1) : Polynomial ℤ →ₐ[ℤ] R).toRingHom.range

omit [IsDomain R] [Algebra ℚ R] in
theorem mem_cycInt {x : R} : x ∈ cycInt ζ ↔ ∃ g : Polynomial ℤ, Polynomial.aeval (ζ - 1) g = x :=
  Iff.rfl

omit [IsDomain R] [Algebra ℚ R] in
theorem root_mem_cycInt : ζ ∈ cycInt ζ := ⟨1 + Polynomial.X, by simp⟩

omit [IsDomain R] [Algebra ℚ R] in
theorem chr_mem_cycInt (a : ZMod p) : chr hζ a ∈ cycInt ζ := by
  rw [← ZMod.natCast_zmod_val a, chr_natCast]
  exact Subring.pow_mem _ root_mem_cycInt _

omit [IsDomain R] [Algebra ℚ R] in
theorem quad_mem_cycInt (c : ZMod p) : quad hζ c ∈ cycInt ζ :=
  Subring.sum_mem _ fun _ _ => chr_mem_cycInt hζ _

omit [IsDomain R] [Algebra ℚ R] in
theorem atRoot_mem_cycInt (g : ℤ[T;T⁻¹]) : atRoot hζ g ∈ cycInt ζ := by
  have h1 : atRoot hζ (LaurentPolynomial.T (-1)) = ζ ^ (p - 1) := by
    have h2 : atRoot hζ (LaurentPolynomial.T (-1)) * ζ = 1 := by
      have := congrArg (atRoot hζ) T_mul_T_neg
      rwa [map_mul, atRoot_T, map_one, mul_comm] at this
    have h3 : ζ ^ (p - 1) * ζ = 1 := by
      rw [← pow_succ, Nat.sub_add_cancel hp.out.one_le, hζ.pow_eq_one]
    linear_combination ζ ^ (p - 1) * h2 - atRoot hζ (LaurentPolynomial.T (-1)) * h3
  induction g using LaurentPolynomial.induction_on with
  | h_C a =>
    rw [atRoot, LaurentPolynomial.eval₂_C]
    exact intCast_mem _ _
  | h_add h h' => rw [map_add]; exact Subring.add_mem _ h h'
  | h_C_mul_T n a h =>
    rw [LaurentPolynomial.T_add, ← mul_assoc, map_mul, atRoot_T]
    exact Subring.mul_mem _ h root_mem_cycInt
  | h_C_mul_T_Z n a h =>
    rw [sub_eq_add_neg, LaurentPolynomial.T_add, ← mul_assoc, map_mul, h1]
    exact Subring.mul_mem _ h (Subring.pow_mem _ root_mem_cycInt _)

omit [IsDomain R] in
/-- An element of the localised ring has a multiple in `ℤ[ζ]` by an integer prime to `p`. -/
theorem exists_mul_mem_cycInt {x : R} (hx : x ∈ disk p (ζ - 1)) :
    ∃ m : ℤ, ¬ (p : ℤ) ∣ m ∧ (m : R) * x ∈ cycInt ζ := by
  have hp' : Prime (p : ℤ) := Nat.prime_iff_prime_int.1 hp.out
  obtain ⟨f, rfl⟩ := hx
  induction f using Polynomial.induction_on' with
  | add f g hf hg =>
    obtain ⟨m, hm, h1⟩ := hf
    obtain ⟨n, hn, h3⟩ := hg
    refine ⟨m * n, fun h => (hp'.dvd_or_dvd h).elim hm hn, ?_⟩
    have : ((m * n : ℤ) : R) * ev p (ζ - 1) (f + g) =
        n * (m * ev p (ζ - 1) f) + m * (n * ev p (ζ - 1) g) := by
      rw [map_add]; push_cast; ring
    rw [this]
    exact Subring.add_mem _ (Subring.mul_mem _ (intCast_mem _ _) h1)
      (Subring.mul_mem _ (intCast_mem _ _) h3)
  | monomial n a =>
    refine ⟨(a : ℚ).den, fun h => a.2 (Int.natCast_dvd_natCast.1 h), ?_⟩
    have h1 : (((a : ℚ).den : ℤ) : R) * algebraMap ℚ R a = ((a : ℚ).num : R) := by
      rw [← map_intCast (algebraMap ℚ R), ← map_intCast (algebraMap ℚ R), ← map_mul]
      congr 1
      rw [mul_comm]; exact_mod_cast Rat.mul_den_eq_num (a : ℚ)
    rw [← Polynomial.C_mul_X_pow_eq_monomial, map_mul, map_pow, ev_C, ev_X, ← mul_assoc, h1]
    exact Subring.mul_mem _ (intCast_mem _ _) (Subring.pow_mem _
      (Subring.sub_mem _ root_mem_cycInt (Subring.one_mem _)) _)

/-- **Theorem 1.1 of the source**, for these manifolds: the invariant lies in `ℤ[ζ]`. -/
theorem exists_integral (h2 : p ≠ 2) (L : ColouredJones ι) {f : ι → ℤ}
    (hf : ∀ j, ¬ (p : ℤ) ∣ f j) {z : R} (hz : IsSurgeryInvariant hζ L f z) :
    ∃ g : Polynomial ℤ, Polynomial.aeval (ζ - 1) g = z := by
  rw [← mem_cycInt]
  have hs0 : ∀ j, ((f j).sign : ZMod p) ≠ 0 := fun j h => intCast_ne_zero' (hf j) (by
    rw [← Int.sign_mul_abs (f j), Int.cast_mul, h, zero_mul])
  -- a power of `p` times the invariant is integral
  have h1 : ((p ^ Fintype.card ι : ℤ) : R) * z ∈ cycInt ζ := by
    have h3 : ((p ^ Fintype.card ι : ℤ) : R) * z = (∏ j, quad hζ (-((f j).sign : ZMod p))) *
        ((∏ j, quad hζ ((f j).sign : ZMod p)) * z) := by
      rw [← mul_assoc, ← prod_mul_distrib, prod_congr rfl fun j _ => by
        rw [mul_comm, quad_mul_quad_neg hζ h2 (hs0 j)], prod_const, card_univ]
      push_cast; rfl
    rw [h3, invariant_eq_squareSum hζ h2 L hf hz]
    refine Subring.mul_mem _ (Subring.prod_mem _ fun j _ => quad_mem_cycInt hζ _)
      (Subring.mul_mem _ (Subring.prod_mem _ fun j _ => Subring.mul_mem _ (intCast_mem _ _)
        (chr_mem_cycInt hζ _)) (Subring.sum_mem _ fun b _ => Subring.mul_mem _
          (Subring.prod_mem _ fun j _ => chr_mem_cycInt hζ _) (atRoot_mem_cycInt hζ _)))
  -- the invariant is `p`-integral
  obtain ⟨h, hh⟩ : ∃ h, p = 2 * h + 1 := (hp.out.odd_of_ne_two h2)
  obtain ⟨G, -, hG⟩ := exists_common_invariant hζ h2 L hf hz hh
  have h3 := hG.mem (ev_mem_disk _)
  have hH : ((∏ j, |f j| : ℤ) : ZMod p) ≠ 0 := by
    rw [Int.cast_prod]
    exact prod_ne_zero_iff.2 fun j _ => intCast_ne_zero' (mt (dvd_abs _ _).1 (hf j))
  generalize (∏ j, |f j|) = H at h3 hH
  have h4 : (H : R) * z ∈ disk p (ζ - 1) := by
    have h5 : (quadraticChar (ZMod p) (H : ZMod p) : R) ^ 2 = 1 := by
      rw [← Int.cast_pow, quadraticChar_sq_one hH, Int.cast_one]
    have : (H : R) * z = (quadraticChar (ZMod p) (H : ZMod p) : R) *
        (H * (quadraticChar (ZMod p) (H : ZMod p) : R) * z) := by
      linear_combination (-(H * z)) * h5
    rw [this]
    exact Subring.mul_mem _ (intCast_mem _ _) h3
  obtain ⟨m, hm, h6⟩ := exists_mul_mem_cycInt h4
  have hp' : Prime (p : ℤ) := Nat.prime_iff_prime_int.1 hp.out
  have hmH : ¬ (p : ℤ) ∣ m * H := fun h => (hp'.dvd_or_dvd h).elim hm fun h' =>
    hH ((ZMod.intCast_zmod_eq_zero_iff_dvd H p).2 h')
  obtain ⟨a, b, hab⟩ : IsCoprime ((p : ℤ) ^ Fintype.card ι) (m * H) :=
    (hp'.coprime_iff_not_dvd.2 hmH).pow_left
  have h7 : z = a * (((p ^ Fintype.card ι : ℤ) : R) * z) + b * (m * (H * z)) := by
    have := congrArg (fun n : ℤ => (n : R)) hab
    push_cast at this ⊢
    linear_combination (-z) * this
  rw [h7]
  exact Subring.add_mem _ (Subring.mul_mem _ (intCast_mem _ _) h1)
    (Subring.mul_mem _ (intCast_mem _ _) h6)

end BraidKnotOctonion.RozanskyOhtsuki
