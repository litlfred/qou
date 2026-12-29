/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Algebra.Lie.Derivation.Basic
import MathlibExt.CartanCriterion

/-!
# Cartan's criterion over a domain of characteristic zero

`MathlibExt.CartanCriterion` proves both criteria over a field of characteristic zero. Here they are extended to finite free modules over
every domain `R` of characteristic zero:

* `LieAlgebra.CartanCriterion.isSolvable_of_traceForm_eq_zero`: a Lie algebra that acts faithfully with trace form zero is solvable.
* `LieAlgebra.CartanCriterion.isKilling_of_hasTrivialRadical_of_isDomain`: a trivial radical gives a non-degenerate Killing form.

The operators of the Lie algebra span a Lie algebra over the fraction field, also with trace form zero, and the field criterion applies
to the span. Characteristic zero is needed: over `ZMod p`, `p > 2`, `sl₂` acts faithfully on `p` copies of its standard module with trace
form zero, and it is not solvable.

Source: Humphreys, Introduction to Lie Algebras and Representation Theory, 4.3 and 5.1.

Tier: proved.
-/

set_option autoImplicit false

open LieAlgebra LieModule Module TensorProduct

namespace LieAlgebra.CartanCriterion

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

/-- **Cartan's criterion for solvability**, over every domain of characteristic zero: a Lie algebra with a faithful
representation on a finite free module whose trace form is zero is solvable. No assumption on the size of `L` is needed. -/
theorem isSolvable_of_traceForm_eq_zero {R L M : Type*} [CommRing R] [IsDomain R] [CharZero R] [LieRing L] [LieAlgebra R L]
    [AddCommGroup M] [Module R M] [Module.Free R M] [Module.Finite R M] [LieRingModule L M] [LieModule R L M] [LieModule.IsFaithful R L M]
    (h0 : traceForm R L M = 0) : LieAlgebra.IsSolvable L := by
  obtain ⟨K, _, _, hK⟩ : ∃ (K : Type _) (_ : Field K) (_ : Algebra R K), Function.Injective (algebraMap R K) :=
    ⟨FractionRing R, inferInstance, inferInstance, IsFractionRing.injective R _⟩
  have : CharZero K := charZero_of_injective_algebraMap hK
  let V := K ⊗[R] M
  let φ : L → End K V := fun x => (toEnd R L M x).baseChange K
  have hφ : ∀ x y, φ ⁅x, y⁆ = ⁅φ x, φ y⁆ := fun x y => by
    change (toEnd R L M ⁅x, y⁆).baseChange K = _
    rw [LieHom.map_lie, Ring.lie_def, Ring.lie_def, LinearMap.baseChange_sub, LinearMap.baseChange_mul, LinearMap.baseChange_mul]
  have hadd : ∀ x y, φ (x + y) = φ x + φ y := fun x y => by
    change (toEnd R L M (x + y)).baseChange K = _
    rw [map_add, LinearMap.baseChange_add]
  let S : LieSubalgebra K (End K V) :=
    { Submodule.span K (Set.range φ) with
      lie_mem' := fun {a b} ha hb => by
        induction ha, hb using Submodule.span_induction₂ with
        | mem_mem a b ha hb =>
          obtain ⟨x, rfl⟩ := ha
          obtain ⟨y, rfl⟩ := hb
          exact Submodule.subset_span ⟨⁅x, y⁆, hφ x y⟩
        | zero_left b _ => rw [zero_lie]; exact Submodule.zero_mem _
        | zero_right b _ => rw [lie_zero]; exact Submodule.zero_mem _
        | add_left a b c _ _ _ h h' => rw [add_lie]; exact Submodule.add_mem _ h h'
        | add_right a b c _ _ _ h h' => rw [lie_add]; exact Submodule.add_mem _ h h'
        | smul_left r a b _ _ h => rw [smul_lie]; exact Submodule.smul_mem _ r h
        | smul_right r a b _ _ h => rw [lie_smul]; exact Submodule.smul_mem _ r h }
  have hS : ∀ a ∈ S, ∀ b ∈ S, LinearMap.trace K V (a * b) = 0 := fun a ha b hb => by
    change a ∈ Submodule.span K (Set.range φ) at ha
    change b ∈ Submodule.span K (Set.range φ) at hb
    induction ha, hb using Submodule.span_induction₂ with
    | mem_mem a b ha hb =>
      obtain ⟨x, rfl⟩ := ha
      obtain ⟨y, rfl⟩ := hb
      change LinearMap.trace K V ((toEnd R L M x).baseChange K * (toEnd R L M y).baseChange K) = 0
      rw [← LinearMap.baseChange_mul, LinearMap.trace_baseChange]
      have : traceForm R L M x y = 0 := by rw [h0]; rfl
      rw [traceForm_apply_apply] at this
      exact (congrArg (algebraMap R K) this).trans (map_zero _)
    | zero_left b _ => rw [zero_mul, map_zero]
    | zero_right b _ => rw [mul_zero, map_zero]
    | add_left a b c _ _ _ h h' => rw [add_mul, map_add, h, h', add_zero]
    | add_right a b c _ _ _ h h' => rw [mul_add, map_add, h, h', add_zero]
    | smul_left r a b _ _ h => rw [smul_mul_assoc, map_smul, h, smul_zero]
    | smul_right r a b _ _ h => rw [mul_smul_comm, map_smul, h, smul_zero]
  have hSs : LieAlgebra.IsSolvable S := isSolvable_of_trace_eq_zero S hS
  let f : L →ₗ⁅ℤ⁆ S :=
    { toFun := fun x => ⟨φ x, Submodule.subset_span ⟨x, rfl⟩⟩
      map_add' := fun x y => Subtype.ext (hadd x y)
      map_smul' := fun n x => map_zsmul (AddMonoidHom.mk' (fun x : L => (⟨φ x, Submodule.subset_span ⟨x, rfl⟩⟩ : S)) fun x y => Subtype.ext (hadd x y)) n x
      map_lie' := fun {x y} => Subtype.ext (hφ x y) }
  have hf : Function.Injective f := fun x y hxy => by
    have h1 : φ x = φ y := congrArg Subtype.val hxy
    apply (IsFaithful.injective_toEnd (R := R) (L := L) (M := M))
    ext m
    have h2 := LinearMap.congr_fun h1 (1 ⊗ₜ m)
    have h3 : (1 : K) ⊗ₜ[R] (toEnd R L M x m) = 1 ⊗ₜ (toEnd R L M y m) := h2
    let e := Free.chooseBasis R M
    refine e.repr.injective (Finsupp.ext fun i => hK ?_)
    have h4 := DFunLike.congr_fun (congrArg (e.baseChange K).repr h3) i
    simpa [Basis.baseChange_repr_tmul, Algebra.smul_def] using h4
  exact hf.lieAlgebra_isSolvable

