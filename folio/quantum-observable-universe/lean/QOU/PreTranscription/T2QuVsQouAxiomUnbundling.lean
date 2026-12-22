import Mathlib.CategoryTheory.Limits.Shapes.Kernels
import QOU.PreTranscription.T2VacuumRing

/-!
# Stage `T2`: the quantum-universe axioms and the observability axioms, unbundled

`QOU.QuantumUniverse` (`def:quantum-universe`) and `QOU.QuantumObservableUniverse`
(`def:quantum-observable-universe`) are bundled structures that also carry the transcription
functor `τ : C ⥤ R-Mod`. A lemma that takes one of them as a hypothesis therefore assumes the fibre
functor, and one that takes the second also assumes rigidity, the adjoint condition and the volume
constraint, whether or not it uses them.

This module states the pieces separately, with no fibre functor, no ground ring other than the
closed diagrams `End (𝟙_ C)`, and no rigidity unless a statement names it.

**Quantum-universe side (`A1`).**

* `QuLoopData A`: the multiplication, Frobenius form and coevaluation of the object `A`, with the
  loop closures `leftTrace`, `rightTrace` and the axiom `SymmetricFrobenius`.
* `UniversalCalculus mul`: a kernel of the multiplication, `Ω¹(A) = ker μ`.
* `qu_universal_differential`: from a unital multiplication and a universal calculus alone,
  `a ↦ a ⊗ 1 − 1 ⊗ a` factors uniquely through `Ω¹(A)`.
* `qu_dq_sq_eq_zero_at_classical_point`: `d_q = a·d + (1 − a)·(d ≫ π)` with the coefficient `a` a
  closed diagram squares to zero at `a = 1` when `d` does.
* `unitLoopData_symmetricFrobenius`, `leftTrace_comm`: the unit object satisfies the loop axioms
  in every monoidal category, and loop values commute.

**Observability side (`A2`).**

* `VolumeLoopData V`: the cap `V ⊗ V ⟶ 𝟙` that the volume constraint `Λ²V ≅ 𝟙` provides
  (`VolumeLoopData.ofExteriorSquare`) and a cup `𝟙 ⟶ V ⊗ V`.
* `qou_loop_extraction`: the loop value `δ = cup ≫ cap` is a closed diagram and the cap–cup
  endomorphism `e` of `V ⊗ V` satisfies `e ≫ e = δ · e`. This is the pair `(k, δ)` of stratum
  `V1` with its Temperley–Lieb generator; nothing else of the observability axioms is used.
* `AdjointObservability`: the adjoint condition, with `adjoint_invariant_eq_zero`.

Stage `T2` (preadditive monoidal; no modules of a ground ring, no matrices, no fields), no `sorry`,
no axioms beyond Lean's standard three.

## References

* [egno2015] P. Etingof, S. Gelaki, D. Nikshych, V. Ostrik, *Tensor Categories*, AMS 2015, §2.10,
  §4.7.
* [kassel1995] C. Kassel, *Quantum Groups*, GTM 155, Springer 1995, Ch. XIV.
* S. L. Woronowicz, *Differential calculus on compact matrix pseudogroups (quantum groups)*,
  Comm. Math. Phys. 122 (1989), 125–170 (the universal calculus `ker μ`).
* L. H. Kauffman, S. L. Lins, *Temperley–Lieb Recoupling Theory and Invariants of 3-Manifolds*,
  Princeton 1994, Ch. 2 (`e² = δ e` from a cup and a cap).
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T2QuVsQouAxiomUnbundling

open CategoryTheory MonoidalCategory Limits QOU.PreTranscription.T0VacuumScalars

universe v u

/-! ## Section 1: loop data and the symmetric Frobenius axiom (`A1`, monoidal only) -/

section Loop

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]

