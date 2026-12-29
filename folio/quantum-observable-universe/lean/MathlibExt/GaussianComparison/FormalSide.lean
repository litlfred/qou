/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import MathlibExt.GaussianComparison.ArithmeticBinomial
import Mathlib.RingTheory.PowerSeries.Inverse

/-!
# The formal Gaussian integral of a binomial polynomial

`momF u ρ` are the moments of the formal Gaussian integral, with `u` the inverse of
`log (1 + X)`. The integral of `(X - v choose k)`, multiplied by `X ^ (k / 2)`, is congruent to the
same polynomial `cmp h ρ v k` as the Gauss sum.
-/

set_option autoImplicit false

namespace MathlibExt.GaussianComparison

open Finset Polynomial TruncExpLog

variable {p : ℕ} [hp : Fact p.Prime]

/-- The power series `log (1 + X)`. -/
noncomputable def lnS : PowerSeries ℚ :=
  PowerSeries.X * PowerSeries.mk fun n => (-1) ^ n * invSucc ℚ n

variable {E : Type*} [CommRing E] [Algebra ℚ E] [Algebra (PowerSeries ℚ) E]
  [IsScalarTower ℚ (PowerSeries ℚ) E]

variable (E) in
/-- The power series, inside a ring in which `log (1 + X)` is invertible. -/
noncomputable def psr : Subring E := (algebraMap (PowerSeries ℚ) E).range

variable (E) in
/-- The variable of the power series ring. -/
noncomputable def xE : E := algebraMap (PowerSeries ℚ) E PowerSeries.X

/-- A polynomial as a power series over the rational numbers. -/
noncomputable def toS (f : (ratAt p)[X]) : PowerSeries ℚ :=
  ((f.map (ratAt p).subtype : ℚ[X]) : PowerSeries ℚ)

theorem algebraMap_toS (f : (ratAt p)[X]) :
    algebraMap (PowerSeries ℚ) E (toS f) = ev p (xE E) f := by
  have h : (algebraMap (PowerSeries ℚ) E).comp ((Polynomial.coeToPowerSeries.ringHom).comp
      (mapRingHom (ratAt p).subtype)) = ev p (xE E) := by
    refine Polynomial.ringHom_ext (fun r => ?_) ?_
    · simp only [RingHom.comp_apply, coe_mapRingHom, map_C, coeToPowerSeries.ringHom_apply,
        Polynomial.coe_C, ev_C, IsScalarTower.algebraMap_apply ℚ (PowerSeries ℚ) E]
      rfl
    · simp [xE]
  exact RingHom.congr_fun h f

theorem ev_mem_psr (f : (ratAt p)[X]) : ev p (xE E) f ∈ psr E := ⟨toS f, algebraMap_toS f⟩

theorem algebraMap_mem_psr (r : ℚ) : algebraMap ℚ E r ∈ psr E :=
  ⟨algebraMap ℚ (PowerSeries ℚ) r, (IsScalarTower.algebraMap_apply ℚ (PowerSeries ℚ) E r).symm⟩

omit [Algebra ℚ E] [IsScalarTower ℚ (PowerSeries ℚ) E] in
theorem xE_mem_psr : xE E ∈ psr E := ⟨_, rfl⟩

/-- The moments of the formal Gaussian functional: `(2 j)! / j! · ρ ^ j · u ^ j` in degree `2 j`,
where `u` is the inverse of `log (1 + X)`, and zero in odd degree. -/
noncomputable def momF (u : E) (ρ : ℚ) (l : ℕ) : E :=
  if Even l then algebraMap ℚ E (l.factorial * dpOne ℚ (l / 2) * ρ ^ (l / 2)) * u ^ (l / 2) else 0

omit [Algebra (PowerSeries ℚ) E] [IsScalarTower ℚ (PowerSeries ℚ) E] in
theorem momF_two_mul (u : E) (ρ : ℚ) (j : ℕ) :
    momF u ρ (2 * j) = algebraMap ℚ E ((2 * j).factorial * dpOne ℚ j * ρ ^ j) * u ^ j := by
  unfold momF
  rw [if_pos (even_two_mul j), Nat.mul_div_cancel_left j two_pos]

omit [Algebra (PowerSeries ℚ) E] [IsScalarTower ℚ (PowerSeries ℚ) E] in
theorem momF_odd (u : E) (ρ : ℚ) (l : ℕ) (hl : Odd l) : momF u ρ l = 0 :=
  if_neg (Nat.not_even_iff_odd.2 hl)

