/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.RingTheory.MvPolynomial.WeightedHomogeneous
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Algebra.Order.Antidiag.Finsupp
import Mathlib.Data.Set.Card

/-!
# Hilbert series of a weighted polynomial ring as a product of geometric series

Tier A (`MathlibExt`) staging file; no `QOU.*` import and no physical input.

For a finite family of generators with degrees `deg i`, the number of monomials of degree `n`
is the `n`-th coefficient of `∏ i, 1 / (1 - t ^ deg i)`, written here as the product of the series
`∑_{m divisible by deg i} t^m`, which needs no division and no positivity of degrees.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.HilbertSeries

open PowerSeries Finset

variable {σ : Type*} [Fintype σ] [DecidableEq σ]

/-- The series `∑_{deg ∣ m} t^m`, i.e. `1 / (1 - t ^ deg)` for `deg > 0`. -/
noncomputable def geomSeries (e : ℕ) : PowerSeries ℕ :=
  PowerSeries.mk fun m => if e ∣ m then 1 else 0

/-- Monomials of weighted degree `n` are counted by the coefficient of the product of geometric
series (degrees must be positive so that the exponent vector is determined by its scaled form). -/
theorem ncard_weight_eq_coeff_prod (deg : σ → ℕ) (hdeg : ∀ i, 0 < deg i) (n : ℕ) :
    Set.ncard {d : σ →₀ ℕ | Finsupp.weight deg d = n} =
      coeff n (∏ i, geomSeries (deg i)) := by
  rw [PowerSeries.coeff_prod]
  have hL : ∑ l ∈ finsuppAntidiag (Finset.univ : Finset σ) n,
      ∏ i, coeff (l i) (geomSeries (deg i)) =
      ((finsuppAntidiag (Finset.univ : Finset σ) n).filter (fun l => ∀ i, deg i ∣ l i)).card := by
    rw [Finset.card_filter]
    refine Finset.sum_congr rfl fun l _ => ?_
    simp only [geomSeries, coeff_mk]
    rw [Finset.prod_boole]
    simp
  rw [hL, ← Set.ncard_coe_finset]
  have hw : ∀ d : σ →₀ ℕ, Finsupp.weight deg d = ∑ i, d i * deg i := by
    intro d
    rw [Finsupp.weight_apply, Finsupp.sum_fintype _ _ (by simp)]
    simp
  refine Set.ncard_congr (fun d _ => Finsupp.equivFunOnFinite.symm (fun i => d i * deg i)) ?_ ?_ ?_
  · intro d hd
    simp only [Set.mem_setOf_eq, hw] at hd
    simp only [Finset.coe_filter, Set.mem_setOf_eq, mem_finsuppAntidiag]
    refine ⟨⟨?_, by intro i _; simp⟩, fun i => ?_⟩
    · simpa [Finsupp.sum_fintype] using hd
    · simp
  · intro a b _ _ h
    ext i
    have := congrArg (fun f => f i) h
    simp only [Finsupp.equivFunOnFinite_symm_apply_toFun] at this
    exact Nat.eq_of_mul_eq_mul_right (hdeg i) this
  · intro l hl
    simp only [Finset.coe_filter, Set.mem_setOf_eq, mem_finsuppAntidiag] at hl
    obtain ⟨⟨hs, _⟩, hdv⟩ := hl
    refine ⟨Finsupp.equivFunOnFinite.symm (fun i => l i / deg i), ?_, ?_⟩
    · simp only [Set.mem_setOf_eq, hw]
      rw [← hs]
      refine Finset.sum_congr rfl fun i _ => ?_
      simp [Nat.div_mul_cancel (hdv i)]
    · ext i
      simp [Nat.div_mul_cancel (hdv i)]

end QOU.MathlibExt.HilbertSeries
