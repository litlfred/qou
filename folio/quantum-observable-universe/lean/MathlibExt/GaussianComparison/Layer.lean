/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import MathlibExt.GaussianComparison.FormalSide
import MathlibExt.GaussianComparison.BinomialExpansion

/-!
# The comparison for one order of the expansion

For a polynomial in several variables with `p`-integral values, and with the degree bound of the
coloured Jones polynomial, the product of the Gauss sums and the product of the formal Gaussian
integrals are congruent to one polynomial, up to order `h + 1` for `p = 2 h + 1`.
-/

set_option autoImplicit false

namespace MathlibExt.GaussianComparison

open Finset Polynomial

variable {p : ℕ} [hp : Fact p.Prime]
variable {ι : Type*} [Fintype ι]

/-- The polynomial to which `t ^ n` times a product of moments of binomial polynomials is
congruent. -/
noncomputable def cmpProd (h n : ℕ) (g : ι → ℕ → (ratAt p)[X]) (k : ι → ℕ) : (ratAt p)[X] :=
  if n - ∑ j, k j / 2 < h + 1 then X ^ (n - ∑ j, k j / 2) * ∏ j, g j (k j) else 0

theorem near_term {E : Type*} [CommRing E] [Algebra ℚ E] {V : Subring E} {t : E}
    (hV : ∀ f, ev p t f ∈ V) {h : ℕ} (hh : p = 2 * h + 1) {g : ι → ℕ → (ratAt p)[X]}
    {w : ι → ℕ → E}
    (hn : ∀ j, ∀ k ≤ p, Near V t (h + 1 - k / 2) (g j k) (t ^ (k / 2) * w j k))
    (hm : ∀ j k, h ≤ k / 2 → t ^ (k / 2) * w j k ∈ V) {n : ℕ} {k : ι → ℕ}
    (hsum : ∑ j, k j / 2 ≤ n) (hk : ∀ i, k i / 2 + ∑ j, k j / 2 ≤ n) :
    Near V t (h + 1) (cmpProd h n g k) (t ^ n * ∏ j, w j (k j)) := by
  have ht : t ∈ V := by simpa using hV X
  have e : t ^ n * ∏ j, w j (k j) =
      t ^ (n - ∑ j, k j / 2) * ∏ j, (t ^ (k j / 2) * w j (k j)) := by
    rw [prod_mul_distrib, prod_pow_eq_pow_sum, ← mul_assoc, ← pow_add, Nat.sub_add_cancel hsum]
  rw [e, cmpProd]
  split_ifs with hlt
  · have h1 : Near V t (h + 1 - (n - ∑ j, k j / 2)) (∏ j, g j (k j))
        (∏ j, (t ^ (k j / 2) * w j (k j))) := by
      refine near_prod hV _ fun j _ => ?_
      have := hk j
      exact (hn j (k j) (by omega)).mono ht (by omega)
    have h2 := h1.shift (n - ∑ j, k j / 2)
    rwa [show n - ∑ j, k j / 2 + (h + 1 - (n - ∑ j, k j / 2)) = h + 1 by omega] at h2
  · refine near_zero (d := t ^ (n - ∑ j, k j / 2 - (h + 1)) * ∏ j, (t ^ (k j / 2) * w j (k j)))
      (V.mul_mem (V.pow_mem ht _) (V.prod_mem fun j _ => ?_)) ?_
    · by_cases h1 : h ≤ k j / 2
      · exact hm j (k j) h1
      · exact (hn j (k j) (by omega)).mem hV
    · rw [← mul_assoc, ← pow_add, Nat.add_sub_cancel' (not_lt.1 hlt)]

variable [DecidableEq ι]

/-- One order of the expansion: with a common polynomial, the formal and the arithmetic
functionals of an integer-valued polynomial are congruent to it. -/
theorem exists_near_layer {E E' : Type*} [CommRing E] [Algebra ℚ E] [CommRing E'] [Algebra ℚ E']
    {V : Subring E} {t : E} {V' : Subring E'} {t' : E'} (hV : ∀ f, ev p t f ∈ V)
    (hV' : ∀ f, ev p t' f ∈ V') {h : ℕ} (hh : p = 2 * h + 1) {g : ι → ℕ → (ratAt p)[X]}
    (L : ι → ℚ[X] →ₗ[ℚ] E) (L' : ι → ℚ[X] →ₗ[ℚ] E')
    (hn : ∀ j, ∀ k ≤ p, Near V t (h + 1 - k / 2) (g j k) (t ^ (k / 2) * L j (binP k 0)))
    (hm : ∀ j k, h ≤ k / 2 → t ^ (k / 2) * L j (binP k 0) ∈ V)
    (hn' : ∀ j, ∀ k ≤ p, Near V' t' (h + 1 - k / 2) (g j k) (t' ^ (k / 2) * L' j (binP k 0)))
    (hm' : ∀ j k, h ≤ k / 2 → t' ^ (k / 2) * L' j (binP k 0) ∈ V')
    {n : ℕ} (S : Finset (ι → ℕ)) (a : (ι → ℕ) → ℚ)
    (hint : ∀ b : ι → ℕ, ∑ m ∈ S, a m * ∏ j, (2 * (b j : ℚ) + 1) ^ (2 * m j + 1) ∈ ratAt p)
    (hsum : ∀ m ∈ S, a m ≠ 0 → ∑ j, m j ≤ n)
    (hsupp : ∀ m ∈ S, a m ≠ 0 → ∀ i, m i + ∑ j, m j ≤ n) :
    ∃ G : (ratAt p)[X],
      Near V t (h + 1) G
        (t ^ n * ∑ m ∈ S, algebraMap ℚ E (a m) * ∏ j, L j ((2 * X + 1) ^ (2 * m j + 1))) ∧
      Near V' t' (h + 1) G
        (t' ^ n * ∑ m ∈ S, algebraMap ℚ E' (a m) * ∏ j, L' j ((2 * X + 1) ^ (2 * m j + 1))) := by
  have hinj : Set.InjOn (fun (m : ι → ℕ) j => 2 * m j + 1) (S : Set (ι → ℕ)) := by
    intro m _ m' _ he
    funext j
    have := congrFun he j
    simp only at this
    omega
  let S' := S.image fun (m : ι → ℕ) j => 2 * m j + 1
  let a' : (ι → ℕ) → ℚ := fun e => a fun j => e j / 2
  have ha' : ∀ m : ι → ℕ, a' (fun j => 2 * m j + 1) = a m := fun m => by
    simp only [a']; congr 1; funext j; omega
  obtain ⟨T, c, hT, h1, h2⟩ := exists_binomial_expansion (p := p) S' a' (fun b => by
    have := hint b
    rw [sum_image hinj]
    simpa only [ha'] using this) L L'
  rw [sum_image hinj, ] at h1 h2
  simp only [ha'] at h1 h2
  have hks : ∀ k ∈ T, c k ≠ 0 → ∑ j, k j / 2 ≤ n ∧ ∀ i, k i / 2 + ∑ j, k j / 2 ≤ n := by
    intro k hk hc
    obtain ⟨e, he, hae, hle⟩ := hT k hk hc
    obtain ⟨m, hmS, rfl⟩ := mem_image.1 he
    rw [ha'] at hae
    have hj : ∀ j, k j / 2 ≤ m j := fun j => by have := hle j; simp only at this; omega
    have hs : ∑ j, k j / 2 ≤ ∑ j, m j := sum_le_sum fun j _ => hj j
    exact ⟨hs.trans (hsum m hmS hae), fun i => (add_le_add (hj i) hs).trans (hsupp m hmS hae i)⟩
  refine ⟨∑ k ∈ T, C (c k) * cmpProd h n g k, ?_, ?_⟩
  · rw [h1, mul_sum]
    refine near_sum _ fun k hk => ?_
    by_cases hc : c k = 0
    · rw [hc]; simpa using near_self (V := V) (t := t) (p := p) (h + 1) 0
    · have := (near_term hV hh hn hm (hks k hk hc).1 (hks k hk hc).2).C_mul hV (c k)
      convert this using 1; ring
  · rw [h2, mul_sum]
    refine near_sum _ fun k hk => ?_
    by_cases hc : c k = 0
    · rw [hc]; simpa using near_self (V := V') (t := t') (p := p) (h + 1) 0
    · have := (near_term hV' hh hn' hm' (hks k hk hc).1 (hks k hk hc).2).C_mul hV' (c k)
      convert this using 1; ring

end MathlibExt.GaussianComparison
