/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.RingTheory.Idempotents


/-!
# Confinement as block structure

Pure ring theory (Mathlib only, any `Ring R`, no `ℝ`, no empirical input). Bean `qou-brng`.

Each nucleon's word lives in its own copy of `H₃` (generators inside the nucleon), and words of
different nucleons commute. Each copy carries its central block idempotents (`p₃`, `p₂₁`, `p₁₁₁`,
`HeckeMixedBlockWeight`). This file proves the algebra that turns that confinement into block
structure:

* `completeOrthogonalIdempotents_mul`, `completeOrthogonalIdempotents_blockIdem`: one block per
  nucleon, multiplied together, gives a complete orthogonal family of `|blocks|^A` idempotents.
* `eq_sum_blocks`: an element commuting with a complete orthogonal family is block diagonal,
  `x = Σ eᵢ x eᵢ`. `commute_blockIdem`: a confined element commutes with every product block.
* `trace_mul_eq_sum_blocks`: for a cyclic functional `τ`, `τ(x K) = Σᵢ τ((eᵢ x eᵢ)(eᵢ K eᵢ))`.
  Only the diagonal blocks of a bond word `K` contribute to the trace against a confined `x`.

In the Gelfand–Tsetlin (seminormal) basis only the first nucleon's blocks are coordinate
blocks; the others appear as blocks after the change to the nucleon-adapted basis. That basis
change is not formalised here.
-/

set_option autoImplicit false

namespace QOU.Nuclear.ConfinementBlockDecomposition

open Finset

variable {R : Type*} [Ring R] {I J : Type*} [Fintype I] [Fintype J]

/-- **Product of commuting block families.** If `e` and `f` are complete orthogonal idempotent
families whose members commute, the products `e i * f j` are again complete orthogonal. -/
theorem completeOrthogonalIdempotents_mul {e : I → R} {f : J → R}
    (he : CompleteOrthogonalIdempotents e) (hf : CompleteOrthogonalIdempotents f)
    (hc : ∀ i j, Commute (e i) (f j)) :
    CompleteOrthogonalIdempotents (fun p : I × J => e p.1 * f p.2) := by
  refine ⟨⟨fun p => ?_, fun p q hpq => ?_⟩, ?_⟩
  · show e p.1 * f p.2 * (e p.1 * f p.2) = e p.1 * f p.2
    rw [mul_assoc, ← mul_assoc (f p.2), ← (hc p.1 p.2).eq, mul_assoc, (hf.idem p.2).eq,
      ← mul_assoc, (he.idem p.1).eq]
  · show e p.1 * f p.2 * (e q.1 * f q.2) = 0
    by_cases h1 : p.1 = q.1
    · have h2 : p.2 ≠ q.2 := fun h => hpq (Prod.ext h1 h)
      rw [mul_assoc, ← mul_assoc (f p.2), ← (hc q.1 p.2).eq, mul_assoc, hf.ortho h2]
      simp
    · rw [mul_assoc, ← mul_assoc (f p.2), ← (hc q.1 p.2).eq, mul_assoc, ← mul_assoc (e p.1),
        he.ortho h1]
      simp
  · rw [Fintype.sum_prod_type]
    simp_rw [← Finset.mul_sum]
    rw [hf.complete]
    simp_rw [mul_one]
    exact he.complete

/-- **Confinement gives block-diagonal form.** An element commuting with every member of a
complete orthogonal family is the sum of its diagonal blocks `eᵢ x eᵢ`. -/
theorem eq_sum_blocks {e : I → R} (he : CompleteOrthogonalIdempotents e) {x : R}
    (hx : ∀ i, Commute x (e i)) : x = ∑ i, e i * x * e i := by
  have h : ∀ i, e i * x * e i = e i * x := fun i => by
    rw [mul_assoc, (hx i).eq, ← mul_assoc, (he.idem i).eq]
  simp_rw [h, ← Finset.sum_mul, he.complete, one_mul]

