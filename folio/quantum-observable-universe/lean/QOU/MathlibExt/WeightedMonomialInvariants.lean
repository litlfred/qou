/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.RingTheory.MvPolynomial.WeightedHomogeneous
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.LinearAlgebra.Finsupp.Supported
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.Data.Set.Finite.Basic

/-!
# Counting weight-zero monomials: the Hilbert-series coefficient of a torus-invariant ring

Tier A (`MathlibExt`) staging file; no `QOU.*` import and no physical input.

For a family of generators `σ` with weights `w : σ → M` in an additive commutative monoid `M`
(for a torus action, `M = ℕ × A` with the first component a degree and the second a charge),
the polynomial ring `R[σ]` is `M`-graded and the *invariants of the torus* are its weight-`(n, 0)`
pieces.  This file proves, over any nontrivial commutative ring `R`:

* `finrank_weightedHomogeneousSubmodule_eq_ncard`: the rank of the weight-`m` piece is the number of
  monomials of weight `m` whenever that number is finite (the coefficient of a Hilbert series);
* `finite_fiber_of_pos_degree`: finiteness of that set for a finite generator family whose degrees
  are positive;
* `finrank_eq_ncard_of_catalogue`: if a catalogue of exponent vectors is the full fibre, its size
  is the rank (the shape of a "catalogue is complete" statement, with completeness as a
  hypothesis).

Not built here: the graded character (Molien series) of a finite group and the Weyl integration
formula; Mathlib has only the ungraded `FDRep.average_char_eq_finrank_invariants`.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.WeightedMonomialInvariants

open MvPolynomial

variable {σ : Type*} {M : Type*} [AddCommMonoid M]