/-- The part of a Frobenius–Hopf object that closing a loop uses: multiplication, Frobenius form
and coevaluation. No braiding, no duals on other objects, no fibre functor. -/
structure QuLoopData (A : C) where
  /-- Multiplication `μ : A ⊗ A ⟶ A`. -/
  mul : A ⊗ A ⟶ A
  /-- Frobenius form `∫ : A ⟶ 𝟙`. -/
  form : A ⟶ 𝟙_ C
  /-- Coevaluation `𝟙 ⟶ A ⊗ A`. -/
  coev : 𝟙_ C ⟶ A ⊗ A

namespace QuLoopData

variable {A : C} (D : QuLoopData A)

/-- Evaluation `μ ≫ ∫ : A ⊗ A ⟶ 𝟙`. -/
def ev : A ⊗ A ⟶ 𝟙_ C := D.mul ≫ D.form

/-- Loop closed on the left. -/
def leftTrace (f : A ⟶ A) : 𝟙_ C ⟶ 𝟙_ C := D.coev ≫ (f ▷ A) ≫ D.ev

/-- Loop closed on the right. -/
def rightTrace (f : A ⟶ A) : 𝟙_ C ⟶ 𝟙_ C := D.coev ≫ (A ◁ f) ≫ D.ev

/-- **Symmetric Frobenius** (axiom 3 of `def:quantum-universe`): the two loop closures agree. -/
def SymmetricFrobenius : Prop := ∀ f : A ⟶ A, D.leftTrace f = D.rightTrace f

/-- Loop values are closed diagrams, so they commute. Uses no axiom of `D`. -/
theorem leftTrace_comm (f g : A ⟶ A) :
    D.leftTrace f ≫ D.leftTrace g = D.leftTrace g ≫ D.leftTrace f :=
  (unit_endomorphisms_commute_and_act (C := C)).1 _ _

end QuLoopData

/-- The unit object, with its unitors as multiplication and coevaluation. -/
def unitLoopData : QuLoopData (𝟙_ C) where
  mul := (λ_ (𝟙_ C)).hom
  form := 𝟙 (𝟙_ C)
  coev := (λ_ (𝟙_ C)).inv

/-- **The loop axioms are satisfiable in every monoidal category.** On the unit object both loop
closures of `f` are `f`, so `SymmetricFrobenius` holds. No rigidity is available or used: a
statement proved from `QuLoopData` and `SymmetricFrobenius` alone cannot depend on duals. -/
theorem unitLoopData_symmetricFrobenius :
    (∀ f : 𝟙_ C ⟶ 𝟙_ C, (unitLoopData (C := C)).leftTrace f = f) ∧
      (∀ f : 𝟙_ C ⟶ 𝟙_ C, (unitLoopData (C := C)).rightTrace f = f) ∧
      (unitLoopData (C := C)).SymmetricFrobenius := by
  have hl : ∀ f : 𝟙_ C ⟶ 𝟙_ C, (unitLoopData (C := C)).leftTrace f = f := by
    intro f
    simp only [QuLoopData.leftTrace, QuLoopData.ev, unitLoopData, Category.comp_id]
    rw [unitors_equal, rightUnitor_naturality, ← unitors_equal, Iso.inv_hom_id_assoc]
  have hr : ∀ f : 𝟙_ C ⟶ 𝟙_ C, (unitLoopData (C := C)).rightTrace f = f := by
    intro f
    simp only [QuLoopData.rightTrace, QuLoopData.ev, unitLoopData, Category.comp_id]
    rw [leftUnitor_naturality, Iso.inv_hom_id_assoc]
  exact ⟨hl, hr, fun f => (hl f).trans (hr f).symm⟩

end Loop

/-! ## Section 2: the universal calculus and `d_q² = 0` at the classical point (`A1`) -/

section Calculus

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [Preadditive C]

/-- **Universal first-order calculus**: a kernel of the multiplication, `Ω¹(A) = ker μ`. -/
structure UniversalCalculus {A : C} (mul : A ⊗ A ⟶ A) where
  /-- The fork `Ω¹(A) ⟶ A ⊗ A`, killed by `μ`. -/
  fork : KernelFork mul
  /-- It is a kernel. -/
  isLimit : IsLimit fork

