/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Topology.Algebra.InfiniteSum.Real

/-!
# Products over finite subsets of a summable family

For a summable family `a : ι → ℝ` of nonnegative numbers, the family of products
`S ↦ ∏_{j ∈ S} aⱼ`, indexed by all finite subsets `S` of `ι`, is summable, and its sum is at most
`exp (∑ᵢ aᵢ)` (`summable_prod_finset`).

Any finite set of subsets lies in the power set of their union `U`, and
`∑_{S ⊆ U} ∏_{j ∈ S} aⱼ = ∏_{j ∈ U} (1 + aⱼ) ≤ ∏_{j ∈ U} exp aⱼ = exp (∑_{j ∈ U} aⱼ)`. Bounded
partial sums of nonnegative terms give summability. This is the convergence of the Fredholm series
once Hadamard's inequality bounds each principal minor by a product over its columns.

Archimedean step: T3 summable_prod_finset

No `sorry`, no axiom, no empirical input.
-/

open Finset

namespace MathlibExt

theorem summable_prod_finset {ι : Type*} [DecidableEq ι] {a : ι → ℝ} (ha : ∀ i, 0 ≤ a i) (hs : Summable a) :
    Summable (fun S : Finset ι => ∏ j ∈ S, a j) ∧
      ∑' S : Finset ι, ∏ j ∈ S, a j ≤ Real.exp (∑' i, a i) := by
  have hb : ∀ F : Finset (Finset ι), ∑ S ∈ F, ∏ j ∈ S, a j ≤ Real.exp (∑' i, a i) := by
    intro F
    set U := F.biUnion id
    calc ∑ S ∈ F, ∏ j ∈ S, a j ≤ ∑ S ∈ U.powerset, ∏ j ∈ S, a j := by
          refine sum_le_sum_of_subset_of_nonneg (fun S hS => ?_)
            (fun S _ _ => prod_nonneg fun j _ => ha j)
          exact mem_powerset.mpr (subset_biUnion_of_mem id hS)
      _ = ∏ j ∈ U, (1 + a j) := (prod_one_add U).symm
      _ ≤ ∏ j ∈ U, Real.exp (a j) :=
          prod_le_prod₀ (fun j _ => by linarith [ha j]) fun j _ => by
            linarith [Real.add_one_le_exp (a j)]
      _ = Real.exp (∑ j ∈ U, a j) := (Real.exp_sum U a).symm
      _ ≤ Real.exp (∑' i, a i) := Real.exp_le_exp.mpr (hs.sum_le_tsum U fun i _ => ha i)
  have hsum : Summable (fun S : Finset ι => ∏ j ∈ S, a j) :=
    summable_of_sum_le (fun S => prod_nonneg fun j _ => ha j) hb
  exact ⟨hsum, hsum.tsum_le_of_sum_le hb⟩

end MathlibExt
