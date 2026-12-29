/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Module.Submodule.LinearMap
import Mathlib.Algebra.Polynomial.Module.AEval

/-!
# A vector as a sum of eigenvectors in a stable submodule

* `exists_eigenvector_sum`: let `T` be an endomorphism of a module over a commutative ring, and let
  `l` be a list of scalars whose differences are units. If `∏ (T - μ)`, over `μ` in `l`, kills
  a vector `a` of a `T`-stable submodule `W`, then `a` is a sum of eigenvectors in `W`, one for each
  `μ` in `l`. No basis and no field is needed.
-/

set_option autoImplicit false

namespace LinearMap

open Finset

section Ring

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- The product of `T - μ` over a list. -/
def killList (T : M →ₗ[R] M) : List R → M → M
  | [], a => a
  | μ :: l, a => killList T l (T a - μ • a)

/-- **A vector killed by a split separable polynomial of `T` is a sum of eigenvectors.** -/
theorem exists_eigenvector_sum (T : M →ₗ[R] M) (W : Submodule R M) (hW : ∀ x ∈ W, T x ∈ W)
    (l : List R) (hl : l.Pairwise fun μ ν => IsUnit (ν - μ)) {a : M} (ha : a ∈ W)
    (h : killList T l a = 0) : ∃ f : Fin l.length → M, a = ∑ i, f i ∧
      ∀ i, f i ∈ W ∧ T (f i) = l.get i • f i := by
  induction l generalizing a with
  | nil => exact ⟨fun _ => 0, by simpa [killList] using h, fun i => i.elim0⟩
  | cons μ l ih =>
    rw [List.pairwise_cons] at hl
    obtain ⟨g, hg, hgT⟩ := ih hl.2 (W.sub_mem (hW a ha) (W.smul_mem μ ha)) h
    have hu : ∀ i, ∃ u : R, u * (l.get i - μ) = 1 := fun i =>
      (hl.1 _ (List.get_mem l i)).exists_left_inv
    choose u hu using hu
    refine ⟨Fin.cons (a - ∑ i, u i • g i) fun i => u i • g i, ?_, ?_⟩
    · change a = ∑ i : Fin (l.length + 1), _
      rw [Fin.sum_univ_succ]
      simp
    · intro i
      refine Fin.cases ⟨W.sub_mem ha (W.sum_mem fun i _ => W.smul_mem _ (hgT i).1), ?_⟩
        (fun i => ⟨W.smul_mem _ (hgT i).1, ?_⟩) i
      · have h1 : ∀ i, T (u i • g i) = μ • (u i • g i) + g i := by
          intro i
          rw [map_smul, (hgT i).2, smul_smul, smul_smul]
          nth_rw 3 [← one_smul R (g i)]
          rw [← hu i, ← add_smul]
          congr 1; ring
        change T (a - ∑ i, u i • g i) = μ • (a - ∑ i, u i • g i)
        rw [map_sub, map_sum, sum_congr rfl fun i _ => h1 i, sum_add_distrib, ← hg, ← smul_sum,
          smul_sub]
        abel
      · change T (u i • g i) = l.get i • (u i • g i)
        rw [map_smul, (hgT i).2, smul_comm]

end Ring

end LinearMap