/-- `a ↦ a ⊗ 1 − 1 ⊗ a`, as a morphism `A ⟶ A ⊗ A`. -/
def universalDifferentialRaw {A : C} (unit : 𝟙_ C ⟶ A) : A ⟶ A ⊗ A :=
  (ρ_ A).inv ≫ (A ◁ unit) - (λ_ A).inv ≫ (unit ▷ A)

/-- **The universal differential exists from the quantum-universe axioms alone.** For a unital
multiplication `μ` on `A` and a universal calculus `Ω¹(A) = ker μ`, the morphism
`a ↦ a ⊗ 1 − 1 ⊗ a` is killed by `μ` and factors through `Ω¹(A)` in exactly one way. No braiding,
no rigidity, no fibre functor. -/
theorem qu_universal_differential {A : C} (mul : A ⊗ A ⟶ A) (unit : 𝟙_ C ⟶ A)
    (hl : (unit ▷ A) ≫ mul = (λ_ A).hom) (hr : (A ◁ unit) ≫ mul = (ρ_ A).hom)
    (Ω : UniversalCalculus mul) :
    universalDifferentialRaw unit ≫ mul = 0 ∧
      ∃! d : A ⟶ Ω.fork.pt, d ≫ Fork.ι Ω.fork = universalDifferentialRaw unit := by
  have h0 : universalDifferentialRaw unit ≫ mul = 0 := by
    simp [universalDifferentialRaw, Preadditive.sub_comp, hl, hr]
  refine ⟨h0, ?_⟩
  obtain ⟨d, hd⟩ := KernelFork.IsLimit.lift' Ω.isLimit (universalDifferentialRaw unit) h0
  refine ⟨d, hd, fun d' hd' => ?_⟩
  exact Fork.IsLimit.hom_ext Ω.isLimit (hd'.trans hd.symm)

variable [MonoidalPreadditive C]

/-- **`d_q² = 0` at the classical point, over the closed diagrams.** With the coefficient `a` a
closed diagram (an element of the vacuum ring `End (𝟙_ C)`) in place of `q⁻¹`, the operator
`d_q = a·d + (1 − a)·(d ≫ π)` squares to zero at `a = 1` whenever `d` does. No external ground
ring enters. -/
theorem qu_dq_sq_eq_zero_at_classical_point {X : C} (d π : X ⟶ X) (a : 𝟙_ C ⟶ 𝟙_ C)
    (ha : a = 𝟙 (𝟙_ C)) (hd : d ≫ d = 0) :
    (scalarSMul a d + scalarSMul (𝟙 (𝟙_ C) - a) (d ≫ π)) ≫
      (scalarSMul a d + scalarSMul (𝟙 (𝟙_ C) - a) (d ≫ π)) = 0 := by
  subst ha
  have h1 : scalarSMul (𝟙 (𝟙_ C)) d = d :=
    (unit_endomorphisms_commute_and_act (C := C)).2.2.1 d
  have h0 : scalarSMul (𝟙 (𝟙_ C) - 𝟙 (𝟙_ C)) (d ≫ π) = 0 := by
    rw [sub_self]
    exact (T2VacuumRing.vacuum_ring_and_hom_action (C := C)).2.2.2.1 (d ≫ π)
  rw [h1, h0, add_zero, hd]

end Calculus

/-! ## Section 3: what the volume constraint provides (`A2`) -/

section Volume

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]

/-- The cap and cup on the fundamental object `V`. The cap is what the volume constraint
`Λ²V ≅ 𝟙` provides (`ofExteriorSquare`); the cup is what rigidity provides. -/
structure VolumeLoopData (V : C) where
  /-- The cap `V ⊗ V ⟶ 𝟙`. -/
  cap : V ⊗ V ⟶ 𝟙_ C
  /-- The cup `𝟙 ⟶ V ⊗ V`. -/
  cup : 𝟙_ C ⟶ V ⊗ V

namespace VolumeLoopData

variable {V : C}