/-- The truncated logarithm agrees with the logarithm up to degree `p`. -/
theorem X_pow_dvd_lnS_sub : (PowerSeries.X : PowerSeries ℚ) ^ p ∣ lnS - toS (lg p) := by
  rw [PowerSeries.X_pow_dvd_iff]
  intro n hn
  rw [map_sub, toS, Polynomial.coeff_coe, map_lg, lnS, logP, finset_sum_coeff]
  simp only [coeff_C_mul, coeff_X_pow, mul_ite, mul_one, mul_zero]
  cases n with
  | zero => simp
  | succ n =>
    rw [PowerSeries.coeff_succ_X_mul, PowerSeries.coeff_mk, sub_eq_zero,
      sum_eq_single_of_mem n (mem_range.2 (by omega))]
    · simp
    · intro i _ hi; rw [if_neg (by omega)]

variable {u : E} (hu : u * algebraMap (PowerSeries ℚ) E lnS = 1)
include hu

omit [Algebra ℚ E] [IsScalarTower ℚ (PowerSeries ℚ) E] in
theorem xE_mul_mem : xE E * u ∈ psr E := by
  set q : PowerSeries ℚ := PowerSeries.mk fun n => (-1) ^ n * invSucc ℚ n with hq
  have hq0 : PowerSeries.constantCoeff q ≠ 0 := by
    rw [← PowerSeries.coeff_zero_eq_constantCoeff_apply, hq, PowerSeries.coeff_mk]; simp
  refine ⟨q⁻¹, ?_⟩
  have h1 : u * (xE E * algebraMap _ E q) = 1 := by rw [← hu, lnS, map_mul]; rfl
  have h2 : algebraMap _ E q * algebraMap _ E q⁻¹ = 1 := by
    rw [← map_mul, PowerSeries.mul_inv_cancel _ hq0, map_one]
  linear_combination (-algebraMap _ E q⁻¹) * h1 + xE E * u * h2

/-- `X / log (1 + X)` is congruent to its truncation. -/
theorem near_xE_mul : Near (psr E) (xE E) (p - 1) (lgi p) (xE E * u) := by
  have hp1 : p - 1 + 1 = p := Nat.sub_add_cancel hp.out.pos
  obtain ⟨A, hA⟩ := X_pow_dvd_lnS_sub (p := p)
  obtain ⟨B, hB⟩ := lgq_mul_lgi (p := p)
  have e1 := congrArg (algebraMap (PowerSeries ℚ) E) hA
  rw [map_sub, map_mul, map_pow, algebraMap_toS, lg_eq, map_mul, ev_X] at e1
  have e2 := congrArg (ev p (xE E)) hB
  rw [map_sub, map_mul, map_mul, map_pow, map_one, ev_X] at e2
  have e1 : algebraMap (PowerSeries ℚ) E lnS - xE E * ev p (xE E) (lgq p) =
    xE E ^ p * algebraMap _ E A := e1
  refine ⟨-(xE E * u) * (algebraMap _ E A * ev p (xE E) (lgi p) + xE E * ev p (xE E) B), ?_, ?_⟩
  · refine Subring.mul_mem _ (Subring.neg_mem _ (xE_mul_mem hu)) (Subring.add_mem _
      (Subring.mul_mem _ ⟨A, rfl⟩ (ev_mem_psr _)) (Subring.mul_mem _ xE_mem_psr (ev_mem_psr _)))
  · have e3 : xE E ^ (p - 1) * xE E = xE E ^ p := by rw [← pow_succ, hp1]
    linear_combination ev p (xE E) (lgi p) * hu - (u * ev p (xE E) (lgi p)) * e1 -
      u * xE E * e2 + u * (algebraMap _ E A * ev p (xE E) (lgi p) + xE E * ev p (xE E) B) * e3

theorem near_momF {h : ℕ} (hh : p = 2 * h + 1) (ρ : ratAt p) {j : ℕ} (hj : j ≤ h) :
    Near (psr E) (xE E) (h + 1 - j) (momP p ρ j) (xE E ^ j * momF u ρ (2 * j)) := by
  have h1' : 1 ≤ h := by have := hp.out.two_le; omega
  have h1 := near_prod (p := p) (V := psr E) ev_mem_psr (range j) fun _ _ => near_xE_mul (p := p) hu
  rw [prod_const, prod_const, card_range] at h1
  have h2 := (h1.C_mul ev_mem_psr ((2 * j).factorial * invF p j * ρ ^ j)).mono xE_mem_psr
    (show h + 1 - j ≤ p - 1 by omega)
  convert h2 using 1
  · rfl
  rw [momF_two_mul, dpOne_eq]
  push_cast
  rw [coe_invF (by omega), mul_pow]
  ring

