/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import BraidKnotOctonion.PlancherelContentMoments
import BraidKnotOctonion.FrobeniusCharacterRatio

/-!
# The character ratio of a transposition is a content sum

For `μ ⊢ n` with `n ≥ 2`, `n (n − 1) χ^μ(12)/d_μ = 2 C(μ)` over `ℂ`: the sum of all transpositions
acts on the Specht module by the content sum `C(μ)`, and all transpositions have the same trace
(Frobenius 1900). In particular the ratio is a rational number.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.PlancherelContentMoments

open Equiv Finset Module QOU.Mathlib
open QOU.BraidKnot.Specht QOU.BraidKnot.SpechtClassification QOU.BraidKnot.GelfandZetlinTrace
open QOU.BraidKnot.JucysMurphy (jucysMurphy cellContent)
open MathlibExt.CharacterSecondMoment (nchar)

/-- **Frobenius' formula** for the normalised character of a transposition. -/
theorem nchar_swap {n : ℕ} (μ : PartitionIndex n) {a b : Fin n} (hab : a ≠ b) :
    (n : ℂ) * (n - 1) * nchar (spechtRepAt (k := ℂ) μ.2) (swap a b) = 2 * contentSum μ.1 := by
  set ρ := spechtRepAt (k := ℂ) μ.2
  have hd : (finrank ℂ (SpechtSubmodule (k := ℂ) μ.1) : ℂ) ≠ 0 := finrank_specht_ne_zero μ.1
  have ht : ∀ i j : Fin n, i ≠ j →
      LinearMap.trace ℂ _ (ρ (swap i j)) = LinearMap.trace ℂ _ (ρ (swap a b)) := fun i j hij => by
    obtain ⟨g, hg⟩ := isConj_iff.1 (Perm.isConj_swap hab hij)
    have e : ρ (swap i j) = ρ (g * swap a b) * ρ g⁻¹ := by rw [← map_mul, hg]
    rw [e, LinearMap.trace_mul_comm, ← map_mul, inv_mul_cancel_left]
  have h2 : LinearMap.trace ℂ _ (ρ.asAlgebraHom (∑ s, jucysMurphy n s)) =
      (contentSum μ.1 : ℂ) * finrank ℂ (SpechtSubmodule (k := ℂ) μ.1) := by
    have e : ρ.asAlgebraHom (∑ s, jucysMurphy n s) = (contentSum μ.1 : ℂ) • 1 :=
      LinearMap.ext fun v => sum_jucysMurphy_acts μ.2 v
    rw [e, map_smul, LinearMap.trace_one, smul_eq_mul]
  have h3 : LinearMap.trace ℂ _ (ρ.asAlgebraHom (∑ s, jucysMurphy n s)) =
      (∑ s : Fin n, (#(univ.filter fun j : Fin n => j.val < s.val) : ℂ)) *
        LinearMap.trace ℂ _ (ρ (swap a b)) := by
    rw [map_sum, map_sum, sum_mul]
    refine sum_congr rfl fun s _ => ?_
    rw [jucysMurphy, map_sum, map_sum, ← nsmul_eq_mul, ← sum_const]
    refine sum_congr rfl fun j hj => ?_
    rw [Representation.asAlgebraHom_single, one_smul]
    exact ht _ _ fun e => absurd (mem_filter.1 hj).2 (by rw [e]; exact lt_irrefl _)
  have h4 : 2 * ∑ s : Fin n, (#(univ.filter fun j : Fin n => j.val < s.val) : ℂ) = n * (n - 1) := by
    have := congrArg (Rat.cast : ℚ → ℂ) (FrobeniusCharacterRatio.two_mul_sum_card n)
    push_cast at this
    exact this
  rw [nchar, ← h4, mul_div_assoc', div_eq_iff hd, mul_assoc, ← h3, h2, mul_assoc]

end QOU.BraidKnot.PlancherelContentMoments
