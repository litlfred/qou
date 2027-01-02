import Mathlib.Algebra.MvPolynomial.Basic
import Mathlib.RingTheory.Ideal.Quotient.Operations
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FreeModule.Basic
import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition
import MathlibExt.ExteriorWedgeBasis

/-!
# Commuting elements of square zero, and the exterior algebra

`R` is a commutative ring.

* `SquareZero.equiv`: if the elements `x a` of an `R`-algebra commute, have square zero, and their products over the subsets of the
  index set are linearly independent, they generate the truncated polynomial algebra `R[X_a] / (X_a²)`. The products are a basis
  (`SquareZero.basis`), so the rank is `2 ^ m`.
* `two_eq_zero_of_comm`: if the exterior algebra of a free module of rank `m ≥ 2` is commutative, then `2 = 0` in `R`. So it is not
  isomorphic to a commutative algebra unless `2 = 0`.
-/

namespace MathlibExt

namespace SquareZero

open Finset

variable {R : Type*} [CommRing R] {ι : Type*} [Fintype ι] [DecidableEq ι]

variable (R ι) in
/-- The ideal of the squares of the variables. -/
noncomputable def sqIdeal : Ideal (MvPolynomial ι R) := Ideal.span (Set.range fun a => MvPolynomial.X a ^ 2)

variable (R ι) in
/-- The truncated polynomial algebra `R[X_a] / (X_a²)`. -/
abbrev Trunc : Type _ := MvPolynomial ι R ⧸ sqIdeal R ι

/-- The class of a variable. -/
noncomputable def v (a : ι) : Trunc R ι := Ideal.Quotient.mk _ (MvPolynomial.X a)

omit [Fintype ι] [DecidableEq ι] in
lemma v_sq (a : ι) : (v a * v a : Trunc R ι) = 0 := by
  rw [v, ← map_mul, ← sq]
  exact Ideal.Quotient.eq_zero_iff_mem.2 (Ideal.subset_span ⟨a, rfl⟩)

omit [Fintype ι] in
/-- The monomials without squares span. -/
theorem span_prod : Submodule.span R (Set.range fun s : Finset ι => ∏ a ∈ s, (v a : Trunc R ι)) = ⊤ := by
  set S := Submodule.span R (Set.range fun s : Finset ι => ∏ a ∈ s, (v a : Trunc R ι))
  have hv : ∀ a, ∀ y ∈ S, y * v a ∈ S := fun a y hy => by
    induction hy using Submodule.span_induction with
    | mem y h =>
      obtain ⟨s, rfl⟩ := h
      by_cases ha : a ∈ s
      · have : (∏ b ∈ s, (v b : Trunc R ι)) * v a = 0 := by
          rw [← Finset.mul_prod_erase s _ ha, mul_right_comm, v_sq, zero_mul]
        rw [this]; exact zero_mem _
      · rw [mul_comm, ← Finset.prod_insert ha]; exact Submodule.subset_span ⟨_, rfl⟩
    | zero => rw [zero_mul]; exact zero_mem _
    | add y z _ _ h1 h2 => rw [add_mul]; exact add_mem h1 h2
    | smul c y _ h => rw [smul_mul_assoc]; exact Submodule.smul_mem _ _ h
  have h1 : (1 : Trunc R ι) ∈ S := Submodule.subset_span ⟨∅, Finset.prod_empty⟩
  refine eq_top_iff.2 fun y _ => ?_
  obtain ⟨p, rfl⟩ := Ideal.Quotient.mk_surjective y
  induction p using MvPolynomial.induction_on with
  | C r =>
    have : (Ideal.Quotient.mk (sqIdeal R ι)) (MvPolynomial.C r) = r • 1 := (Algebra.algebraMap_eq_smul_one (A := Trunc R ι) r)
    rw [this]; exact Submodule.smul_mem _ _ h1
  | add p q hp hq => rw [map_add]; exact add_mem (hp trivial) (hq trivial)
  | mul_X p a hp => rw [map_mul]; exact hv a _ (hp trivial)

variable {B : Type*} [Ring B] [Algebra R B] (x : ι → B) (y : Finset ι → B)