/-- Rank of the weight-`m` piece is the number of monomials of weight `m` (finite case). -/
theorem finrank_weightedHomogeneousSubmodule_eq_ncard
    (R : Type*) [CommRing R] [Nontrivial R] [StrongRankCondition R] (w : σ → M) (m : M)
    (hfin : {d : σ →₀ ℕ | Finsupp.weight w d = m}.Finite) :
    Module.finrank R (weightedHomogeneousSubmodule R w m) =
      {d : σ →₀ ℕ | Finsupp.weight w d = m}.ncard := by
  classical
  haveI : Fintype {d : σ →₀ ℕ | Finsupp.weight w d = m} := hfin.fintype
  rw [weightedHomogeneousSubmodule_eq_finsupp_supported]
  have h := (Finsupp.supportedEquivFinsupp (M := R) (R := R)
    {d : σ →₀ ℕ | Finsupp.weight w d = m}).finrank_eq
  refine h.trans ?_
  rw [Module.finrank_finsupp_self, Set.ncard_eq_toFinset_card', Set.toFinset_card]

/-- A catalogue of exponent vectors that is exactly the weight-`m` fibre has size the rank. -/
theorem finrank_eq_ncard_of_catalogue
    (R : Type*) [CommRing R] [Nontrivial R] [StrongRankCondition R] (w : σ → M) (m : M)
    (C : Set (σ →₀ ℕ)) (hC : C = {d | Finsupp.weight w d = m}) (hfin : C.Finite) :
    Module.finrank R (weightedHomogeneousSubmodule R w m) = C.ncard := by
  subst hC
  exact finrank_weightedHomogeneousSubmodule_eq_ncard R w m hfin

/-- With positive degrees in the first weight component, each fibre is finite. -/
theorem finite_fiber_of_pos_degree {A : Type*} [AddCommMonoid A] [Finite σ]
    (deg : σ → ℕ) (hdeg : ∀ i, 0 < deg i) (ch : σ → A) (n : ℕ) (a : A) :
    {d : σ →₀ ℕ | Finsupp.weight (fun i => ((deg i, ch i) : ℕ × A)) d = (n, a)}.Finite := by
  classical
  haveI := Fintype.ofFinite σ
  have hsub : {d : σ →₀ ℕ | Finsupp.weight (fun i => ((deg i, ch i) : ℕ × A)) d = (n, a)} ⊆
      (fun f : σ → ℕ => Finsupp.equivFunOnFinite.symm f) '' (Set.pi Set.univ fun _ => Set.Iic n) := by
    intro d hd
    refine ⟨d, ?_, by simp⟩
    intro i _
    have h1 : (Finsupp.weight (fun i => ((deg i, ch i) : ℕ × A)) d).1 = n := by rw [hd.out]
    have h2 : (Finsupp.weight (fun i => ((deg i, ch i) : ℕ × A)) d).1 = ∑ j ∈ d.support, d j * deg j := by
      simp [Finsupp.weight_apply, Finsupp.sum, Prod.fst_sum]
    by_cases hi : i ∈ d.support
    · have := Finset.single_le_sum (f := fun j => d j * deg j) (fun _ _ => Nat.zero_le _) hi
      have h3 : d i ≤ d i * deg i := Nat.le_mul_of_pos_right _ (hdeg i)
      simp only at this
      show d i ≤ n
      omega
    · have : d i = 0 := by simpa using hi
      show d i ≤ n
      omega
  exact ((Set.Finite.pi (fun _ => Set.finite_Iic n)).image _).subset hsub

/-- A conditional statement shape: a catalogue `C` of operators (exponent vectors) is the
gauge-invariant basis at weight `m`.  Completeness is a hypothesis carried by the class, never
asserted here. -/
class CatalogueIsInvariantBasis {σ : Type*} {M : Type*} [AddCommMonoid M]
    (w : σ → M) (m : M) (C : Set (σ →₀ ℕ)) : Prop where
  eq_fibre : C = {d | Finsupp.weight w d = m}

/-- Under the class, the catalogue size is the rank of the invariants. -/
theorem CatalogueIsInvariantBasis.finrank_eq {σ : Type*} {M : Type*} [AddCommMonoid M]
    (R : Type*) [CommRing R] [Nontrivial R] [StrongRankCondition R]
    {w : σ → M} {m : M} {C : Set (σ →₀ ℕ)} [h : CatalogueIsInvariantBasis w m C]
    (hfin : C.Finite) :
    Module.finrank R (weightedHomogeneousSubmodule R w m) = C.ncard :=
  finrank_eq_ncard_of_catalogue R w m C h.eq_fibre hfin

/-- Toy check (pure combinatorics): two degree-one generators of charge `+1`, `-1` give exactly one
neutral monomial in degree two, namely the product of the two generators. -/
theorem toy_neutral_degree_two :
    {d : Fin 2 →₀ ℕ | Finsupp.weight (fun i : Fin 2 => ((1, if i = 0 then (1 : ℤ) else -1) : ℕ × ℤ)) d
      = (2, 0)}.ncard = 1 := by
  rw [Set.ncard_eq_one]
  refine ⟨Finsupp.equivFunOnFinite.symm ![1, 1], ?_⟩
  ext d
  simp only [Set.mem_setOf_eq, Set.mem_singleton_iff]
  have hd : ∀ d : Fin 2 →₀ ℕ, Finsupp.weight (fun i : Fin 2 =>
      ((1, if i = 0 then (1 : ℤ) else -1) : ℕ × ℤ)) d = (d 0 + d 1, (d 0 : ℤ) - d 1) := by
    intro d
    rw [Finsupp.weight_apply, Finsupp.sum_fintype _ _ (by simp)]
    simp [Fin.sum_univ_two, sub_eq_add_neg]
  rw [hd d]
  constructor
  · intro h
    simp only [Prod.mk.injEq] at h
    obtain ⟨h1, h2⟩ := h
    ext i
    fin_cases i <;> simp <;> omega
  · intro h
    subst h
    simp

end QOU.MathlibExt.WeightedMonomialInvariants