/-- **Cartan's criterion for semisimplicity**, over every domain of characteristic zero: if the radical is zero, the Killing form is
non-degenerate. -/
theorem isKilling_of_hasTrivialRadical_of_isDomain {R L : Type*} [CommRing R] [IsDomain R] [CharZero R] [LieRing L] [LieAlgebra R L]
    [Module.Free R L] [Module.Finite R L] [HasTrivialRadical R L] : IsKilling R L := by
  set I := LieIdeal.killingCompl R L ⊤ with hdef
  have hc : LieAlgebra.center R L = ⊥ := by
    rw [eq_bot_iff, ← HasTrivialRadical.radical_eq_bot (R := R) (L := L)]
    exact le_sSup (inferInstance : LieAlgebra.IsSolvable (LieAlgebra.center R L))
  have hI : LieAlgebra.IsSolvable I := by
    have : LieModule.IsFaithful R I L :=
      ⟨fun x y hxy => Subtype.ext (LieDerivation.injective_ad_of_center_eq_bot hc (LieDerivation.ext fun m => by simpa using LinearMap.congr_fun hxy m))⟩
    refine isSolvable_of_traceForm_eq_zero (R := R) (M := L) ?_
    ext x y
    exact ((LieIdeal.mem_killingCompl R L ⊤).1 y.2 x trivial)
  exact ⟨eq_bot_iff.2 ((le_sSup hI : I ≤ radical R L).trans_eq HasTrivialRadical.radical_eq_bot)⟩

end LieAlgebra.CartanCriterion
