/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.OrbitChains
import Mathlib.Algebra.Algebra.Basic

/-!
# Change of coefficients for chains of tuples modulo a group

For an algebra `A` over a commutative ring `R`, the change of coefficients sends boundaries modulo the group `G` to boundaries
modulo `G`.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.OrbitChains

open Finsupp

variable (R : Type) [CommRing R] (A : Type) [CommRing A] [Algebra R A] {G X : Type} [Group G] [MulAction G X]

/-- The change of coefficients. -/
def baseChange (n : ℕ) : C R X n →ₗ[R] C A X n := linearCombination R fun s => single s 1

theorem baseChange_single {n : ℕ} (s : Fin n → X) (a : R) :
    baseChange R A n (single s a) = algebraMap R A a • single s 1 := by
  rw [baseChange, linearCombination_single, algebraMap_smul]

/-- **Boundaries go to boundaries.** -/
theorem baseChange_mem_bd {n : ℕ} {c : C R X n} (hc : c ∈ bd R G X n) : baseChange R A n c ∈ bd A G X n := by
  have h1 : ∀ s : Fin n → X, baseChange R A n (single s 1) = single s 1 := fun s => by
    rw [baseChange_single, map_one, one_smul]
  refine bd_le_comap (G := G) (baseChange R A n) ((bd A G X n).restrictScalars R) (fun s hs => ?_) (fun s g => ?_)
    (fun s π => ?_) (fun s => ?_) hc
  · rw [h1]; exact rel_le_bd _ (single_mem_rel hs)
  · rw [h1, h1]; exact rel_le_bd _ (smul_mem_rel s g)
  · rw [h1, h1]
    have := rel_le_bd (R := A) (G := G) _ (perm_mem_rel s π)
    rwa [← algebraMap_smul A ((Equiv.Perm.sign π : ℤ) : R), map_intCast]
  · have : baseChange R A n (dS R s) = dS A s := by
      rw [dS, dS, map_sum]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [map_smul, h1, ← algebraMap_smul A ((-1 : R) ^ (i : ℕ)), map_pow, map_neg, map_one]
    rw [this, ← d_single]
    exact d_mem_bd _

end MathlibExt.OrbitChains

end
