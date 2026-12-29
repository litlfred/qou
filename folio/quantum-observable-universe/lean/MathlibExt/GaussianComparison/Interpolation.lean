/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import MathlibExt.GaussianComparison.CyclotomicDisk
import Mathlib.LinearAlgebra.Lagrange

/-!
# Coefficients from values

The coefficients of a polynomial of degree less than `p` are combinations of its values at
`0, 1, …, p - 1` with `p`-integral coefficients.
-/

set_option autoImplicit false

namespace MathlibExt.GaussianComparison

open Finset Polynomial

variable {p : ℕ} [hp : Fact p.Prime]

/-- The coefficients of the Lagrange basis polynomials for the nodes `0, …, p - 1` have
denominators prime to `p`. -/
theorem coeff_basis_mem {n : ℕ} (hn : n < p) (l : ℕ) :
    (Lagrange.basis (range p) (fun i : ℕ => (i : ℚ)) n).coeff l ∈ ratAt p := by
  suffices h : Lagrange.basis (range p) (fun i : ℕ => (i : ℚ)) n ∈
      (mapRingHom (ratAt p).subtype).range by
    obtain ⟨g, hg⟩ := h
    rw [← hg, coe_mapRingHom, coeff_map]
    exact (g.coeff l).2
  rw [Lagrange.basis]
  refine Subring.prod_mem _ fun m hm => ?_
  obtain ⟨hmn, hm⟩ := mem_erase.1 hm
  have hm := mem_range.1 hm
  have h1 : ((n : ℚ) - m)⁻¹ ∈ ratAt p := by
    have := inv_intCast_mem (p := p) (n := (n : ℤ) - m) (by
      intro hd
      have := Int.eq_zero_of_abs_lt_dvd hd (by rw [abs_lt]; omega)
      omega)
    push_cast at this
    exact this
  rw [Lagrange.basisDivisor]
  refine Subring.mul_mem _ ⟨C ⟨_, h1⟩, by simp⟩
    (Subring.sub_mem _ ⟨X, by simp⟩ ⟨C (m : ratAt p), ?_⟩)
  simp

variable {R : Type*} [CommRing R] [Algebra ℚ R]

/-- If the values at `0, …, p - 1` of a polynomial of degree below `p` lie in an additive group
closed under `p`-integral scalars, so do its coefficients. -/
theorem coeff_mem_of_values (S : AddSubgroup R)
    (hS : ∀ r ∈ ratAt p, ∀ x ∈ S, algebraMap ℚ R r * x ∈ S) {a : ℕ → R}
    (h : ∀ n < p, ∑ l ∈ range p, (n : R) ^ l * a l ∈ S) {l : ℕ} (hl : l < p) : a l ∈ S := by
  have key : ∀ l' < p, ∑ n ∈ range p,
      (Lagrange.basis (range p) (fun i : ℕ => (i : ℚ)) n).coeff l * (n : ℚ) ^ l' =
        if l = l' then 1 else 0 := by
    intro l' hl'
    have h1 := Lagrange.eq_interpolate (s := range p) (v := fun i : ℕ => (i : ℚ))
      (f := (X : ℚ[X]) ^ l') (fun _ _ _ _ h => Nat.cast_injective h)
      (by rw [degree_X_pow, card_range]; exact_mod_cast hl')
    have h2 := congrArg (fun f => coeff f l) h1
    simp only [Lagrange.interpolate_apply, finset_sum_coeff, coeff_C_mul, eval_pow, eval_X,
      coeff_X_pow] at h2
    rw [h2]
    exact sum_congr rfl fun _ _ => mul_comm _ _
  have e : a l = ∑ n ∈ range p, algebraMap ℚ R
      ((Lagrange.basis (range p) (fun i : ℕ => (i : ℚ)) n).coeff l) *
        ∑ l' ∈ range p, (n : R) ^ l' * a l' := by
    simp_rw [mul_sum]
    rw [sum_comm]
    have : ∀ l' ∈ range p, ∑ n ∈ range p, algebraMap ℚ R
        ((Lagrange.basis (range p) (fun i : ℕ => (i : ℚ)) n).coeff l) * ((n : R) ^ l' * a l') =
          (if l = l' then 1 else 0) * a l' := by
      intro l' hl'
      have := congrArg (algebraMap ℚ R) (key l' (mem_range.1 hl'))
      rw [map_sum] at this
      simp only [map_mul, map_pow, map_natCast] at this
      rw [apply_ite (algebraMap ℚ R), map_one, map_zero] at this
      rw [← this, sum_mul]
      exact sum_congr rfl fun _ _ => by ring
    rw [sum_congr rfl this]
    simp [hl]
  rw [e]
  exact S.sum_mem fun n hn => hS _ (coeff_basis_mem (mem_range.1 hn) l) _ (h n (mem_range.1 hn))

end MathlibExt.GaussianComparison