/-- **The trace sees only diagonal blocks of the bond.** For a cyclic additive functional `τ`
and `x` commuting with the family, `τ(x K) = Σᵢ τ((eᵢ x eᵢ)(eᵢ K eᵢ))`. Off-diagonal blocks of
`K` never contribute. -/
theorem trace_mul_eq_sum_blocks {S : Type*} [AddCommMonoid S] (τ : R →+ S)
    (hτ : ∀ a b, τ (a * b) = τ (b * a)) {e : I → R} (he : CompleteOrthogonalIdempotents e)
    {x : R} (hx : ∀ i, Commute x (e i)) (K : R) :
    τ (x * K) = ∑ i, τ ((e i * x * e i) * (e i * K * e i)) := by
  conv_lhs => rw [eq_sum_blocks he hx, Finset.sum_mul, map_sum]
  refine Finset.sum_congr rfl (fun i _ => ?_)
  have hidem := (he.idem i).eq
  calc τ (e i * x * e i * K) = τ (e i * (e i * x * e i * K)) := by
        rw [← mul_assoc, ← mul_assoc, ← mul_assoc, hidem]
    _ = τ (e i * x * e i * K * e i) := by rw [hτ, mul_assoc (e i * x * e i)]
    _ = τ ((e i * x * e i) * (e i * K * e i)) := by
        congr 1
        rw [show e i * x * e i * (e i * K * e i) = e i * x * (e i * e i) * K * e i by simp only [mul_assoc],
          hidem]

/-- Block idempotent of a choice `c` of one block per nucleon: `e₀(c₀) e₁(c₁) ⋯`. -/
def blockIdem {A : ℕ} (e : Fin A → I → R) (c : Fin A → I) : R :=
  (List.ofFn (fun a => e a (c a))).prod

/-- **Confinement blocks for `A` nucleons.** If each nucleon `a` carries a complete orthogonal
family `e a` and members of different nucleons commute, the products over one choice per nucleon
form a complete orthogonal family indexed by `Fin A → I`. -/
theorem completeOrthogonalIdempotents_blockIdem [DecidableEq I] :
    ∀ {A : ℕ} (e : Fin A → I → R), (∀ a, CompleteOrthogonalIdempotents (e a)) →
      (∀ a b, a ≠ b → ∀ i j, Commute (e a i) (e b j)) →
      CompleteOrthogonalIdempotents (blockIdem e)
  | 0, e, _, _ => by
    rw [CompleteOrthogonalIdempotents.unique_iff]
    simp [blockIdem]
  | A + 1, e, he, hc => by
    have ih := completeOrthogonalIdempotents_blockIdem (fun a : Fin A => e a.succ)
      (fun a => he a.succ) (fun a b hab => hc a.succ b.succ (fun h => hab (Fin.succ_injective _ h)))
    have hcomm : ∀ i (c : Fin A → I), Commute (e 0 i) (blockIdem (fun a : Fin A => e a.succ) c) := by
      intro i c
      refine Commute.list_prod_right _ _ (fun y hy => ?_)
      obtain ⟨a, rfl⟩ := List.mem_ofFn.mp hy
      exact hc 0 a.succ (Fin.succ_ne_zero a).symm _ _
    have hprod := completeOrthogonalIdempotents_mul (he 0) ih hcomm
    rw [← CompleteOrthogonalIdempotents.equiv (Fin.consEquiv (fun _ => I))]
    convert hprod using 1
    funext p
    simp [blockIdem, List.ofFn_succ, Fin.consEquiv]

omit [Fintype I] in
/-- A confined element (one commuting with every nucleon's blocks) commutes with every block
idempotent, so `eq_sum_blocks` and `trace_mul_eq_sum_blocks` apply to it. -/
theorem commute_blockIdem {A : ℕ} {e : Fin A → I → R} {x : R} (hx : ∀ a i, Commute x (e a i))
    (c : Fin A → I) : Commute x (blockIdem e c) := by
  refine Commute.list_prod_right _ _ (fun y hy => ?_)
  obtain ⟨a, rfl⟩ := List.mem_ofFn.mp hy
  exact hx a (c a)

end QOU.Nuclear.ConfinementBlockDecomposition