/-- The hypotheses: `y s` is the product of the `x a`, `a ∈ s`, the `x a` commute and have square zero, and the `y s` are linearly
independent. -/
structure Family : Prop where
  comm : ∀ a b, x a * x b = x b * x a
  sq : ∀ a, x a * x a = 0
  empty : y ∅ = 1
  insert : ∀ a s, a ∉ s → y (insert a s) = x a * y s
  indep : LinearIndependent R y

variable {x y} (h : Family (R := R) x y)
include h

omit [Fintype ι] in
/-- The map from the truncated polynomial algebra. -/
theorem exists_hom : ∃ φ : Trunc R ι →ₐ[R] Algebra.adjoin R (Set.range x),
    (∀ a, (φ (v a) : B) = x a) ∧ ∀ s : Finset ι, (φ (∏ a ∈ s, v a) : B) = y s := by
  haveI hcomm : IsMulCommutative (Algebra.adjoin R (Set.range x)) :=
    Algebra.isMulCommutative_adjoin R (by rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ -; exact h.comm a b)
  letI : CommRing (Algebra.adjoin R (Set.range x)) :=
    { (Algebra.adjoin R (Set.range x)).toRing with mul_comm := fun x y => hcomm.is_comm.comm x y }
  let ψ : MvPolynomial ι R →ₐ[R] Algebra.adjoin R (Set.range x) :=
    MvPolynomial.aeval fun a => ⟨x a, Algebra.subset_adjoin ⟨a, rfl⟩⟩
  have hψ : ∀ p ∈ sqIdeal R ι, ψ p = 0 := fun p hp => by
    have : sqIdeal R ι ≤ RingHom.ker ψ := by
      refine Ideal.span_le.2 ?_
      rintro _ ⟨a, rfl⟩
      refine (RingHom.mem_ker).2 ?_
      change ψ (MvPolynomial.X a ^ 2) = 0
      rw [sq, map_mul, MvPolynomial.aeval_X]
      exact Subtype.ext (h.sq a)
    exact this hp
  let φ : Trunc R ι →ₐ[R] Algebra.adjoin R (Set.range x) := Ideal.Quotient.liftₐ _ ψ hψ
  have h1 : ∀ a, (φ (v a) : B) = x a := fun a => congrArg Subtype.val (MvPolynomial.aeval_X _ a)
  refine ⟨φ, h1, fun s => ?_⟩
  induction s using Finset.induction_on with
  | empty => rw [Finset.prod_empty, map_one, h.empty]; rfl
  | insert a s ha ih =>
    rw [Finset.prod_insert ha, map_mul, h.insert a s ha, ← ih, ← h1 a]; rfl

omit [Fintype ι] in
/-- **The generated subalgebra is the truncated polynomial algebra.** -/
theorem exists_equiv : ∃ e : Trunc R ι ≃ₐ[R] Algebra.adjoin R (Set.range x),
    (∀ a, (e (v a) : B) = x a) ∧ ∀ s : Finset ι, (e (∏ a ∈ s, v a) : B) = y s := by
  obtain ⟨φ, h1, h2⟩ := exists_hom h
  refine ⟨AlgEquiv.ofBijective φ ⟨?_, ?_⟩, h1, h2⟩
  · rw [injective_iff_map_eq_zero]
    intro z hz
    have hz' : z ∈ Submodule.span R (Set.range fun s : Finset ι => ∏ a ∈ s, (v a : Trunc R ι)) := span_prod (R := R) (ι := ι) ▸ trivial
    obtain ⟨c, rfl⟩ := (Finsupp.mem_span_range_iff_exists_finsupp).1 hz'
    have h3 : c.sum (fun s r => r • y s) = 0 := by
      have := congrArg (Subalgebra.val _) hz
      rw [map_finsuppSum, map_finsuppSum, map_zero] at this
      rw [← this]
      exact Finsupp.sum_congr fun s _ => by rw [map_smul, map_smul]; exact congrArg _ (h2 s).symm
    have h4 : c = 0 := linearIndependent_iff.1 h.indep c ((Finsupp.linearCombination_apply R c).trans h3)
    rw [h4]; exact Finsupp.sum_zero_index
  · intro z
    have h5 : Algebra.adjoin R (Set.range x) ≤ ((Subalgebra.val _).comp φ).range := by
      refine Algebra.adjoin_le ?_
      rintro _ ⟨a, rfl⟩
      exact ⟨v a, h1 a⟩
    obtain ⟨w, hw⟩ := h5 z.2
    exact ⟨w, Subtype.ext hw⟩