/-- The cap of condition (iii): the antisymmetrisation `π : V ⊗ V ⟶ Λ²V` followed by the volume
isomorphism `Λ²V ≅ 𝟙`. -/
def ofExteriorSquare {L : C} (proj : V ⊗ V ⟶ L) (vol : L ≅ 𝟙_ C) (cup : 𝟙_ C ⟶ V ⊗ V) :
    VolumeLoopData V where
  cap := proj ≫ vol.hom
  cup := cup

variable (W : VolumeLoopData V)

/-- The loop value `δ = cup ≫ cap`, a closed diagram. -/
def loop : 𝟙_ C ⟶ 𝟙_ C := W.cup ≫ W.cap

/-- The cap–cup endomorphism `e` of `V ⊗ V`. -/
def tlGen : V ⊗ V ⟶ V ⊗ V := W.cap ≫ W.cup

end VolumeLoopData

/-- **Loop extraction.** From a cap and a cup on `V` alone: the loop value `δ` is a closed
diagram, and the cap–cup endomorphism satisfies the Temperley–Lieb relation `e ≫ e = δ · e`.
This is the pair `(k, δ)` of the vacuum ring; a statement downstream of the volume constraint that
uses only `δ` and `e` needs no other observability axiom and no fibre functor. -/
theorem qou_loop_extraction {V : C} (W : VolumeLoopData V) :
    W.tlGen ≫ W.tlGen = scalarSMul W.loop W.tlGen := by
  obtain ⟨-, -, -, -, hact, -⟩ := unit_endomorphisms_commute_and_act (C := C)
  have hcup : W.loop ≫ W.cup = scalarSMul W.loop W.cup := by
    have h := (hact W.loop (𝟙 (𝟙_ C)) W.cup).1
    rw [scalarSMul_unit, Category.comp_id, Category.id_comp] at h
    exact h
  calc W.tlGen ≫ W.tlGen = W.cap ≫ (W.loop ≫ W.cup) := by
        simp [VolumeLoopData.tlGen, VolumeLoopData.loop, Category.assoc]
    _ = W.cap ≫ scalarSMul W.loop W.cup := by rw [hcup]
    _ = scalarSMul W.loop (W.cap ≫ W.cup) := (hact W.loop W.cap W.cup).2
    _ = scalarSMul W.loop W.tlGen := rfl

/-- On the unit object, with the unitors as cap and cup, the loop value is `1`. So the extracted
interface is satisfiable in every monoidal category. -/
theorem unit_volumeLoop_eq_one :
    (VolumeLoopData.mk (V := 𝟙_ C) (λ_ (𝟙_ C)).hom (λ_ (𝟙_ C)).inv).loop = 𝟙 (𝟙_ C) := by
  simp [VolumeLoopData.loop]

end Volume

/-! ## Section 4: the adjoint condition (`A2`) -/

section Adjoint

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [Preadditive C]

/-- **Adjoint observability** (condition (ii) of `def:quantum-observable-universe`): a nonzero
subobject `Ad ⟶ A` killed by the counit, with no nonzero invariant `𝟙 ⟶ Ad`. -/
structure AdjointObservability {A : C} (counit : A ⟶ 𝟙_ C) where
  /-- The adjoint object. -/
  adjointObj : C
  /-- Its inclusion in `A`. -/
  incl : adjointObj ⟶ A
  /-- The inclusion is mono. -/
  mono : Mono incl
  /-- It lies in the kernel of the counit. -/
  augmented : incl ≫ counit = 0
  /-- It is not zero. -/
  nontrivial : incl ≠ 0
  /-- It has no invariants. -/
  vanishing : Subsingleton (𝟙_ C ⟶ adjointObj)

/-- Under adjoint observability every invariant of `Ad` is zero, and so is its image in `A`. -/
theorem adjoint_invariant_eq_zero {A : C} {counit : A ⟶ 𝟙_ C}
    (O : AdjointObservability counit) (f : 𝟙_ C ⟶ O.adjointObj) :
    f = 0 ∧ f ≫ O.incl = 0 := by
  have hf : f = 0 := O.vanishing.elim f 0
  exact ⟨hf, by rw [hf, zero_comp]⟩

end Adjoint

end QOU.PreTranscription.T2QuVsQouAxiomUnbundling