/-- **The formal side**, integrality. -/
theorem formal_mem (ρ : ℚ) {k : ℕ} {f : ℚ[X]} (hf : f.natDegree ≤ k) :
    xE E ^ (k / 2) * lin (momF u ρ) f ∈ psr E := by
  rw [lin_eq _ (Nat.lt_succ_of_le hf), sum_range_even
    (fun l => algebraMap ℚ E (f.coeff l) * momF u ρ l)
    (fun l hl => by simp only [momF_odd u ρ l hl, mul_zero]), mul_sum]
  refine Subring.sum_mem _ fun j hj => ?_
  have hj := mem_range.1 hj
  have e : xE E ^ (k / 2) * (algebraMap ℚ E (f.coeff (2 * j)) * momF u ρ (2 * j)) =
      algebraMap ℚ E (f.coeff (2 * j)) * xE E ^ (k / 2 - j) *
        (algebraMap ℚ E ((2 * j).factorial * dpOne ℚ j * ρ ^ j) * (xE E * u) ^ j) := by
    rw [momF, if_pos (even_two_mul j), Nat.mul_div_cancel_left j two_pos, mul_pow]
    conv_lhs => rw [show k / 2 = k / 2 - j + j by omega, pow_add]
    ring
  rw [e]
  exact Subring.mul_mem _ (Subring.mul_mem _ (algebraMap_mem_psr _)
    (Subring.pow_mem _ xE_mem_psr _)) (Subring.mul_mem _ (algebraMap_mem_psr _)
      (Subring.pow_mem _ (xE_mul_mem hu) _))

/-- **The formal side**, for the binomial polynomials. -/
theorem formal_near {h : ℕ} (hh : p = 2 * h + 1) (ρ v : ratAt p) {k : ℕ} (hk : k ≤ p) :
    Near (psr E) (xE E) (h + 1 - k / 2) (cmp h ρ v k)
      (xE E ^ (k / 2) * lin (momF u ρ) (binP k v)) := by
  rcases hk.lt_or_eq with hk | rfl
  · rw [cmp, if_pos hk]
    have h1 := near_lin (V := psr E) ev_mem_psr (momF_odd u ρ)
      (fun j hj => near_momF hu hh ρ hj) (k := k) (by omega) (natDegree_binO_le k v)
    rwa [map_binO hk] at h1
  · rw [cmp, if_neg (lt_irrefl _), show k / 2 = h by omega, show h + 1 - h = 1 by omega]
    have h1 := (near_momF hu hh ρ le_rfl).C_mul ev_mem_psr (-(v + h) * invF k (2 * h))
    rw [show h + 1 - h = 1 by omega, ← coeff_binP_prime hh v] at h1
    -- split off the top term
    have hsplit : binP k v = (binP k v - C ((binP k v).coeff (2 * h)) * X ^ (2 * h)) +
        C ((binP k v).coeff (2 * h)) * X ^ (2 * h) := by ring
    set g := binP k v - C ((binP k v).coeff (2 * h)) * X ^ (2 * h) with hg
    have hgd : g.natDegree ≤ k := (natDegree_sub_le _ _).trans (max_le (natDegree_binP_le _ _)
      ((natDegree_C_mul_X_pow_le _ _).trans (by omega)))
    have hg0 : g.coeff (2 * h) = 0 := by rw [hg]; simp
    have hlX : lin (momF u (ρ : ℚ)) (X ^ (2 * h)) = momF u ρ (2 * h) := by
      rw [lin, ← monomial_one_right_eq_X_pow, sum_monomial_index _ _ (by simp)]; simp
    have hlow : ∃ d ∈ psr E, xE E ^ h * lin (momF u ρ) g = xE E ^ 1 * d := by
      refine ⟨∑ j ∈ range h, algebraMap ℚ E (g.coeff (2 * j)) * xE E ^ (h - 1 - j) *
        (algebraMap ℚ E ((2 * j).factorial * dpOne ℚ j * (ρ : ℚ) ^ j) * (xE E * u) ^ j),
        Subring.sum_mem _ fun j _ => ?_, ?_⟩
      · exact Subring.mul_mem _ (Subring.mul_mem _ (algebraMap_mem_psr _)
          (Subring.pow_mem _ xE_mem_psr _)) (Subring.mul_mem _ (algebraMap_mem_psr _)
            (Subring.pow_mem _ (xE_mul_mem hu) _))
      · rw [lin_eq _ (Nat.lt_succ_of_le hgd), sum_range_even
          (fun l => algebraMap ℚ E (g.coeff l) * momF u ρ l)
          (fun l hl => by simp only [momF_odd u _ l hl, mul_zero]), show k / 2 = h by omega,
          sum_range_succ, hg0, map_zero, zero_mul, add_zero, mul_sum, mul_sum]
        refine sum_congr rfl fun j hj => ?_
        have hj := mem_range.1 hj
        rw [momF, if_pos (even_two_mul j), Nat.mul_div_cancel_left j two_pos, mul_pow]
        conv_lhs => rw [show h = 1 + (h - 1 - j) + j by omega, pow_add, pow_add]
        ring
    obtain ⟨d, hd, e⟩ := hlow
    obtain ⟨d', hd', e'⟩ := h1
    refine ⟨d + d', Subring.add_mem _ hd hd', ?_⟩
    rw [hsplit, lin_add, lin_C_mul, hlX]
    linear_combination e + e'

end MathlibExt.GaussianComparison