omit [Fintype ι] in
/-- As a module, the generated subalgebra is the span of the products. -/
theorem toSubmodule_adjoin : Subalgebra.toSubmodule (Algebra.adjoin R (Set.range x)) = Submodule.span R (Set.range y) := by
  obtain ⟨e, -, h2⟩ := exists_equiv h
  have h3 := congrArg (Submodule.map ((Subalgebra.val _).toLinearMap ∘ₗ e.toLinearMap)) (span_prod (R := R) (ι := ι))
  rw [Submodule.map_span, ← Set.range_comp, Submodule.map_top] at h3
  have h4 : ((Subalgebra.val _).toLinearMap ∘ₗ e.toLinearMap) ∘ (fun s : Finset ι => ∏ a ∈ s, (v a : Trunc R ι)) = y := funext h2
  rw [h4] at h3
  rw [h3]
  ext z
  exact ⟨fun hz => ⟨e.symm ⟨z, hz⟩, congrArg Subtype.val (e.apply_symm_apply ⟨z, hz⟩)⟩, fun ⟨w, hw⟩ => hw ▸ (e w).2⟩

/-- The rank is `2 ^ m`. -/
theorem finrank_adjoin [Nontrivial R] : Module.Free R (Algebra.adjoin R (Set.range x)) ∧
    Module.finrank R (Algebra.adjoin R (Set.range x)) = 2 ^ Fintype.card ι := by
  have b : Module.Basis (Finset ι) R (Algebra.adjoin R (Set.range x)) :=
    (Module.Basis.span h.indep).map (LinearEquiv.ofEq _ _ (toSubmodule_adjoin h).symm)
  exact ⟨.of_basis b, by rw [Module.finrank_eq_card_basis b, Fintype.card_finset]⟩

end SquareZero

namespace Exterior

variable {R : Type*} [CommRing R] {m : ℕ}

/-- **A commutative exterior algebra in rank `≥ 2` forces `2 = 0`.** -/
theorem two_eq_zero_of_comm (hm : 2 ≤ m)
    (h : ∀ a b : ExteriorAlgebra R (Fin m → R), a * b = b * a) : (2 : R) = 0 := by
  let i : Fin m := ⟨0, by omega⟩
  let j : Fin m := ⟨1, by omega⟩
  have hij : i < j := Nat.zero_lt_one
  let e : Fin m → Fin m → R := Pi.basisFun R (Fin m)
  let B := ExteriorWedge.wedgeBasis (Pi.basisFun R (Fin m))
  have h1 : B {i, j} = ExteriorAlgebra.ι R (e i) * ExteriorAlgebra.ι R (e j) := by
    rw [ExteriorWedge.wedgeBasis_apply, QExterior.mon_insert _ fun s hs => Finset.mem_singleton.1 hs ▸ hij, QExterior.mon_singleton]
  have h2 : (2 : R) • B {i, j} = 0 := by
    rw [two_smul, h1]
    nth_rewrite 2 [h]
    exact ExteriorAlgebra.ι_add_mul_swap _ _
  have h3 := congrArg (fun z => B.repr z {i, j}) h2
  simpa using h3

/-- A commutative algebra isomorphic to the exterior algebra of rank `≥ 2` has `2 = 0`. -/
theorem two_eq_zero_of_equiv (hm : 2 ≤ m) {A : Type*} [Ring A] [Algebra R A] (hA : ∀ a b : A, a * b = b * a)
    (e : A ≃ₐ[R] ExteriorAlgebra R (Fin m → R)) : (2 : R) = 0 :=
  two_eq_zero_of_comm hm fun a b => by
    rw [← e.apply_symm_apply a, ← e.apply_symm_apply b, ← map_mul, hA, map_mul]

end Exterior

end MathlibExt
