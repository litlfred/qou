import Mathlib.Algebra.Algebra.RestrictScalars
import Mathlib.Algebra.DualNumber
import Mathlib.CategoryTheory.Category.Basic
import Mathlib.LinearAlgebra.DFinsupp
import Mathlib.LinearAlgebra.Dual.Defs
import Mathlib.LinearAlgebra.Pi
import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.RingTheory.Coalgebra.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Filtered Dynamical Slices and the Aether Observer Coend Colimit

This module formalizes the constructive algebraic core of `def:filtered-dynamical-slice` and
`thm:aether-as-observer-colimit` over an arbitrary commutative counting ring `R_N` (`[CommRing R_N]`),
with zero external real-time variable `t : ℝ`, zero `[Field]` hypotheses, and zero classical choice:

1. **Constructive Projective Dual Pairs (`DualPair`):**
   Every finitely generated projective `R_N`-module `M` presented by an explicit finite free retract
   `sect : M →ₗ[R_N] (Fin rank → R_N)`, `proj : (Fin rank → R_N) →ₗ[R_N] M` (`proj ∘ₗ sect = id`)
   carries canonical coordinate generators `basisElem i` and dual functionals `dualFunctional i`
   satisfying both exact snake/zigzag identities (`dualPair_snake_right` and `dualPair_snake_left`).
2. **Filtered Dynamical Slices and `N = 1` Lawvere Dual-Number Jets (`FilteredDynamicalSlice`):**
   A filtered dynamical slice carries an active finite germ set, a downward-closed causal prefix in a
   braided/causal preorder, an integer scale rung with step unit `(1 - qi) ^ k`, and an `R_N`-valued
   trace-completion pairing—with zero external clock coordinate. Observational indistinguishability
   modulo `R_N` forms a `Setoid` (`sliceSetoid`) compatible with counting-ring projections
   `π : R_high →+* R_low`. At truncation level `N = 1`, the dual-number ring `DualNumber R₀`
   (`R₀[ε]/(ε²)`) recovers Lawvere's first-order tangent jet algebra (`ε * ε = 0` and Leibniz
   derivation multiplication) without synthetic-differential-geometry axioms.
3. **Constructive Truncated Matrix-Coefficient Coend `R_N`-Coalgebra (`MatrixCoeffCoend`):**
   Given a local observer fiber frame `F : LocalObserverFrame C R_N` on a Peter–Weyl truncation
   category `C`, the matrix-coefficient coend `∫^{X ∈ C} F(X)∨ ⊗_{R_N} F(X)` is constructed explicitly
   as a `Submodule.Quotient` of `⨁ X : C, Dual R_N (F(X)) ⊗[R_N] F(X)` modulo the dinaturality
   relations, endowed with a verified Mathlib `Coalgebra R_N` structure (`coassoc`, left counit,
   right counit) and a graded multiplication family `gradedCoendMul` across truncation pairs.
4. **Flat Kite-Span Transport and Basepoint-Free Observer Colimit (`ObserverColimit`):**
   Every flat kite-span natural equivalence `S : FlatKiteSpan F₁ F₂` induces a constructive
   `R_N`-coalgebra isomorphism `coendTransportCoalgIso S` independent of the chosen projective
   retracts, respecting identity and composition (`coendTransport_refl`, `coendTransport_trans`).
   For any cocycle-coherent observer network `Net : CoherentObserverNetwork C R_N`, the colimit
   `ObserverColimit Net` carries an intrinsic basepoint-free `Coalgebra R_N` structure satisfying the
   universal colimit property and canonically isomorphic as an `R_N`-coalgebra to every local
   observer coend `MatrixCoeffCoend (Net.frame a₀)` (`aether_as_observer_colimit`).
-/

set_option autoImplicit false

namespace QOU.Core.ObserverCoendColimit

open scoped TensorProduct
open CategoryTheory

section ProjectiveDualPair

/-- Constructive presentation of a finitely generated projective `R_N`-module `M` as an explicit
retract of a finite free module `Fin rank → R_N`. -/
structure DualPair (R_N : Type*) [CommRing R_N] (M : Type*) [AddCommGroup M] [Module R_N M] where
  /-- Rank of the ambient finite free `R_N`-module. -/
  rank : ℕ
  /-- Section embedding `M` into `Fin rank → R_N`. -/
  sect : M →ₗ[R_N] (Fin rank → R_N)
  /-- Projection from `Fin rank → R_N` back onto `M`. -/
  proj : (Fin rank → R_N) →ₗ[R_N] M
  /-- Retraction identity `proj ∘ₗ sect = id`. -/
  retract : proj.comp sect = LinearMap.id

namespace DualPair

variable {R_N : Type*} [CommRing R_N] {M : Type*} [AddCommGroup M] [Module R_N M]

/-- Coordinate generator `e_i = proj(δ_i) ∈ M` associated to a constructive `DualPair`. -/
def basisElem (P : DualPair R_N M) (i : Fin P.rank) : M :=
  P.proj (Pi.single i (1 : R_N))

/-- Dual coordinate functional `e_i^∨ = π_i ∘ sect ∈ M^∨` associated to a constructive `DualPair`. -/
def dualFunctional (P : DualPair R_N M) (i : Fin P.rank) : Module.Dual R_N M :=
  (LinearMap.proj i).comp P.sect

/-- Coordinate expansion of any vector `v : Fin m → R_N` in terms of `Pi.single i 1`. -/
theorem fin_pi_sum_single {m : ℕ} (v : Fin m → R_N) :
    ∑ i : Fin m, v i • (Pi.single i (1 : R_N) : Fin m → R_N) = v := by
  ext j
  simp [Finset.sum_apply, Pi.single_apply]

/-- Right snake (coordinate reconstruction) identity for a projective `DualPair`:
for every `x : M`, `∑ i, (e_i^∨ x) • e_i = x`. -/
theorem snake_right (P : DualPair R_N M) (x : M) :
    ∑ i : Fin P.rank, (P.dualFunctional i x) • P.basisElem i = x := by
  unfold dualFunctional basisElem
  have hexp : ∑ i : Fin P.rank, (P.sect x i) • (Pi.single i (1 : R_N) : Fin P.rank → R_N) =
      P.sect x := fin_pi_sum_single (P.sect x)
  have hmap := congr_arg P.proj hexp
  rw [map_sum] at hmap
  simp only [map_smul, LinearMap.comp_apply, LinearMap.proj_apply] at hmap ⊢
  rw [hmap]
  exact LinearMap.congr_fun P.retract x

/-- Left snake (dual functional reconstruction) identity for a projective `DualPair`:
for every `φ : Module.Dual R_N M`, `∑ i, φ(e_i) • e_i^∨ = φ`. -/
theorem snake_left (P : DualPair R_N M) (φ : Module.Dual R_N M) :
    ∑ i : Fin P.rank, (φ (P.basisElem i)) • P.dualFunctional i = φ := by
  ext x
  rw [LinearMap.sum_apply]
  have hswap : ∀ i : Fin P.rank,
      ((φ (P.basisElem i)) • P.dualFunctional i) x =
        φ ((P.dualFunctional i x) • P.basisElem i) := by
    intro i
    simp only [LinearMap.smul_apply, smul_eq_mul, map_smul]
    ring
  simp_rw [hswap, ← map_sum, P.snake_right x]

end DualPair

end ProjectiveDualPair

section FilteredDynamicalSlices

/-- A filtered dynamical slice over counting ring `R_N` with causal poset `Poset`, germ label space
`Germ`, and observable probe space `Probe`. No external continuous time parameter `t : ℝ` appears:
dynamical evolution consists solely of causal prefix inclusions modulo `R_N`-trace equivalence. -/
structure FilteredDynamicalSlice (R_N : Type*) [CommRing R_N]
    (Poset : Type*) [Preorder Poset] (Germ Probe : Type*) where
  /-- Number of active categorical points (germs) carried by the slice. -/
  activeCount : ℕ
  /-- Active germ assignment indexed constructively by `Fin activeCount`. -/
  activeGerms : Fin activeCount → Germ
  /-- Finite or downward-closed causal prefix of events realized up to the slice. -/
  causalPrefix : Set Poset
  /-- Downward closure (lower-set causal past property) of `causalPrefix`. -/
  isLowerSet : ∀ {x y : Poset}, y ≤ x → x ∈ causalPrefix → y ∈ causalPrefix
  /-- Integer scale-tower rung `k ∈ ℤ` indexing resolution depth. -/
  scaleRung : ℤ
  /-- Counting-ring observable trace pairing `Probe → R_N` evaluating probes on the slice. -/
  tracePairing : Probe → R_N

/-- Counting-ring step-unit power `ℏ_q^m = (1 - qi)^m` in `R_N` at inverse `q`-parameter `qi`. -/
def countingStepUnit {R_N : Type*} [CommRing R_N] (qi : R_N) (m : ℕ) : R_N :=
  (1 - qi) ^ m

/-- Causal prefix extension preorder between filtered dynamical slices: `S₁ ≤ S₂` when the causal
prefix of `S₁` is contained in that of `S₂` (`S₂` extends the causal history of `S₁`). -/
def SliceCausalExtension {R_N : Type*} [CommRing R_N]
    {Poset : Type*} [Preorder Poset] {Germ Probe : Type*}
    (S₁ S₂ : FilteredDynamicalSlice R_N Poset Germ Probe) : Prop :=
  S₁.causalPrefix ⊆ S₂.causalPrefix

/-- Reflexivity of causal prefix extension on filtered dynamical slices. -/
theorem sliceCausalExtension_refl {R_N : Type*} [CommRing R_N]
    {Poset : Type*} [Preorder Poset] {Germ Probe : Type*}
    (S : FilteredDynamicalSlice R_N Poset Germ Probe) :
    SliceCausalExtension S S :=
  Set.Subset.refl _

/-- Transitivity of causal prefix extension on filtered dynamical slices. -/
theorem sliceCausalExtension_trans {R_N : Type*} [CommRing R_N]
    {Poset : Type*} [Preorder Poset] {Germ Probe : Type*}
    {S₁ S₂ S₃ : FilteredDynamicalSlice R_N Poset Germ Probe}
    (h₁₂ : SliceCausalExtension S₁ S₂) (h₂₃ : SliceCausalExtension S₂ S₃) :
    SliceCausalExtension S₁ S₃ :=
  Set.Subset.trans h₁₂ h₂₃

/-- Counting-ring observational indistinguishability `S₁ ~_{R_N} S₂`: two filtered dynamical slices
define the same observable state at tower level `N` iff all probe pairings agree in `R_N`. -/
def SliceIndistinguishable {R_N : Type*} [CommRing R_N]
    {Poset : Type*} [Preorder Poset] {Germ Probe : Type*}
    (S₁ S₂ : FilteredDynamicalSlice R_N Poset Germ Probe) : Prop :=
  ∀ u : Probe, S₁.tracePairing u = S₂.tracePairing u

/-- Equivalence-relation `Setoid` of `R_N`-trace indistinguishability on filtered dynamical slices. -/
def sliceSetoid (R_N : Type*) [CommRing R_N]
    (Poset : Type*) [Preorder Poset] (Germ Probe : Type*) :
    Setoid (FilteredDynamicalSlice R_N Poset Germ Probe) where
  r := SliceIndistinguishable
  iseqv :=
    { refl := fun _ _ => rfl
      symm := fun h u => (h u).symm
      trans := fun h₁ h₂ u => (h₁ u).trans (h₂ u) }

/-- Quotient space of filtered dynamical slices modulo `R_N`-trace indistinguishability. -/
abbrev FilteredSliceQuot (R_N : Type*) [CommRing R_N]
    (Poset : Type*) [Preorder Poset] (Germ Probe : Type*) : Type _ :=
  Quotient (sliceSetoid R_N Poset Germ Probe)

/-- Base-change projection of a filtered dynamical slice along a counting-ring tower homomorphism
`π : R_high →+* R_low` (such as `R_{N+1} → R_N`). -/
def FilteredDynamicalSlice.mapRing {R_high R_low : Type*} [CommRing R_high] [CommRing R_low]
    (π : R_high →+* R_low) {Poset : Type*} [Preorder Poset] {Germ Probe : Type*}
    (S : FilteredDynamicalSlice R_high Poset Germ Probe) :
    FilteredDynamicalSlice R_low Poset Germ Probe where
  activeCount := S.activeCount
  activeGerms := S.activeGerms
  causalPrefix := S.causalPrefix
  isLowerSet := S.isLowerSet
  scaleRung := S.scaleRung
  tracePairing := fun u => π (S.tracePairing u)

/-- Indistinguishability at a higher counting-ring level `R_high` implies indistinguishability at
every projected level `R_low` along `π : R_high →+* R_low`. -/
theorem sliceIndistinguishable_mapRing {R_high R_low : Type*} [CommRing R_high] [CommRing R_low]
    (π : R_high →+* R_low) {Poset : Type*} [Preorder Poset] {Germ Probe : Type*}
    {S₁ S₂ : FilteredDynamicalSlice R_high Poset Germ Probe}
    (h : SliceIndistinguishable S₁ S₂) :
    SliceIndistinguishable (S₁.mapRing π) (S₂.mapRing π) :=
  fun u => congr_arg π (h u)

/-- First-order `N = 1` dual-number jet constructor `a + b ε ∈ DualNumber R₀` over any commutative
base ring `R₀`, realizing Lawvere's tangent jet algebra (`Categorical Dynamics`, 1979)
algebraically without synthetic-differential-geometry axioms. -/
def lawvereJet {R₀ : Type*} [CommRing R₀] (a b : R₀) : DualNumber R₀ :=
  TrivSqZeroExt.inl a + TrivSqZeroExt.inr b

/-- Square-zero infinitesimal jet law `(DualNumber.eps : DualNumber R₀) ^ 2 = 0` at level `N = 1`. -/
theorem lawvereJet_eps_sq_zero (R₀ : Type*) [CommRing R₀] :
    (DualNumber.eps : DualNumber R₀) ^ 2 = 0 := by
  rw [sq, DualNumber.eps_mul_eps]

/-- Exact first-order Leibniz tangent multiplication law `(a + b ε)(c + d ε) = a c + (a d + b c) ε`
in the `N = 1` dual-number counting ring `DualNumber R₀`. -/
theorem lawvereJet_mul_leibniz {R₀ : Type*} [CommRing R₀] (a b c d : R₀) :
    lawvereJet a b * lawvereJet c d = lawvereJet (a * c) (a * d + b * c) := by
  unfold lawvereJet
  ext <;> simp

end FilteredDynamicalSlices

section CoalgebraIsomorphisms

/-- Bundled `R_N`-coalgebra isomorphism between two `Coalgebra R_N` structures `A` and `B`: an
`R_N`-linear equivalence intertwining both `Coalgebra.counit` and `Coalgebra.comul`. -/
structure CoalgIso (R_N : Type*) [CommRing R_N] (A B : Type*)
    [AddCommGroup A] [AddCommGroup B] [Module R_N A] [Module R_N B]
    [Coalgebra R_N A] [Coalgebra R_N B] extends A ≃ₗ[R_N] B where
  /-- Preservation of the counit `ε_B (e a) = ε_A a`. -/
  counit_eq : ∀ a : A, Coalgebra.counit (R := R_N) (toLinearEquiv a) =
    Coalgebra.counit (R := R_N) a
  /-- Intertwining of comultiplication `(e ⊗ e) (Δ_A a) = Δ_B (e a)`. -/
  comul_eq : ∀ a : A,
    TensorProduct.map toLinearEquiv.toLinearMap toLinearEquiv.toLinearMap
      (Coalgebra.comul (R := R_N) a) =
      Coalgebra.comul (R := R_N) (toLinearEquiv a)

namespace CoalgIso

variable {R_N : Type*} [CommRing R_N]
variable {A B D : Type*} [AddCommGroup A] [AddCommGroup B] [AddCommGroup D]
variable [Module R_N A] [Module R_N B] [Module R_N D]
variable [Coalgebra R_N A] [Coalgebra R_N B] [Coalgebra R_N D]

/-- Reflexive identity `CoalgIso` on an `R_N`-coalgebra `A`. -/
def refl (A : Type*) [AddCommGroup A] [Module R_N A] [Coalgebra R_N A] : CoalgIso R_N A A where
  toLinearEquiv := LinearEquiv.refl R_N A
  counit_eq := fun _ => rfl
  comul_eq := fun a => by simp

/-- Inverse `CoalgIso` of an `R_N`-coalgebra isomorphism `e : CoalgIso R_N A B`. -/
def symm (e : CoalgIso R_N A B) : CoalgIso R_N B A where
  toLinearEquiv := e.toLinearEquiv.symm
  counit_eq := fun b => by
    have h := e.counit_eq (e.toLinearEquiv.symm b)
    rw [LinearEquiv.apply_symm_apply] at h
    exact h.symm
  comul_eq := fun b => by
    have h := e.comul_eq (e.toLinearEquiv.symm b)
    rw [LinearEquiv.apply_symm_apply] at h
    have hmap := congr_arg
      (TensorProduct.map e.toLinearEquiv.symm.toLinearMap e.toLinearEquiv.symm.toLinearMap) h
    rw [← LinearMap.comp_apply, ← TensorProduct.map_comp] at hmap
    have hid : e.toLinearEquiv.symm.toLinearMap.comp e.toLinearEquiv.toLinearMap =
        LinearMap.id := by
      ext x
      exact e.toLinearEquiv.symm_apply_apply x
    rw [hid, TensorProduct.map_id, LinearMap.id_apply] at hmap
    exact hmap.symm

/-- Transitive composition of two `R_N`-coalgebra isomorphisms. -/
def trans (e₁ : CoalgIso R_N A B) (e₂ : CoalgIso R_N B D) : CoalgIso R_N A D where
  toLinearEquiv := e₁.toLinearEquiv.trans e₂.toLinearEquiv
  counit_eq := fun a => by
    change Coalgebra.counit (R := R_N) (e₂.toLinearEquiv (e₁.toLinearEquiv a)) = _
    rw [e₂.counit_eq, e₁.counit_eq]
  comul_eq := fun a => by
    change TensorProduct.map
        (e₂.toLinearEquiv.toLinearMap.comp e₁.toLinearEquiv.toLinearMap)
        (e₂.toLinearEquiv.toLinearMap.comp e₁.toLinearEquiv.toLinearMap)
        (Coalgebra.comul (R := R_N) a) =
      Coalgebra.comul (R := R_N) (e₂.toLinearEquiv (e₁.toLinearEquiv a))
    rw [TensorProduct.map_comp, LinearMap.comp_apply, e₁.comul_eq, e₂.comul_eq]

end CoalgIso

end CoalgebraIsomorphisms

section MatrixCoefficientCoend

universe u

/-- Local observer fiber frame over a small truncated representation category `C` and commutative
counting ring `R_N`: assigns to each object `X : C` an `R_N`-module `objMod X` equipped with an
explicit constructive projective `DualPair` (`H-Proj`), and to each morphism `f : X ⟶ Y` an
`R_N`-linear map `map f` respecting identity and composition. -/
structure LocalObserverFrame (C : Type u) [SmallCategory C] (R_N : Type u) [CommRing R_N] where
  /-- Underlying carrier type of the fiber `R_N`-module at `X : C`. -/
  objMod : C → Type u
  /-- Additive group structure on each fiber `objMod X`. -/
  [objAddCommGroup : ∀ X : C, AddCommGroup (objMod X)]
  /-- `R_N`-module structure on each fiber `objMod X`. -/
  [objModule : ∀ X : C, Module R_N (objMod X)]
  /-- Action of morphisms `X ⟶ Y` on fiber modules. -/
  map : ∀ {X Y : C}, (X ⟶ Y) → (objMod X →ₗ[R_N] objMod Y)
  /-- Functoriality on identity morphisms. -/
  map_id : ∀ X : C, map (𝟙 X) = LinearMap.id
  /-- Functoriality on composite morphisms. -/
  map_comp : ∀ {X Y Z : C} (f : X ⟶ Y) (g : Y ⟶ Z), map (f ≫ g) = (map g).comp (map f)
  /-- Constructive projective dual pair (`H-Proj`) on each fiber `objMod X`. -/
  dualPair : ∀ X : C, DualPair R_N (objMod X)

attribute [instance] LocalObserverFrame.objAddCommGroup LocalObserverFrame.objModule

variable {C : Type u} [SmallCategory C] {R_N : Type u} [CommRing R_N]

/-- Raw unquotiented direct sum `Π₀ X : C, F(X) ⊗_{R_N} F(X)^∨` of matrix-coefficient tensors. -/
abbrev RawMatrixCoeffs (F : LocalObserverFrame C R_N) : Type u :=
  Π₀ X : C, (F.objMod X ⊗[R_N] Module.Dual R_N (F.objMod X))

section DecidableCategory

variable [DecidableEq C]

/-- Inclusion of a single summand `F(X) ⊗_{R_N} F(X)^∨` into `RawMatrixCoeffs F`. -/
def rawLof (F : LocalObserverFrame C R_N) (X : C) :
    (F.objMod X ⊗[R_N] Module.Dual R_N (F.objMod X)) →ₗ[R_N] RawMatrixCoeffs F :=
  DFinsupp.lsingle (R := R_N) (M := fun Y => F.objMod Y ⊗[R_N] Module.Dual R_N (F.objMod Y)) X

/-- Generating set of coend dinaturality relations `x ⊗ (φ ∘ F(f)) - F(f)(x) ⊗ φ` in
`RawMatrixCoeffs F`. -/
def coendRelSet (F : LocalObserverFrame C R_N) : Set (RawMatrixCoeffs F) :=
  { z | ∃ (X Y : C) (f : X ⟶ Y) (φ : Module.Dual R_N (F.objMod Y)) (x : F.objMod X),
      z = rawLof F X (x ⊗ₜ[R_N] (φ.comp (F.map f))) - rawLof F Y ((F.map f x) ⊗ₜ[R_N] φ) }

/-- Submodule of `RawMatrixCoeffs F` spanned by all coend dinaturality relations. -/
def coendRel (F : LocalObserverFrame C R_N) : Submodule R_N (RawMatrixCoeffs F) :=
  Submodule.span R_N (coendRelSet F)

/-- Truncated Ulbrich–Schauenburg matrix-coefficient coend
`C_a = ∫^{X ∈ C} F(X)^∨ ⊗_{R_N} F(X)` constructed as an explicit `R_N`-module quotient. -/
def MatrixCoeffCoend (F : LocalObserverFrame C R_N) : Type u :=
  RawMatrixCoeffs F ⧸ coendRel F

/-- Canonical `AddCommGroup` structure on `MatrixCoeffCoend F`. -/
instance instAddCommGroupMatrixCoeffCoend (F : LocalObserverFrame C R_N) :
    AddCommGroup (MatrixCoeffCoend F) :=
  Submodule.Quotient.addCommGroup (coendRel F)

/-- Canonical `Module R_N` structure on `MatrixCoeffCoend F`. -/
instance instModuleMatrixCoeffCoend (F : LocalObserverFrame C R_N) :
    Module R_N (MatrixCoeffCoend F) :=
  Submodule.Quotient.module (coendRel F)

/-- Canonical matrix-coefficient generator `[φ ⊗ x]_X` in `MatrixCoeffCoend F`. -/
def coendMk (F : LocalObserverFrame C R_N) (X : C)
    (φ : Module.Dual R_N (F.objMod X)) (x : F.objMod X) : MatrixCoeffCoend F :=
  (coendRel F).mkQ (rawLof F X (x ⊗ₜ[R_N] φ))

/-- Bilinear constructor `φ ↦ x ↦ coendMk F X φ x` at fixed object `X : C`. -/
def coendMkBil (F : LocalObserverFrame C R_N) (X : C) :
    Module.Dual R_N (F.objMod X) →ₗ[R_N] F.objMod X →ₗ[R_N] MatrixCoeffCoend F :=
  { toFun := fun φ =>
      { toFun := fun x => coendMk F X φ x
        map_add' := fun x₁ x₂ => by
          unfold coendMk
          rw [TensorProduct.add_tmul, map_add, map_add]
          rfl
        map_smul' := fun r x => by
          unfold coendMk
          rw [TensorProduct.smul_tmul, TensorProduct.tmul_smul, map_smul, map_smul,
            RingHom.id_apply]
          rfl }
    map_add' := fun φ₁ φ₂ => by
      ext x
      simp only [LinearMap.coe_mk, AddHom.coe_mk, LinearMap.add_apply]
      unfold coendMk
      rw [TensorProduct.tmul_add, map_add, map_add]
      rfl
    map_smul' := fun r φ => by
      ext x
      simp only [LinearMap.coe_mk, AddHom.coe_mk, LinearMap.smul_apply, RingHom.id_apply]
      unfold coendMk
      rw [TensorProduct.tmul_smul, map_smul, map_smul]
      rfl }

/-- Agreement of `coendMkBil` with `coendMk`. -/
@[simp]
theorem coendMkBil_apply (F : LocalObserverFrame C R_N) (X : C)
    (φ : Module.Dual R_N (F.objMod X)) (x : F.objMod X) :
    coendMkBil F X φ x = coendMk F X φ x :=
  rfl

/-- Dinaturality of matrix-coefficient generators in `MatrixCoeffCoend F`:
`[(φ ∘ F(f)) ⊗ x]_X = [φ ⊗ F(f)(x)]_Y` for every morphism `f : X ⟶ Y`. -/
theorem coendMk_dinatural (F : LocalObserverFrame C R_N) {X Y : C} (f : X ⟶ Y)
    (φ : Module.Dual R_N (F.objMod Y)) (x : F.objMod X) :
    coendMk F X (φ.comp (F.map f)) x = coendMk F Y φ (F.map f x) := by
  change (coendRel F).mkQ (rawLof F X (x ⊗ₜ[R_N] (φ.comp (F.map f)))) =
    (coendRel F).mkQ (rawLof F Y ((F.map f x) ⊗ₜ[R_N] φ))
  rw [← sub_eq_zero, ← map_sub]
  refine (Submodule.Quotient.mk_eq_zero (coendRel F)).mpr ?_
  exact Submodule.subset_span ⟨X, Y, f, φ, x, rfl⟩

/-- Left finite-sum linearity of `coendMk` in the dual functional argument. -/
theorem coendMk_sum_left (F : LocalObserverFrame C R_N) (X : C) {ι : Type*} (s : Finset ι)
    (Φ : ι → Module.Dual R_N (F.objMod X)) (x : F.objMod X) :
    coendMk F X (∑ i ∈ s, Φ i) x = ∑ i ∈ s, coendMk F X (Φ i) x := by
  change coendMkBil F X (∑ i ∈ s, Φ i) x = _
  rw [map_sum, LinearMap.sum_apply]
  rfl

/-- Right finite-sum linearity of `coendMk` in the state argument. -/
theorem coendMk_sum_right (F : LocalObserverFrame C R_N) (X : C) {ι : Type*} (s : Finset ι)
    (φ : Module.Dual R_N (F.objMod X)) (v : ι → F.objMod X) :
    coendMk F X φ (∑ i ∈ s, v i) = ∑ i ∈ s, coendMk F X φ (v i) := by
  change coendMkBil F X φ (∑ i ∈ s, v i) = _
  rw [map_sum]
  rfl

/-- Left scalar linearity of `coendMk` in the dual functional argument. -/
theorem coendMk_smul_left (F : LocalObserverFrame C R_N) (X : C) (r : R_N)
    (φ : Module.Dual R_N (F.objMod X)) (x : F.objMod X) :
    coendMk F X (r • φ) x = r • coendMk F X φ x := by
  change coendMkBil F X (r • φ) x = _
  rw [map_smul, LinearMap.smul_apply]
  rfl

/-- Right scalar linearity of `coendMk` in the state argument. -/
theorem coendMk_smul_right (F : LocalObserverFrame C R_N) (X : C) (r : R_N)
    (φ : Module.Dual R_N (F.objMod X)) (x : F.objMod X) :
    coendMk F X φ (r • x) = r • coendMk F X φ x := by
  change coendMkBil F X φ (r • x) = _
  rw [map_smul]
  rfl

/-- Universal extensionality principle for linear maps out of `MatrixCoeffCoend F`: two `R_N`-linear
maps out of `MatrixCoeffCoend F` are equal whenever they agree on all `coendMk F X φ x`. -/
theorem coend_hom_ext {F : LocalObserverFrame C R_N} {N : Type*} [AddCommGroup N] [Module R_N N]
    {g₁ g₂ : MatrixCoeffCoend F →ₗ[R_N] N}
    (h : ∀ (X : C) (φ : Module.Dual R_N (F.objMod X)) (x : F.objMod X),
      g₁ (coendMk F X φ x) = g₂ (coendMk F X φ x)) : g₁ = g₂ := by
  apply Submodule.linearMap_qext
  apply DFinsupp.lhom_ext'
  intro X
  apply TensorProduct.ext'
  intro x φ
  exact h X φ x

/-- Universal descent constructor out of `MatrixCoeffCoend F`: a family of bilinear maps
`B X : Dual (F(X)) →ₗ F(X) →ₗ N` satisfying dinaturality descends uniquely to an `R_N`-linear map
`MatrixCoeffCoend F →ₗ[R_N] N`. -/
def coendLift (F : LocalObserverFrame C R_N) {N : Type*} [AddCommGroup N] [Module R_N N]
    (B : ∀ X : C, Module.Dual R_N (F.objMod X) →ₗ[R_N] F.objMod X →ₗ[R_N] N)
    (hdinat : ∀ {X Y : C} (f : X ⟶ Y) (φ : Module.Dual R_N (F.objMod Y)) (x : F.objMod X),
      B X (φ.comp (F.map f)) x = B Y φ (F.map f x)) :
    MatrixCoeffCoend F →ₗ[R_N] N :=
  show RawMatrixCoeffs F ⧸ coendRel F →ₗ[R_N] N from
  (coendRel F).liftQ
    (DFinsupp.lsum ℕ (fun X => TensorProduct.lift (B X).flip))
    (by
      rw [coendRel, Submodule.span_le]
      rintro z ⟨X, Y, f, φ, x, rfl⟩
      simp only [SetLike.mem_coe, LinearMap.mem_ker, map_sub]
      unfold rawLof
      rw [DFinsupp.lsingle_apply, DFinsupp.lsingle_apply,
        DFinsupp.lsum_single, DFinsupp.lsum_single,
        TensorProduct.lift.tmul, TensorProduct.lift.tmul,
        LinearMap.flip_apply, LinearMap.flip_apply, hdinat f φ x, sub_self])

/-- Evaluation of `coendLift` on a generator `coendMk F X φ x`. -/
@[simp]
theorem coendLift_mk (F : LocalObserverFrame C R_N) {N : Type*} [AddCommGroup N] [Module R_N N]
    (B : ∀ X : C, Module.Dual R_N (F.objMod X) →ₗ[R_N] F.objMod X →ₗ[R_N] N)
    (hdinat : ∀ {X Y : C} (f : X ⟶ Y) (φ : Module.Dual R_N (F.objMod Y)) (x : F.objMod X),
      B X (φ.comp (F.map f)) x = B Y φ (F.map f x))
    (X : C) (φ : Module.Dual R_N (F.objMod X)) (x : F.objMod X) :
    coendLift F B hdinat (coendMk F X φ x) = B X φ x := by
  unfold coendLift coendMk rawLof
  change DFinsupp.lsum ℕ (fun Y => TensorProduct.lift (B Y).flip)
      (DFinsupp.single X (x ⊗ₜ[R_N] φ)) = B X φ x
  rw [DFinsupp.lsum_single, TensorProduct.lift.tmul, LinearMap.flip_apply]

/-- Counit `ε_a : MatrixCoeffCoend F →ₗ[R_N] R_N` induced by trace evaluation `φ ⊗ x ↦ φ(x)`. -/
def coendCounit (F : LocalObserverFrame C R_N) : MatrixCoeffCoend F →ₗ[R_N] R_N :=
  coendLift F (fun _ => LinearMap.id) (fun _ _ _ => rfl)

/-- Action of `coendCounit` on a generator `coendMk F X φ x`. -/
@[simp]
theorem coendCounit_mk (F : LocalObserverFrame C R_N) (X : C)
    (φ : Module.Dual R_N (F.objMod X)) (x : F.objMod X) :
    coendCounit F (coendMk F X φ x) = φ x := by
  unfold coendCounit coendLift coendMk rawLof
  erw [Submodule.liftQ_apply, DFinsupp.lsingle_apply, DFinsupp.lsum_single,
    TensorProduct.lift.tmul, LinearMap.flip_apply]

/-- Bilinear component `φ ↦ x ↦ ∑ i, [φ ⊗ e_i]_X ⊗ [e_i^∨ ⊗ x]_X` defining comultiplication at
object `X : C` via a projective `DualPair` `P`. -/
def comulComponent (F : LocalObserverFrame C R_N) (X : C) (P : DualPair R_N (F.objMod X)) :
    Module.Dual R_N (F.objMod X) →ₗ[R_N] F.objMod X →ₗ[R_N]
      (MatrixCoeffCoend F ⊗[R_N] MatrixCoeffCoend F) :=
  ∑ i : Fin P.rank,
    ((TensorProduct.mk R_N (MatrixCoeffCoend F) (MatrixCoeffCoend F)).compl₁₂
      ((coendMkBil F X).flip (P.basisElem i))
      (coendMkBil F X (P.dualFunctional i)))

/-- Evaluation of `comulComponent` on `(φ, x)`. -/
@[simp]
theorem comulComponent_apply (F : LocalObserverFrame C R_N) (X : C)
    (P : DualPair R_N (F.objMod X))
    (φ : Module.Dual R_N (F.objMod X)) (x : F.objMod X) :
    comulComponent F X P φ x =
      ∑ i : Fin P.rank,
        coendMk F X φ (P.basisElem i) ⊗ₜ[R_N] coendMk F X (P.dualFunctional i) x := by
  unfold comulComponent
  simp [LinearMap.sum_apply]

/-- Dinaturality and dual-pair independence of `comulComponent`: for any morphism `f : X ⟶ Y` and
any projective dual pairs `P_X` on `F(X)` and `P_Y` on `F(Y)`,
`comulComponent F X P_X (φ ∘ F(f)) x = comulComponent F Y P_Y φ (F(f) x)`. -/
theorem comulComponent_dinatural_any_pair (F : LocalObserverFrame C R_N) {X Y : C} (f : X ⟶ Y)
    (P_X : DualPair R_N (F.objMod X)) (P_Y : DualPair R_N (F.objMod Y))
    (φ : Module.Dual R_N (F.objMod Y)) (x : F.objMod X) :
    comulComponent F X P_X (φ.comp (F.map f)) x =
      comulComponent F Y P_Y φ (F.map f x) := by
  rw [comulComponent_apply, comulComponent_apply]
  have hstep1 :
      ∑ i : Fin P_X.rank,
          coendMk F X (φ.comp (F.map f)) (P_X.basisElem i) ⊗ₜ[R_N]
            coendMk F X (P_X.dualFunctional i) x =
        ∑ i : Fin P_X.rank,
          coendMk F Y φ (F.map f (P_X.basisElem i)) ⊗ₜ[R_N]
            coendMk F X (P_X.dualFunctional i) x := by
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [coendMk_dinatural]
  rw [hstep1]
  have hstep2 : ∀ i : Fin P_X.rank,
      coendMk F Y φ (F.map f (P_X.basisElem i)) ⊗ₜ[R_N] coendMk F X (P_X.dualFunctional i) x =
        ∑ j : Fin P_Y.rank,
          coendMk F Y φ (P_Y.basisElem j) ⊗ₜ[R_N]
            ((P_Y.dualFunctional j (F.map f (P_X.basisElem i))) •
              coendMk F X (P_X.dualFunctional i) x) := by
    intro i
    conv_lhs => rw [← P_Y.snake_right (F.map f (P_X.basisElem i))]
    rw [coendMk_sum_right, TensorProduct.sum_tmul]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [coendMk_smul_right, TensorProduct.smul_tmul]
  simp_rw [hstep2]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [← TensorProduct.tmul_sum]
  congr 1
  simp_rw [← coendMk_smul_left, ← coendMk_sum_left]
  have hsnake :
      ∑ i : Fin P_X.rank,
          (((P_Y.dualFunctional j).comp (F.map f)) (P_X.basisElem i)) • P_X.dualFunctional i =
        (P_Y.dualFunctional j).comp (F.map f) :=
    P_X.snake_left ((P_Y.dualFunctional j).comp (F.map f))
  change coendMk F X
      (∑ i : Fin P_X.rank,
        (((P_Y.dualFunctional j).comp (F.map f)) (P_X.basisElem i)) • P_X.dualFunctional i) x = _
  rw [hsnake, coendMk_dinatural]

/-- Intrinsic independence of `comulComponent` from the choice of projective `DualPair` on `F(X)`. -/
theorem comulComponent_pair_indep (F : LocalObserverFrame C R_N) (X : C)
    (P₁ P₂ : DualPair R_N (F.objMod X))
    (φ : Module.Dual R_N (F.objMod X)) (x : F.objMod X) :
    comulComponent F X P₁ φ x = comulComponent F X P₂ φ x := by
  have h := comulComponent_dinatural_any_pair F (𝟙 X) P₁ P₂ φ x
  rw [F.map_id, LinearMap.comp_id, LinearMap.id_apply] at h
  exact h

/-- Comultiplication `Δ_a : MatrixCoeffCoend F →ₗ[R_N] MatrixCoeffCoend F ⊗[R_N] MatrixCoeffCoend F`
on the matrix-coefficient coend. -/
def coendComul (F : LocalObserverFrame C R_N) :
    MatrixCoeffCoend F →ₗ[R_N] (MatrixCoeffCoend F ⊗[R_N] MatrixCoeffCoend F) :=
  coendLift F (fun X => comulComponent F X (F.dualPair X))
    (fun f φ x => comulComponent_dinatural_any_pair F f (F.dualPair _) (F.dualPair _) φ x)

/-- Action of `coendComul` on a generator `coendMk F X φ x` with respect to ANY projective
`DualPair` `P` on `F(X)`. -/
theorem coendComul_mk_any_pair (F : LocalObserverFrame C R_N) (X : C)
    (P : DualPair R_N (F.objMod X))
    (φ : Module.Dual R_N (F.objMod X)) (x : F.objMod X) :
    coendComul F (coendMk F X φ x) =
      ∑ i : Fin P.rank,
        coendMk F X φ (P.basisElem i) ⊗ₜ[R_N] coendMk F X (P.dualFunctional i) x := by
  have hmk : coendComul F (coendMk F X φ x) = comulComponent F X (F.dualPair X) φ x := by
    unfold coendComul coendLift coendMk rawLof
    erw [Submodule.liftQ_apply, DFinsupp.lsingle_apply, DFinsupp.lsum_single,
      TensorProduct.lift.tmul, LinearMap.flip_apply]
  rw [hmk, comulComponent_pair_indep F X (F.dualPair X) P φ x, comulComponent_apply]

/-- Action of `coendComul` on a generator `coendMk F X φ x`. -/
@[simp]
theorem coendComul_mk (F : LocalObserverFrame C R_N) (X : C)
    (φ : Module.Dual R_N (F.objMod X)) (x : F.objMod X) :
    coendComul F (coendMk F X φ x) =
      ∑ i : Fin (F.dualPair X).rank,
        coendMk F X φ ((F.dualPair X).basisElem i) ⊗ₜ[R_N]
          coendMk F X ((F.dualPair X).dualFunctional i) x :=
  coendComul_mk_any_pair F X (F.dualPair X) φ x

/-- Coassociativity of `coendComul` on `MatrixCoeffCoend F`. -/
theorem coend_coassoc (F : LocalObserverFrame C R_N) :
    TensorProduct.assoc R_N (MatrixCoeffCoend F) (MatrixCoeffCoend F) (MatrixCoeffCoend F) ∘ₗ
        (coendComul F).rTensor (MatrixCoeffCoend F) ∘ₗ coendComul F =
      (coendComul F).lTensor (MatrixCoeffCoend F) ∘ₗ coendComul F := by
  apply coend_hom_ext
  intro X φ x
  simp only [LinearMap.comp_apply, coendComul_mk, map_sum, LinearMap.rTensor_tmul,
    LinearMap.lTensor_tmul, TensorProduct.sum_tmul, TensorProduct.tmul_sum,
    LinearEquiv.coe_coe, TensorProduct.assoc_tmul]
  rw [Finset.sum_comm]

/-- Left counitality `(ε_a ⊗ id) ∘ Δ_a = 1 ⊗ id` on `MatrixCoeffCoend F`. -/
theorem coend_rTensor_counit_comul (F : LocalObserverFrame C R_N) :
    (coendCounit F).rTensor (MatrixCoeffCoend F) ∘ₗ coendComul F =
      TensorProduct.mk R_N R_N (MatrixCoeffCoend F) 1 := by
  apply coend_hom_ext
  intro X φ x
  simp only [LinearMap.comp_apply, coendComul_mk, map_sum, LinearMap.rTensor_tmul,
    coendCounit_mk, TensorProduct.mk_apply]
  have hsmul : ∀ i : Fin (F.dualPair X).rank,
      (φ ((F.dualPair X).basisElem i)) ⊗ₜ[R_N]
          coendMk F X ((F.dualPair X).dualFunctional i) x =
        (1 : R_N) ⊗ₜ[R_N]
          ((φ ((F.dualPair X).basisElem i)) •
            coendMk F X ((F.dualPair X).dualFunctional i) x) := by
    intro i
    rw [← TensorProduct.smul_tmul, smul_eq_mul, mul_one]
  simp_rw [hsmul, ← TensorProduct.tmul_sum, ← coendMk_smul_left, ← coendMk_sum_left,
    (F.dualPair X).snake_left φ]

/-- Right counitality `(id ⊗ ε_a) ∘ Δ_a = id ⊗ 1` on `MatrixCoeffCoend F`. -/
theorem coend_lTensor_counit_comul (F : LocalObserverFrame C R_N) :
    (coendCounit F).lTensor (MatrixCoeffCoend F) ∘ₗ coendComul F =
      (TensorProduct.mk R_N (MatrixCoeffCoend F) R_N).flip 1 := by
  apply coend_hom_ext
  intro X φ x
  simp only [LinearMap.comp_apply, coendComul_mk, map_sum, LinearMap.lTensor_tmul,
    coendCounit_mk, LinearMap.flip_apply, TensorProduct.mk_apply]
  have hsmul : ∀ i : Fin (F.dualPair X).rank,
      coendMk F X φ ((F.dualPair X).basisElem i) ⊗ₜ[R_N]
          ((F.dualPair X).dualFunctional i x) =
        (((F.dualPair X).dualFunctional i x) •
          coendMk F X φ ((F.dualPair X).basisElem i)) ⊗ₜ[R_N] (1 : R_N) := by
    intro i
    rw [TensorProduct.smul_tmul, smul_eq_mul, mul_one]
  simp_rw [hsmul, ← TensorProduct.sum_tmul, ← coendMk_smul_right, ← coendMk_sum_right,
    (F.dualPair X).snake_right x]

/-- Constructive `CoalgebraStruct R_N` instance on `MatrixCoeffCoend F`. -/
instance instCoalgebraStructMatrixCoeffCoend (F : LocalObserverFrame C R_N) :
    CoalgebraStruct R_N (MatrixCoeffCoend F) where
  comul := coendComul F
  counit := coendCounit F

/-- Constructive Mathlib `Coalgebra R_N` instance on the truncated matrix-coefficient coend
`MatrixCoeffCoend F`. -/
instance instCoalgebraMatrixCoeffCoend (F : LocalObserverFrame C R_N) :
    Coalgebra R_N (MatrixCoeffCoend F) where
  coassoc := coend_coassoc F
  rTensor_counit_comp_comul := coend_rTensor_counit_comul F
  lTensor_counit_comp_comul := coend_lTensor_counit_comul F

end DecidableCategory

/-- Graded tensor-product pairing data between truncated local observer frames `(F₁, F₂) → F₁₂`
(representing Peter–Weyl truncation stages `(C_{≤ J₁}, C_{≤ J₂}) → C_{≤ J₁ + J₂}`). -/
structure GradedCoendPairing
    {C₁ C₂ C₁₂ : Type u} [SmallCategory C₁] [SmallCategory C₂] [SmallCategory C₁₂]
    (F₁ : LocalObserverFrame C₁ R_N) (F₂ : LocalObserverFrame C₂ R_N)
    (F₁₂ : LocalObserverFrame C₁₂ R_N) where
  /-- Object tensor product `C₁ → C₂ → C₁₂`. -/
  pairObj : C₁ → C₂ → C₁₂
  /-- Left morphism functoriality `(X₁ ⟶ Y₁) → (pairObj X₁ X₂ ⟶ pairObj Y₁ X₂)`. -/
  mapLeft : ∀ {X₁ Y₁ : C₁}, (X₁ ⟶ Y₁) → ∀ (X₂ : C₂), pairObj X₁ X₂ ⟶ pairObj Y₁ X₂
  /-- Right morphism functoriality `(X₂ ⟶ Y₂) → (pairObj X₁ X₂ ⟶ pairObj X₁ Y₂)`. -/
  mapRight : ∀ (X₁ : C₁) {X₂ Y₂ : C₂}, (X₂ ⟶ Y₂) → (pairObj X₁ X₂ ⟶ pairObj X₁ Y₂)
  /-- Bilinear state multiplication `F₁(X₁) →ₗ F₂(X₂) →ₗ F₁₂(pairObj X₁ X₂)`. -/
  mulMod : ∀ (X₁ : C₁) (X₂ : C₂),
    F₁.objMod X₁ →ₗ[R_N] F₂.objMod X₂ →ₗ[R_N] F₁₂.objMod (pairObj X₁ X₂)
  /-- Bilinear dual-functional multiplication `F₁(X₁)^∨ →ₗ F₂(X₂)^∨ →ₗ F₁₂(pairObj X₁ X₂)^∨`. -/
  mulDual : ∀ (X₁ : C₁) (X₂ : C₂),
    Module.Dual R_N (F₁.objMod X₁) →ₗ[R_N] Module.Dual R_N (F₂.objMod X₂) →ₗ[R_N]
      Module.Dual R_N (F₁₂.objMod (pairObj X₁ X₂))
  /-- Left naturality of `mulMod`. -/
  mulMod_natural_left : ∀ {X₁ Y₁ : C₁} (f₁ : X₁ ⟶ Y₁) (X₂ : C₂)
    (x₁ : F₁.objMod X₁) (x₂ : F₂.objMod X₂),
    mulMod Y₁ X₂ (F₁.map f₁ x₁) x₂ = F₁₂.map (mapLeft f₁ X₂) (mulMod X₁ X₂ x₁ x₂)
  /-- Right naturality of `mulMod`. -/
  mulMod_natural_right : ∀ (X₁ : C₁) {X₂ Y₂ : C₂} (f₂ : X₂ ⟶ Y₂)
    (x₁ : F₁.objMod X₁) (x₂ : F₂.objMod X₂),
    mulMod X₁ Y₂ x₁ (F₂.map f₂ x₂) = F₁₂.map (mapRight X₁ f₂) (mulMod X₁ X₂ x₁ x₂)
  /-- Left contravariant naturality of `mulDual`. -/
  mulDual_natural_left : ∀ {X₁ Y₁ : C₁} (f₁ : X₁ ⟶ Y₁) (X₂ : C₂)
    (φ₁ : Module.Dual R_N (F₁.objMod Y₁)) (φ₂ : Module.Dual R_N (F₂.objMod X₂)),
    mulDual X₁ X₂ (φ₁.comp (F₁.map f₁)) φ₂ =
      (mulDual Y₁ X₂ φ₁ φ₂).comp (F₁₂.map (mapLeft f₁ X₂))
  /-- Right contravariant naturality of `mulDual`. -/
  mulDual_natural_right : ∀ (X₁ : C₁) {X₂ Y₂ : C₂} (f₂ : X₂ ⟶ Y₂)
    (φ₁ : Module.Dual R_N (F₁.objMod X₁)) (φ₂ : Module.Dual R_N (F₂.objMod Y₂)),
    mulDual X₁ X₂ φ₁ (φ₂.comp (F₂.map f₂)) =
      (mulDual X₁ Y₂ φ₁ φ₂).comp (F₁₂.map (mapRight X₁ f₂))
  /-- Trace multiplicativity `(φ₁ ⋆ φ₂)(x₁ ⋆ x₂) = φ₁(x₁) * φ₂(x₂)`. -/
  counit_mul : ∀ (X₁ : C₁) (X₂ : C₂)
    (φ₁ : Module.Dual R_N (F₁.objMod X₁)) (φ₂ : Module.Dual R_N (F₂.objMod X₂))
    (x₁ : F₁.objMod X₁) (x₂ : F₂.objMod X₂),
    mulDual X₁ X₂ φ₁ φ₂ (mulMod X₁ X₂ x₁ x₂) = φ₁ x₁ * φ₂ x₂

/-- Inner linear map `MatrixCoeffCoend F₂ →ₗ[R_N] MatrixCoeffCoend F₁₂` at fixed `(X₁, φ₁, x₁)`. -/
def gradedCoendInner
    {C₁ C₂ C₁₂ : Type u} [SmallCategory C₁] [SmallCategory C₂] [SmallCategory C₁₂]
    [DecidableEq C₂] [DecidableEq C₁₂]
    {F₁ : LocalObserverFrame C₁ R_N} {F₂ : LocalObserverFrame C₂ R_N}
    {F₁₂ : LocalObserverFrame C₁₂ R_N}
    (G : GradedCoendPairing F₁ F₂ F₁₂)
    (X₁ : C₁) (φ₁ : Module.Dual R_N (F₁.objMod X₁)) (x₁ : F₁.objMod X₁) :
    MatrixCoeffCoend F₂ →ₗ[R_N] MatrixCoeffCoend F₁₂ :=
  coendLift F₂
    (fun X₂ =>
      ((coendMkBil F₁₂ (G.pairObj X₁ X₂)).comp
        (G.mulDual X₁ X₂ φ₁)).compl₂ (G.mulMod X₁ X₂ x₁))
    (fun {_ _} f₂ φ₂ x₂ => by
      simp only [LinearMap.compl₂_apply, LinearMap.comp_apply, coendMkBil_apply]
      rw [G.mulDual_natural_right, coendMk_dinatural, G.mulMod_natural_right])

/-- Evaluation of `gradedCoendInner` on a generator `coendMk F₂ X₂ φ₂ x₂`. -/
@[simp]
theorem gradedCoendInner_mk
    {C₁ C₂ C₁₂ : Type u} [SmallCategory C₁] [SmallCategory C₂] [SmallCategory C₁₂]
    [DecidableEq C₂] [DecidableEq C₁₂]
    {F₁ : LocalObserverFrame C₁ R_N} {F₂ : LocalObserverFrame C₂ R_N}
    {F₁₂ : LocalObserverFrame C₁₂ R_N}
    (G : GradedCoendPairing F₁ F₂ F₁₂)
    (X₁ : C₁) (φ₁ : Module.Dual R_N (F₁.objMod X₁)) (x₁ : F₁.objMod X₁)
    (X₂ : C₂) (φ₂ : Module.Dual R_N (F₂.objMod X₂)) (x₂ : F₂.objMod X₂) :
    gradedCoendInner G X₁ φ₁ x₁ (coendMk F₂ X₂ φ₂ x₂) =
      coendMk F₁₂ (G.pairObj X₁ X₂) (G.mulDual X₁ X₂ φ₁ φ₂) (G.mulMod X₁ X₂ x₁ x₂) := by
  unfold gradedCoendInner coendLift coendMk rawLof
  erw [Submodule.liftQ_apply, DFinsupp.lsingle_apply, DFinsupp.lsum_single,
    TensorProduct.lift.tmul, LinearMap.flip_apply]

/-- Outer `MatrixCoeffCoend F₁ →ₗ[R_N] MatrixCoeffCoend F₂ →ₗ[R_N] MatrixCoeffCoend F₁₂` map
currying `gradedCoendMul`. -/
def gradedCoendOuter
    {C₁ C₂ C₁₂ : Type u} [SmallCategory C₁] [SmallCategory C₂] [SmallCategory C₁₂]
    [DecidableEq C₁] [DecidableEq C₂] [DecidableEq C₁₂]
    {F₁ : LocalObserverFrame C₁ R_N} {F₂ : LocalObserverFrame C₂ R_N}
    {F₁₂ : LocalObserverFrame C₁₂ R_N}
    (G : GradedCoendPairing F₁ F₂ F₁₂) :
    MatrixCoeffCoend F₁ →ₗ[R_N] MatrixCoeffCoend F₂ →ₗ[R_N] MatrixCoeffCoend F₁₂ :=
  coendLift F₁
    (fun X₁ =>
      { toFun := fun φ₁ =>
          { toFun := fun x₁ => gradedCoendInner G X₁ φ₁ x₁
            map_add' := fun x₁ x₁' => by
              apply coend_hom_ext
              intro X₂ φ₂ x₂
              simp only [LinearMap.add_apply, gradedCoendInner_mk, map_add]
              change coendMkBil F₁₂ (G.pairObj X₁ X₂) (G.mulDual X₁ X₂ φ₁ φ₂)
                  (G.mulMod X₁ X₂ x₁ x₂ + G.mulMod X₁ X₂ x₁' x₂) = _
              rw [map_add]
              rfl
            map_smul' := fun r x₁ => by
              apply coend_hom_ext
              intro X₂ φ₂ x₂
              simp only [RingHom.id_apply, LinearMap.smul_apply, gradedCoendInner_mk, map_smul,
                coendMk_smul_right] }
        map_add' := fun φ₁ φ₁' => by
          ext x₁ : 1
          apply coend_hom_ext
          intro X₂ φ₂ x₂
          simp only [LinearMap.coe_mk, AddHom.coe_mk, LinearMap.add_apply, gradedCoendInner_mk,
            map_add]
          change coendMkBil F₁₂ (G.pairObj X₁ X₂)
              (G.mulDual X₁ X₂ φ₁ φ₂ + G.mulDual X₁ X₂ φ₁' φ₂) (G.mulMod X₁ X₂ x₁ x₂) = _
          rw [map_add, LinearMap.add_apply]
          rfl
        map_smul' := fun r φ₁ => by
          ext x₁ : 1
          apply coend_hom_ext
          intro X₂ φ₂ x₂
          simp only [LinearMap.coe_mk, AddHom.coe_mk, RingHom.id_apply, LinearMap.smul_apply,
            gradedCoendInner_mk, map_smul, coendMk_smul_left] })
    (fun {_ _} f₁ φ₁ x₁ => by
      apply coend_hom_ext
      intro X₂ φ₂ x₂
      simp only [LinearMap.coe_mk, AddHom.coe_mk, gradedCoendInner_mk]
      rw [G.mulDual_natural_left, coendMk_dinatural, G.mulMod_natural_left])

/-- Evaluation of `gradedCoendOuter` on a generator `coendMk F₁ X₁ φ₁ x₁`. -/
@[simp]
theorem gradedCoendOuter_mk
    {C₁ C₂ C₁₂ : Type u} [SmallCategory C₁] [SmallCategory C₂] [SmallCategory C₁₂]
    [DecidableEq C₁] [DecidableEq C₂] [DecidableEq C₁₂]
    {F₁ : LocalObserverFrame C₁ R_N} {F₂ : LocalObserverFrame C₂ R_N}
    {F₁₂ : LocalObserverFrame C₁₂ R_N}
    (G : GradedCoendPairing F₁ F₂ F₁₂)
    (X₁ : C₁) (φ₁ : Module.Dual R_N (F₁.objMod X₁)) (x₁ : F₁.objMod X₁) :
    gradedCoendOuter (F₂ := F₂) G (coendMk F₁ X₁ φ₁ x₁) = gradedCoendInner G X₁ φ₁ x₁ := by
  unfold gradedCoendOuter coendLift coendMk rawLof
  erw [Submodule.liftQ_apply, DFinsupp.lsingle_apply, DFinsupp.lsum_single,
    TensorProduct.lift.tmul, LinearMap.flip_apply]
  rfl

/-- Graded matrix-coefficient multiplication
`μ_{J₁, J₂} : MatrixCoeffCoend F₁ ⊗[R_N] MatrixCoeffCoend F₂ →ₗ[R_N] MatrixCoeffCoend F₁₂`
connecting finite Peter–Weyl truncation stages without claiming a single ungraded bialgebra on a
fixed finite truncation. -/
def gradedCoendMul
    {C₁ C₂ C₁₂ : Type u} [SmallCategory C₁] [SmallCategory C₂] [SmallCategory C₁₂]
    [DecidableEq C₁] [DecidableEq C₂] [DecidableEq C₁₂]
    {F₁ : LocalObserverFrame C₁ R_N} {F₂ : LocalObserverFrame C₂ R_N}
    {F₁₂ : LocalObserverFrame C₁₂ R_N}
    (G : GradedCoendPairing F₁ F₂ F₁₂) :
    (MatrixCoeffCoend F₁ ⊗[R_N] MatrixCoeffCoend F₂) →ₗ[R_N] MatrixCoeffCoend F₁₂ :=
  TensorProduct.lift (gradedCoendOuter G)

/-- Evaluation of `gradedCoendMul` on a pure tensor of matrix-coefficient generators. -/
@[simp]
theorem gradedCoendMul_mk_tmul
    {C₁ C₂ C₁₂ : Type u} [SmallCategory C₁] [SmallCategory C₂] [SmallCategory C₁₂]
    [DecidableEq C₁] [DecidableEq C₂] [DecidableEq C₁₂]
    {F₁ : LocalObserverFrame C₁ R_N} {F₂ : LocalObserverFrame C₂ R_N}
    {F₁₂ : LocalObserverFrame C₁₂ R_N}
    (G : GradedCoendPairing F₁ F₂ F₁₂)
    (X₁ : C₁) (φ₁ : Module.Dual R_N (F₁.objMod X₁)) (x₁ : F₁.objMod X₁)
    (X₂ : C₂) (φ₂ : Module.Dual R_N (F₂.objMod X₂)) (x₂ : F₂.objMod X₂) :
    gradedCoendMul G (coendMk F₁ X₁ φ₁ x₁ ⊗ₜ[R_N] coendMk F₂ X₂ φ₂ x₂) =
      coendMk F₁₂ (G.pairObj X₁ X₂) (G.mulDual X₁ X₂ φ₁ φ₂) (G.mulMod X₁ X₂ x₁ x₂) := by
  unfold gradedCoendMul
  rw [TensorProduct.lift.tmul, gradedCoendOuter_mk, gradedCoendInner_mk]

/-- Graded counit multiplicativity `ε_{12}(μ_{J₁, J₂}(c₁ ⊗ c₂)) = ε₁(c₁) * ε₂(c₂)` on generators. -/
theorem coendCounit_gradedCoendMul_tmul
    {C₁ C₂ C₁₂ : Type u} [SmallCategory C₁] [SmallCategory C₂] [SmallCategory C₁₂]
    [DecidableEq C₁] [DecidableEq C₂] [DecidableEq C₁₂]
    {F₁ : LocalObserverFrame C₁ R_N} {F₂ : LocalObserverFrame C₂ R_N}
    {F₁₂ : LocalObserverFrame C₁₂ R_N}
    (G : GradedCoendPairing F₁ F₂ F₁₂)
    (X₁ : C₁) (φ₁ : Module.Dual R_N (F₁.objMod X₁)) (x₁ : F₁.objMod X₁)
    (X₂ : C₂) (φ₂ : Module.Dual R_N (F₂.objMod X₂)) (x₂ : F₂.objMod X₂) :
    coendCounit F₁₂ (gradedCoendMul G (coendMk F₁ X₁ φ₁ x₁ ⊗ₜ[R_N] coendMk F₂ X₂ φ₂ x₂)) =
      coendCounit F₁ (coendMk F₁ X₁ φ₁ x₁) * coendCounit F₂ (coendMk F₂ X₂ φ₂ x₂) := by
  rw [gradedCoendMul_mk_tmul, coendCounit_mk, coendCounit_mk, coendCounit_mk, G.counit_mul]

end MatrixCoefficientCoend

section FlatKiteSpanAndObserverColimit

universe u

variable {C : Type u} [SmallCategory C] [DecidableEq C] {R_N : Type u} [CommRing R_N]

/-- Flat kite-span equivalence (`H-FlatSpan`) between two local observer frames `F₁` and `F₂`:
a natural family of `R_N`-linear equivalences `equiv X : F₁(X) ≃ₗ[R_N] F₂(X)` intertwining all
morphism actions of `C` (representing holonomy-free parallel transport across a flat causal kite). -/
@[ext]
structure FlatKiteSpan (F₁ F₂ : LocalObserverFrame C R_N) where
  /-- Fiber `R_N`-linear equivalence at each object `X : C`. -/
  equiv : ∀ X : C, F₁.objMod X ≃ₗ[R_N] F₂.objMod X
  /-- Naturality of `equiv` with respect to morphisms `f : X ⟶ Y` in `C`. -/
  natural : ∀ {X Y : C} (f : X ⟶ Y) (x : F₁.objMod X),
    equiv Y (F₁.map f x) = F₂.map f (equiv X x)

namespace FlatKiteSpan

/-- Identity flat kite span on a local observer frame `F`. -/
def refl (F : LocalObserverFrame C R_N) : FlatKiteSpan F F where
  equiv := fun X => LinearEquiv.refl R_N (F.objMod X)
  natural := fun _ _ => rfl

/-- Inverse flat kite span from `F₂` back to `F₁`. -/
def symm {F₁ F₂ : LocalObserverFrame C R_N} (S : FlatKiteSpan F₁ F₂) : FlatKiteSpan F₂ F₁ where
  equiv := fun X => (S.equiv X).symm
  natural := fun {X Y} f y => by
    apply (S.equiv Y).injective
    calc
      S.equiv Y ((S.equiv Y).symm (F₂.map f y)) = F₂.map f y :=
        (S.equiv Y).apply_symm_apply _
      _ = F₂.map f (S.equiv X ((S.equiv X).symm y)) := by
        rw [(S.equiv X).apply_symm_apply]
      _ = S.equiv Y (F₁.map f ((S.equiv X).symm y)) :=
        (S.natural f ((S.equiv X).symm y)).symm

/-- Composite flat kite span across adjacent flat causal kites `F₁ → F₂ → F₃`. -/
def trans {F₁ F₂ F₃ : LocalObserverFrame C R_N}
    (S₁₂ : FlatKiteSpan F₁ F₂) (S₂₃ : FlatKiteSpan F₂ F₃) : FlatKiteSpan F₁ F₃ where
  equiv := fun X => (S₁₂.equiv X).trans (S₂₃.equiv X)
  natural := fun f x => by
    change S₂₃.equiv _ (S₁₂.equiv _ (F₁.map f x)) = F₃.map f (S₂₃.equiv _ (S₁₂.equiv _ x))
    rw [S₁₂.natural, S₂₃.natural]

end FlatKiteSpan

/-- Pushforward of a projective `DualPair` along an `R_N`-linear equivalence `e : M₁ ≃ₗ[R_N] M₂`. -/
def DualPair.mapEquiv {M₁ M₂ : Type*} [AddCommGroup M₁] [AddCommGroup M₂]
    [Module R_N M₁] [Module R_N M₂]
    (P : DualPair R_N M₁) (e : M₁ ≃ₗ[R_N] M₂) : DualPair R_N M₂ where
  rank := P.rank
  sect := P.sect.comp e.symm.toLinearMap
  proj := e.toLinearMap.comp P.proj
  retract := by
    ext y
    simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, LinearMap.id_apply]
    have h := LinearMap.congr_fun P.retract (e.symm y)
    simp only [LinearMap.comp_apply, LinearMap.id_apply] at h
    rw [h, LinearEquiv.apply_symm_apply]

/-- Bilinear component `φ ↦ x ↦ [(φ ∘ S_X⁻¹) ⊗ S_X(x)]_X` for flat kite-span transport. -/
def coendTransportBil {F₁ F₂ : LocalObserverFrame C R_N} (S : FlatKiteSpan F₁ F₂) (X : C) :
    Module.Dual R_N (F₁.objMod X) →ₗ[R_N] F₁.objMod X →ₗ[R_N] MatrixCoeffCoend F₂ :=
  { toFun := fun φ => (coendMkBil F₂ X (φ.comp (S.equiv X).symm.toLinearMap)).comp
      (S.equiv X).toLinearMap
    map_add' := fun φ₁ φ₂ => by
      ext x
      simp only [LinearMap.comp_apply, LinearMap.add_comp, map_add, LinearMap.add_apply]
    map_smul' := fun r φ => by
      ext x
      simp only [LinearMap.comp_apply, LinearMap.smul_comp, map_smul, LinearMap.smul_apply,
        RingHom.id_apply] }

/-- Linear coend transport `Φ_S : MatrixCoeffCoend F₁ →ₗ[R_N] MatrixCoeffCoend F₂` induced by a
flat kite span `S : FlatKiteSpan F₁ F₂`, mapping `[φ ⊗ x]_X ↦ [(φ ∘ S_X⁻¹) ⊗ S_X(x)]_X`. -/
def coendTransport {F₁ F₂ : LocalObserverFrame C R_N} (S : FlatKiteSpan F₁ F₂) :
    MatrixCoeffCoend F₁ →ₗ[R_N] MatrixCoeffCoend F₂ :=
  coendLift F₁ (fun X => coendTransportBil S X)
    (fun {_ Y} f φ x => by
      simp only [coendTransportBil, LinearMap.coe_mk, AddHom.coe_mk, LinearMap.comp_apply,
        LinearEquiv.coe_coe, coendMkBil_apply]
      have hcomp :
          (φ.comp (F₁.map f)).comp (S.equiv _).symm.toLinearMap =
            (φ.comp (S.equiv Y).symm.toLinearMap).comp (F₂.map f) := by
        ext y
        simp only [LinearMap.comp_apply, LinearEquiv.coe_coe]
        have hnat := S.symm.natural f y
        change φ (F₁.map f ((S.equiv _).symm y)) = φ ((S.equiv Y).symm (F₂.map f y))
        exact congr_arg φ hnat.symm
      rw [hcomp, coendMk_dinatural, ← S.natural f x])

/-- Action of `coendTransport S` on a generator `coendMk F₁ X φ x`. -/
@[simp]
theorem coendTransport_mk {F₁ F₂ : LocalObserverFrame C R_N} (S : FlatKiteSpan F₁ F₂)
    (X : C) (φ : Module.Dual R_N (F₁.objMod X)) (x : F₁.objMod X) :
    coendTransport S (coendMk F₁ X φ x) =
      coendMk F₂ X (φ.comp (S.equiv X).symm.toLinearMap) (S.equiv X x) := by
  unfold coendTransport coendLift coendMk rawLof
  erw [Submodule.liftQ_apply, DFinsupp.lsingle_apply, DFinsupp.lsum_single,
    TensorProduct.lift.tmul, LinearMap.flip_apply]

/-- Functoriality of `coendTransport` on the identity flat kite span. -/
theorem coendTransport_refl (F : LocalObserverFrame C R_N) :
    coendTransport (FlatKiteSpan.refl F) = LinearMap.id := by
  apply coend_hom_ext
  intro X φ x
  simp [FlatKiteSpan.refl]

/-- Functoriality of `coendTransport` on composite flat kite spans:
`Φ_{S₁₂ ≫ S₂₃} = Φ_{S₂₃} ∘ₗ Φ_{S₁₂}`. -/
theorem coendTransport_trans {F₁ F₂ F₃ : LocalObserverFrame C R_N}
    (S₁₂ : FlatKiteSpan F₁ F₂) (S₂₃ : FlatKiteSpan F₂ F₃) :
    coendTransport (S₁₂.trans S₂₃) = (coendTransport S₂₃).comp (coendTransport S₁₂) := by
  apply coend_hom_ext
  intro X φ x
  simp only [LinearMap.comp_apply, coendTransport_mk]
  rfl

/-- `coendTransport S` preserves the coalgebra counit: `ε₂(Φ_S c) = ε₁(c)`. -/
theorem coendTransport_counit {F₁ F₂ : LocalObserverFrame C R_N} (S : FlatKiteSpan F₁ F₂)
    (c : MatrixCoeffCoend F₁) :
    Coalgebra.counit (R := R_N) (coendTransport S c) = Coalgebra.counit (R := R_N) c := by
  have heq : (coendCounit F₂).comp (coendTransport S) = coendCounit F₁ := by
    apply coend_hom_ext
    intro X φ x
    simp
  exact LinearMap.congr_fun heq c

/-- `coendTransport S` intertwines coalgebra comultiplication `(Φ_S ⊗ Φ_S) ∘ Δ₁ = Δ₂ ∘ Φ_S`,
independently of the projective `DualPair` chosen on `F₁` and `F₂`. -/
theorem coendTransport_comul {F₁ F₂ : LocalObserverFrame C R_N} (S : FlatKiteSpan F₁ F₂)
    (c : MatrixCoeffCoend F₁) :
    TensorProduct.map (coendTransport S) (coendTransport S) (Coalgebra.comul (R := R_N) c) =
      Coalgebra.comul (R := R_N) (coendTransport S c) := by
  have heq :
      (TensorProduct.map (coendTransport S) (coendTransport S)).comp (coendComul F₁) =
        (coendComul F₂).comp (coendTransport S) := by
    apply coend_hom_ext
    intro X φ x
    simp only [LinearMap.comp_apply, coendComul_mk, map_sum, TensorProduct.map_tmul,
      coendTransport_mk]
    let P₂ : DualPair R_N (F₂.objMod X) := (F₁.dualPair X).mapEquiv (S.equiv X)
    rw [← coendComul_mk F₂ X (φ.comp (S.equiv X).symm.toLinearMap) (S.equiv X x),
      coendComul_mk_any_pair F₂ X P₂]
    rfl
  exact LinearMap.congr_fun heq c

/-- Flat kite-span coalgebra isomorphism `Φ_S : CoalgIso R_N (MatrixCoeffCoend F₁) (MatrixCoeffCoend F₂)`
between local observer coend coalgebras. -/
def coendTransportCoalgIso {F₁ F₂ : LocalObserverFrame C R_N} (S : FlatKiteSpan F₁ F₂) :
    CoalgIso R_N (MatrixCoeffCoend F₁) (MatrixCoeffCoend F₂) where
  toLinearEquiv :=
    LinearEquiv.ofLinear (coendTransport S) (coendTransport S.symm)
      (by
        rw [← coendTransport_trans]
        have h : S.symm.trans S = FlatKiteSpan.refl F₂ := by
          ext X y
          exact (S.equiv X).apply_symm_apply y
        rw [h, coendTransport_refl])
      (by
        rw [← coendTransport_trans]
        have h : S.trans S.symm = FlatKiteSpan.refl F₁ := by
          ext X x
          exact (S.equiv X).symm_apply_apply x
        rw [h, coendTransport_refl])
  counit_eq := coendTransport_counit S
  comul_eq := coendTransport_comul S

/-- Cocycle-coherent network of local observer frames indexed by `Idx`: every ordered pair `(a, b)`
is linked by a flat kite span `span a b` obeying identity `span a a = refl` and cocycle coherence
`(span a b).trans (span b c) = span a c` (flat `H_v = 1` regime). -/
structure CoherentObserverNetwork (C : Type u) [SmallCategory C] (R_N : Type u) [CommRing R_N] where
  /-- Index type of observer frames in the flat causal patch. -/
  Idx : Type u
  /-- Decidable equality on observer indices. -/
  [decEqIdx : DecidableEq Idx]
  /-- Local observer fiber frame at each observer `a : Idx`. -/
  frame : Idx → LocalObserverFrame C R_N
  /-- Flat kite-span transport from observer `a` to observer `b`. -/
  span : ∀ a b : Idx, FlatKiteSpan (frame a) (frame b)
  /-- Identity coherence `span a a = refl`. -/
  span_refl : ∀ a : Idx, span a a = FlatKiteSpan.refl (frame a)
  /-- Flat 2-cocycle coherence `(span a b).trans (span b c) = span a c`. -/
  span_cocycle : ∀ a b c : Idx, (span a b).trans (span b c) = span a c

attribute [instance] CoherentObserverNetwork.decEqIdx

/-- Unquotiented direct sum `Π₀ a : Net.Idx, MatrixCoeffCoend (Net.frame a)` of all local observer
coends in a coherent network. -/
abbrev RawObserverSum (Net : CoherentObserverNetwork C R_N) : Type u :=
  Π₀ a : Net.Idx, MatrixCoeffCoend (Net.frame a)

/-- Direct-sum inclusion of observer `a`'s local coend into `RawObserverSum Net`. -/
def obsRawLof (Net : CoherentObserverNetwork C R_N) (a : Net.Idx) :
    MatrixCoeffCoend (Net.frame a) →ₗ[R_N] RawObserverSum Net :=
  DFinsupp.lsingle (R := R_N) (M := fun b => MatrixCoeffCoend (Net.frame b)) a

/-- Submodule of `RawObserverSum Net` generated by the flat kite-span colimit gluing relations
`ι_a(c) - ι_b(Φ_{ab}(c))`. -/
def colimitGlueRel (Net : CoherentObserverNetwork C R_N) : Submodule R_N (RawObserverSum Net) :=
  Submodule.span R_N
    { z | ∃ (a b : Net.Idx) (c : MatrixCoeffCoend (Net.frame a)),
        z = obsRawLof Net a c - obsRawLof Net b (coendTransport (Net.span a b) c) }

/-- Basepoint-free global aether observer colimit `colim_{a ∈ Net} C_a`, defined without selecting
any privileged observer basepoint. -/
def ObserverColimit (Net : CoherentObserverNetwork C R_N) : Type u :=
  RawObserverSum Net ⧸ colimitGlueRel Net

/-- Canonical `AddCommGroup` structure on `ObserverColimit Net`. -/
instance instAddCommGroupObserverColimit (Net : CoherentObserverNetwork C R_N) :
    AddCommGroup (ObserverColimit Net) :=
  Submodule.Quotient.addCommGroup (colimitGlueRel Net)

/-- Canonical `Module R_N` structure on `ObserverColimit Net`. -/
instance instModuleObserverColimit (Net : CoherentObserverNetwork C R_N) :
    Module R_N (ObserverColimit Net) :=
  Submodule.Quotient.module (colimitGlueRel Net)

/-- Canonical colimit cocone leg `ι_a : MatrixCoeffCoend (Net.frame a) →ₗ[R_N] ObserverColimit Net`. -/
def colimitLeg (Net : CoherentObserverNetwork C R_N) (a : Net.Idx) :
    MatrixCoeffCoend (Net.frame a) →ₗ[R_N] ObserverColimit Net :=
  show MatrixCoeffCoend (Net.frame a) →ₗ[R_N] RawObserverSum Net ⧸ colimitGlueRel Net from
  (colimitGlueRel Net).mkQ.comp (obsRawLof Net a)

/-- Exact colimit cocone gluing identity `ι_b (Φ_{ab} c) = ι_a c` in `ObserverColimit Net`. -/
theorem colimitLeg_glue (Net : CoherentObserverNetwork C R_N) (a b : Net.Idx)
    (c : MatrixCoeffCoend (Net.frame a)) :
    colimitLeg Net b (coendTransport (Net.span a b) c) = colimitLeg Net a c := by
  symm
  change (colimitGlueRel Net).mkQ (obsRawLof Net a c) =
    (colimitGlueRel Net).mkQ (obsRawLof Net b (coendTransport (Net.span a b) c))
  rw [← sub_eq_zero, ← map_sub]
  refine (Submodule.Quotient.mk_eq_zero (colimitGlueRel Net)).mpr ?_
  exact Submodule.subset_span ⟨a, b, c, rfl⟩

/-- Extensionality for linear maps out of `ObserverColimit Net`: two maps agree iff their
compositions with every colimit leg `colimitLeg Net a` agree. -/
theorem observerColimit_hom_ext {Net : CoherentObserverNetwork C R_N}
    {T : Type*} [AddCommGroup T] [Module R_N T]
    {g₁ g₂ : ObserverColimit Net →ₗ[R_N] T}
    (h : ∀ a : Net.Idx, g₁.comp (colimitLeg Net a) = g₂.comp (colimitLeg Net a)) :
    g₁ = g₂ := by
  apply Submodule.linearMap_qext
  apply DFinsupp.lhom_ext'
  intro a
  exact h a

/-- Universal colimit descent `ObserverColimit Net →ₗ[R_N] T` for any cocone `f` intertwining all
flat kite-span transports. -/
def observerColimitDesc (Net : CoherentObserverNetwork C R_N)
    {T : Type*} [AddCommGroup T] [Module R_N T]
    (f : ∀ a : Net.Idx, MatrixCoeffCoend (Net.frame a) →ₗ[R_N] T)
    (hcocone : ∀ (a b : Net.Idx) (c : MatrixCoeffCoend (Net.frame a)),
      f b (coendTransport (Net.span a b) c) = f a c) :
    ObserverColimit Net →ₗ[R_N] T :=
  show RawObserverSum Net ⧸ colimitGlueRel Net →ₗ[R_N] T from
  (colimitGlueRel Net).liftQ
    (DFinsupp.lsum ℕ f)
    (by
      rw [colimitGlueRel, Submodule.span_le]
      rintro z ⟨a, b, c, rfl⟩
      simp only [SetLike.mem_coe, LinearMap.mem_ker, map_sub]
      unfold obsRawLof
      rw [DFinsupp.lsingle_apply, DFinsupp.lsingle_apply,
        DFinsupp.lsum_single, DFinsupp.lsum_single, hcocone a b c, sub_self])

/-- Pointwise evaluation of `observerColimitDesc` on a colimit leg element `colimitLeg Net a c`. -/
@[simp]
theorem observerColimitDesc_leg_apply (Net : CoherentObserverNetwork C R_N)
    {T : Type*} [AddCommGroup T] [Module R_N T]
    (f : ∀ a : Net.Idx, MatrixCoeffCoend (Net.frame a) →ₗ[R_N] T)
    (hcocone : ∀ (a b : Net.Idx) (c : MatrixCoeffCoend (Net.frame a)),
      f b (coendTransport (Net.span a b) c) = f a c)
    (a : Net.Idx) (c : MatrixCoeffCoend (Net.frame a)) :
    observerColimitDesc Net f hcocone (colimitLeg Net a c) = f a c := by
  unfold observerColimitDesc colimitLeg obsRawLof
  change DFinsupp.lsum ℕ f (DFinsupp.single a c) = f a c
  rw [DFinsupp.lsum_single]

/-- Universal colimit computation law `(observerColimitDesc Net f h) ∘ₗ colimitLeg Net a = f a`. -/
@[simp]
theorem observerColimitDesc_leg (Net : CoherentObserverNetwork C R_N)
    {T : Type*} [AddCommGroup T] [Module R_N T]
    (f : ∀ a : Net.Idx, MatrixCoeffCoend (Net.frame a) →ₗ[R_N] T)
    (hcocone : ∀ (a b : Net.Idx) (c : MatrixCoeffCoend (Net.frame a)),
      f b (coendTransport (Net.span a b) c) = f a c)
    (a : Net.Idx) :
    (observerColimitDesc Net f hcocone).comp (colimitLeg Net a) = f a := by
  ext c
  exact observerColimitDesc_leg_apply Net f hcocone a c

/-- Intrinsic basepoint-free counit `ε : ObserverColimit Net →ₗ[R_N] R_N`. -/
def observerColimitCounit (Net : CoherentObserverNetwork C R_N) :
    ObserverColimit Net →ₗ[R_N] R_N :=
  observerColimitDesc Net (fun a => coendCounit (Net.frame a))
    (fun a b c => coendTransport_counit (Net.span a b) c)

/-- Evaluation of `observerColimitCounit` on a colimit leg element. -/
@[simp]
theorem observerColimitCounit_leg (Net : CoherentObserverNetwork C R_N)
    (a : Net.Idx) (c : MatrixCoeffCoend (Net.frame a)) :
    observerColimitCounit Net (colimitLeg Net a c) = coendCounit (Net.frame a) c := by
  unfold observerColimitCounit
  exact observerColimitDesc_leg_apply Net _ _ a c

/-- Intrinsic basepoint-free comultiplication
`Δ : ObserverColimit Net →ₗ[R_N] ObserverColimit Net ⊗[R_N] ObserverColimit Net`. -/
def observerColimitComul (Net : CoherentObserverNetwork C R_N) :
    ObserverColimit Net →ₗ[R_N] (ObserverColimit Net ⊗[R_N] ObserverColimit Net) :=
  observerColimitDesc Net
    (fun a =>
      (TensorProduct.map (colimitLeg Net a) (colimitLeg Net a)).comp
        (coendComul (Net.frame a)))
    (fun a b c => by
      change TensorProduct.map (colimitLeg Net b) (colimitLeg Net b)
          (Coalgebra.comul (R := R_N) (coendTransport (Net.span a b) c)) = _
      rw [← coendTransport_comul (Net.span a b) c, ← LinearMap.comp_apply,
        ← TensorProduct.map_comp]
      have hleg : (colimitLeg Net b).comp (coendTransport (Net.span a b)) = colimitLeg Net a := by
        ext x
        exact colimitLeg_glue Net a b x
      rw [hleg]
      rfl)

/-- Evaluation of `observerColimitComul` on a colimit leg element. -/
@[simp]
theorem observerColimitComul_leg (Net : CoherentObserverNetwork C R_N)
    (a : Net.Idx) (c : MatrixCoeffCoend (Net.frame a)) :
    observerColimitComul Net (colimitLeg Net a c) =
      TensorProduct.map (colimitLeg Net a) (colimitLeg Net a) (coendComul (Net.frame a) c) := by
  unfold observerColimitComul
  exact observerColimitDesc_leg_apply Net _ _ a c

/-- Basepoint-free `CoalgebraStruct R_N` instance on `ObserverColimit Net`. -/
instance instCoalgebraStructObserverColimit (Net : CoherentObserverNetwork C R_N) :
    CoalgebraStruct R_N (ObserverColimit Net) where
  comul := observerColimitComul Net
  counit := observerColimitCounit Net

/-- Basepoint-free Mathlib `Coalgebra R_N` instance on `ObserverColimit Net`. -/
instance instCoalgebraObserverColimit (Net : CoherentObserverNetwork C R_N) :
    Coalgebra R_N (ObserverColimit Net) where
  coassoc := by
    apply observerColimit_hom_ext
    intro a
    ext c
    simp only [LinearMap.comp_apply]
    change (TensorProduct.assoc R_N
        (ObserverColimit Net) (ObserverColimit Net) (ObserverColimit Net))
        ((observerColimitComul Net).rTensor (ObserverColimit Net)
          (observerColimitComul Net (colimitLeg Net a c))) =
      (observerColimitComul Net).lTensor (ObserverColimit Net)
        (observerColimitComul Net (colimitLeg Net a c))
    rw [observerColimitComul_leg]
    have hr :
        (observerColimitComul Net).rTensor (ObserverColimit Net)
            (TensorProduct.map (colimitLeg Net a) (colimitLeg Net a)
              (coendComul (Net.frame a) c)) =
          TensorProduct.map
            (TensorProduct.map (colimitLeg Net a) (colimitLeg Net a))
            (colimitLeg Net a)
            ((coendComul (Net.frame a)).rTensor (MatrixCoeffCoend (Net.frame a))
              (coendComul (Net.frame a) c)) := by
      have hcomp :
          ((observerColimitComul Net).rTensor (ObserverColimit Net)).comp
              (TensorProduct.map (colimitLeg Net a) (colimitLeg Net a)) =
            (TensorProduct.map
              (TensorProduct.map (colimitLeg Net a) (colimitLeg Net a))
              (colimitLeg Net a)).comp
              ((coendComul (Net.frame a)).rTensor (MatrixCoeffCoend (Net.frame a))) := by
        apply TensorProduct.ext'
        intro u v
        simp only [LinearMap.comp_apply, TensorProduct.map_tmul, LinearMap.rTensor_tmul,
          observerColimitComul_leg]
      exact LinearMap.congr_fun hcomp (coendComul (Net.frame a) c)
    have hl :
        (observerColimitComul Net).lTensor (ObserverColimit Net)
            (TensorProduct.map (colimitLeg Net a) (colimitLeg Net a)
              (coendComul (Net.frame a) c)) =
          TensorProduct.map
            (colimitLeg Net a)
            (TensorProduct.map (colimitLeg Net a) (colimitLeg Net a))
            ((coendComul (Net.frame a)).lTensor (MatrixCoeffCoend (Net.frame a))
              (coendComul (Net.frame a) c)) := by
      have hcomp :
          ((observerColimitComul Net).lTensor (ObserverColimit Net)).comp
              (TensorProduct.map (colimitLeg Net a) (colimitLeg Net a)) =
            (TensorProduct.map
              (colimitLeg Net a)
              (TensorProduct.map (colimitLeg Net a) (colimitLeg Net a))).comp
              ((coendComul (Net.frame a)).lTensor (MatrixCoeffCoend (Net.frame a))) := by
        apply TensorProduct.ext'
        intro u v
        simp only [LinearMap.comp_apply, TensorProduct.map_tmul, LinearMap.lTensor_tmul,
          observerColimitComul_leg]
      exact LinearMap.congr_fun hcomp (coendComul (Net.frame a) c)
    rw [hr, hl]
    have hassoc_nat :
        (TensorProduct.assoc R_N
          (ObserverColimit Net) (ObserverColimit Net) (ObserverColimit Net)).toLinearMap.comp
          (TensorProduct.map
            (TensorProduct.map (colimitLeg Net a) (colimitLeg Net a))
            (colimitLeg Net a)) =
        (TensorProduct.map
          (colimitLeg Net a)
          (TensorProduct.map (colimitLeg Net a) (colimitLeg Net a))).comp
          (TensorProduct.assoc R_N
            (MatrixCoeffCoend (Net.frame a))
            (MatrixCoeffCoend (Net.frame a))
            (MatrixCoeffCoend (Net.frame a))).toLinearMap := by
      apply TensorProduct.ext'
      intro w z
      induction w using TensorProduct.induction_on with
      | zero => simp only [TensorProduct.zero_tmul, map_zero]
      | tmul x y => rfl
      | add s₁ s₂ hs₁ hs₂ =>
        simp only [LinearMap.comp_apply, LinearEquiv.coe_coe] at hs₁ hs₂ ⊢
        rw [TensorProduct.add_tmul, map_add, map_add, map_add, map_add, hs₁, hs₂]
    have happ := LinearMap.congr_fun hassoc_nat
      ((coendComul (Net.frame a)).rTensor (MatrixCoeffCoend (Net.frame a))
        (coendComul (Net.frame a) c))
    simp only [LinearMap.comp_apply, LinearEquiv.coe_coe] at happ
    rw [happ]
    congr 1
    exact LinearMap.congr_fun (coend_coassoc (Net.frame a)) c
  rTensor_counit_comp_comul := by
    apply observerColimit_hom_ext
    intro a
    ext c
    simp only [LinearMap.comp_apply, TensorProduct.mk_apply]
    change (observerColimitCounit Net).rTensor (ObserverColimit Net)
        (observerColimitComul Net (colimitLeg Net a c)) = 1 ⊗ₜ[R_N] colimitLeg Net a c
    rw [observerColimitComul_leg]
    have hcomp :
        ((observerColimitCounit Net).rTensor (ObserverColimit Net)).comp
            (TensorProduct.map (colimitLeg Net a) (colimitLeg Net a)) =
          ((colimitLeg Net a).lTensor R_N).comp
            ((coendCounit (Net.frame a)).rTensor (MatrixCoeffCoend (Net.frame a))) := by
      apply TensorProduct.ext'
      intro u v
      simp only [LinearMap.comp_apply, TensorProduct.map_tmul, LinearMap.rTensor_tmul,
        LinearMap.lTensor_tmul, observerColimitCounit_leg]
    have happ := LinearMap.congr_fun hcomp (coendComul (Net.frame a) c)
    simp only [LinearMap.comp_apply] at happ
    rw [happ]
    have hloc := LinearMap.congr_fun (coend_rTensor_counit_comul (Net.frame a)) c
    simp only [LinearMap.comp_apply, TensorProduct.mk_apply] at hloc
    rw [hloc, LinearMap.lTensor_tmul]
  lTensor_counit_comp_comul := by
    apply observerColimit_hom_ext
    intro a
    ext c
    simp only [LinearMap.comp_apply, LinearMap.flip_apply, TensorProduct.mk_apply]
    change (observerColimitCounit Net).lTensor (ObserverColimit Net)
        (observerColimitComul Net (colimitLeg Net a c)) = colimitLeg Net a c ⊗ₜ[R_N] 1
    rw [observerColimitComul_leg]
    have hcomp :
        ((observerColimitCounit Net).lTensor (ObserverColimit Net)).comp
            (TensorProduct.map (colimitLeg Net a) (colimitLeg Net a)) =
          ((colimitLeg Net a).rTensor R_N).comp
            ((coendCounit (Net.frame a)).lTensor (MatrixCoeffCoend (Net.frame a))) := by
      apply TensorProduct.ext'
      intro u v
      simp only [LinearMap.comp_apply, TensorProduct.map_tmul, LinearMap.lTensor_tmul,
        LinearMap.rTensor_tmul, observerColimitCounit_leg]
    have happ := LinearMap.congr_fun hcomp (coendComul (Net.frame a) c)
    simp only [LinearMap.comp_apply] at happ
    rw [happ]
    have hloc := LinearMap.congr_fun (coend_lTensor_counit_comul (Net.frame a)) c
    simp only [LinearMap.comp_apply, LinearMap.flip_apply, TensorProduct.mk_apply] at hloc
    rw [hloc, LinearMap.rTensor_tmul]

/-- Canonical projection from `ObserverColimit Net` onto any chosen observer frame `a₀`, induced by
universal colimit descent along the cocone `b ↦ Φ_{b, a₀}`. -/
def colimitProjToLocal (Net : CoherentObserverNetwork C R_N) (a₀ : Net.Idx) :
    ObserverColimit Net →ₗ[R_N] MatrixCoeffCoend (Net.frame a₀) :=
  observerColimitDesc Net (fun b => coendTransport (Net.span b a₀))
    (fun a b c => by
      rw [← LinearMap.comp_apply, ← coendTransport_trans, Net.span_cocycle a b a₀])

/-- Evaluation of `colimitProjToLocal` on a colimit leg element. -/
@[simp]
theorem colimitProjToLocal_leg (Net : CoherentObserverNetwork C R_N)
    (a₀ b : Net.Idx) (c : MatrixCoeffCoend (Net.frame b)) :
    colimitProjToLocal Net a₀ (colimitLeg Net b c) = coendTransport (Net.span b a₀) c := by
  unfold colimitProjToLocal
  exact observerColimitDesc_leg_apply Net _ _ b c

/-- Basepoint-independence theorem (`colimitLegCoalgIso`): for EVERY observer `a₀ : Net.Idx` in a
flat cocycle-coherent network, the canonical colimit leg `ι_{a₀} : C_{a₀} → ObserverColimit Net`
is an `R_N`-coalgebra isomorphism with inverse `colimitProjToLocal Net a₀`. -/
def colimitLegCoalgIso (Net : CoherentObserverNetwork C R_N) (a₀ : Net.Idx) :
    CoalgIso R_N (MatrixCoeffCoend (Net.frame a₀)) (ObserverColimit Net) where
  toLinearEquiv :=
    LinearEquiv.ofLinear (colimitLeg Net a₀) (colimitProjToLocal Net a₀)
      (by
        apply observerColimit_hom_ext
        intro b
        ext c
        simp only [LinearMap.comp_apply, LinearMap.id_apply, colimitProjToLocal_leg,
          colimitLeg_glue])
      (by
        ext c
        simp only [LinearMap.comp_apply, LinearMap.id_apply, colimitProjToLocal_leg,
          Net.span_refl a₀, coendTransport_refl])
  counit_eq := fun c => observerColimitCounit_leg Net a₀ c
  comul_eq := fun c => (observerColimitComul_leg Net a₀ c).symm

/-- Counting-ring tower reduction data along an algebra projection `R_high → R_low` (such as
`R_{N+1} → R_N`), projecting fiber states and dual functionals compatibly with morphisms and trace
evaluation. -/
structure CoendTowerReduction {R_high R_low : Type u} [CommRing R_high] [CommRing R_low]
    [Algebra R_high R_low]
    (F_high : LocalObserverFrame C R_high) (F_low : LocalObserverFrame C R_low) where
  /-- Fiber state reduction `F_high(X) →ₗ[R_high] RestrictScalars R_high R_low (F_low(X))`. -/
  reduceMod : ∀ X : C,
    F_high.objMod X →ₗ[R_high] RestrictScalars R_high R_low (F_low.objMod X)
  /-- Dual functional reduction `F_high(X)^∨ →ₗ[R_high] RestrictScalars R_high R_low (F_low(X)^∨)`. -/
  reduceDual : ∀ X : C,
    Module.Dual R_high (F_high.objMod X) →ₗ[R_high]
      RestrictScalars R_high R_low (Module.Dual R_low (F_low.objMod X))
  /-- Naturality of fiber state reduction along `f : X ⟶ Y`. -/
  reduceMod_natural : ∀ {X Y : C} (f : X ⟶ Y) (x : F_high.objMod X),
    RestrictScalars.addEquiv R_high R_low _ (reduceMod Y (F_high.map f x)) =
      F_low.map f (RestrictScalars.addEquiv R_high R_low _ (reduceMod X x))
  /-- Contravariant naturality of dual functional reduction along `f : X ⟶ Y`. -/
  reduceDual_natural : ∀ {X Y : C} (f : X ⟶ Y) (φ : Module.Dual R_high (F_high.objMod Y)),
    RestrictScalars.addEquiv R_high R_low _ (reduceDual X (φ.comp (F_high.map f))) =
      (RestrictScalars.addEquiv R_high R_low _ (reduceDual Y φ)).comp (F_low.map f)
  /-- Counit trace compatibility with `algebraMap R_high R_low`. -/
  counit_reduce : ∀ (X : C) (φ : Module.Dual R_high (F_high.objMod X)) (x : F_high.objMod X),
    (RestrictScalars.addEquiv R_high R_low _ (reduceDual X φ))
        (RestrictScalars.addEquiv R_high R_low _ (reduceMod X x)) =
      algebraMap R_high R_low (φ x)

/-- Bilinear `R_high`-linear constructor sending `(φ, x)` at object `X` to its reduced image in
`RestrictScalars R_high R_low (MatrixCoeffCoend F_low)`. -/
def coendTowerBil {R_high R_low : Type u} [CommRing R_high] [CommRing R_low]
    [Algebra R_high R_low]
    {F_high : LocalObserverFrame C R_high} {F_low : LocalObserverFrame C R_low}
    (Red : CoendTowerReduction F_high F_low) (X : C) :
    Module.Dual R_high (F_high.objMod X) →ₗ[R_high]
      F_high.objMod X →ₗ[R_high]
        RestrictScalars R_high R_low (MatrixCoeffCoend F_low) :=
  { toFun := fun φ =>
      { toFun := fun x =>
          (RestrictScalars.addEquiv R_high R_low (MatrixCoeffCoend F_low)).symm
            (coendMk F_low X
              (RestrictScalars.addEquiv R_high R_low _ (Red.reduceDual X φ))
              (RestrictScalars.addEquiv R_high R_low _ (Red.reduceMod X x)))
        map_add' := fun x₁ x₂ => by
          simp only [map_add]
          change (RestrictScalars.addEquiv R_high R_low _).symm
              (coendMkBil F_low X _ (_ + _)) = _
          rw [map_add, map_add]
          rfl
        map_smul' := fun r x => by
          apply (RestrictScalars.addEquiv R_high R_low (MatrixCoeffCoend F_low)).injective
          simp only [RingHom.id_apply, AddEquiv.apply_symm_apply,
            RestrictScalars.addEquiv_map_smul]
          have hsmul :
              RestrictScalars.addEquiv R_high R_low _ (Red.reduceMod X (r • x)) =
                algebraMap R_high R_low r •
                  RestrictScalars.addEquiv R_high R_low _ (Red.reduceMod X x) := by
            rw [map_smul, RestrictScalars.addEquiv_map_smul]
          rw [hsmul, coendMk_smul_right] }
    map_add' := fun φ₁ φ₂ => by
      ext x
      simp only [LinearMap.coe_mk, AddHom.coe_mk, LinearMap.add_apply, map_add]
      change (RestrictScalars.addEquiv R_high R_low _).symm
          (coendMkBil F_low X (_ + _) _) = _
      rw [map_add, LinearMap.add_apply, map_add]
      rfl
    map_smul' := fun r φ => by
      ext x
      apply (RestrictScalars.addEquiv R_high R_low (MatrixCoeffCoend F_low)).injective
      simp only [LinearMap.coe_mk, AddHom.coe_mk, RingHom.id_apply, LinearMap.smul_apply,
        AddEquiv.apply_symm_apply, RestrictScalars.addEquiv_map_smul]
      have hsmul :
          RestrictScalars.addEquiv R_high R_low _ (Red.reduceDual X (r • φ)) =
            algebraMap R_high R_low r •
              RestrictScalars.addEquiv R_high R_low _ (Red.reduceDual X φ) := by
        rw [map_smul, RestrictScalars.addEquiv_map_smul]
      rw [hsmul, coendMk_smul_left] }

/-- Dinaturality of the tower bilinear map `coendTowerBil`. -/
theorem coendTowerBil_dinat {R_high R_low : Type u} [CommRing R_high] [CommRing R_low]
    [Algebra R_high R_low]
    {F_high : LocalObserverFrame C R_high} {F_low : LocalObserverFrame C R_low}
    (Red : CoendTowerReduction F_high F_low) {X Y : C} (f : X ⟶ Y)
    (φ : Module.Dual R_high (F_high.objMod Y)) (x : F_high.objMod X) :
    coendTowerBil Red X (φ.comp (F_high.map f)) x = coendTowerBil Red Y φ (F_high.map f x) := by
  apply (RestrictScalars.addEquiv R_high R_low (MatrixCoeffCoend F_low)).injective
  change coendMk F_low X
      (RestrictScalars.addEquiv R_high R_low _ (Red.reduceDual X (φ.comp (F_high.map f))))
      (RestrictScalars.addEquiv R_high R_low _ (Red.reduceMod X x)) =
    coendMk F_low Y
      (RestrictScalars.addEquiv R_high R_low _ (Red.reduceDual Y φ))
      (RestrictScalars.addEquiv R_high R_low _ (Red.reduceMod Y (F_high.map f x)))
  rw [Red.reduceDual_natural, Red.reduceMod_natural, coendMk_dinatural]

/-- Induced `R_high`-linear coend projection
`MatrixCoeffCoend F_high →ₗ[R_high] RestrictScalars R_high R_low (MatrixCoeffCoend F_low)`
along a counting-ring tower projection `R_high → R_low`, preserving dinaturality. -/
def coendTowerMap {R_high R_low : Type u} [CommRing R_high] [CommRing R_low]
    [Algebra R_high R_low]
    {F_high : LocalObserverFrame C R_high} {F_low : LocalObserverFrame C R_low}
    (Red : CoendTowerReduction F_high F_low) :
    MatrixCoeffCoend F_high →ₗ[R_high]
      RestrictScalars R_high R_low (MatrixCoeffCoend F_low) :=
  -- Lean 4.35 port: the `Module` instance found by synthesis sits over
  -- `RestrictScalars.addCommMonoid`, while `coendLift` asks for one over
  -- `AddCommGroup.toAddCommMonoid`; pass it explicitly (defeq by unfolding).
  @coendLift C _ R_high _ _ F_high (RestrictScalars R_high R_low (MatrixCoeffCoend F_low)) _
    (RestrictScalars.module R_high R_low (MatrixCoeffCoend F_low))
    (fun X => coendTowerBil Red X)
    (fun {_ _} f φ x => coendTowerBil_dinat Red f φ x)

/-- Counting-ring tower projection compatibility with the coend counit:
`ε_low (coendTowerMap Red c) = algebraMap R_high R_low (ε_high c)`. -/
theorem coendTowerMap_counit {R_high R_low : Type u} [CommRing R_high] [CommRing R_low]
    [Algebra R_high R_low]
    {F_high : LocalObserverFrame C R_high} {F_low : LocalObserverFrame C R_low}
    (Red : CoendTowerReduction F_high F_low) (c : MatrixCoeffCoend F_high) :
    coendCounit F_low (RestrictScalars.addEquiv R_high R_low _ (coendTowerMap Red c)) =
      algebraMap R_high R_low (coendCounit F_high c) := by
  let lhsMap : MatrixCoeffCoend F_high →ₗ[R_high] R_low :=
    { toFun := fun z =>
        coendCounit F_low (RestrictScalars.addEquiv R_high R_low _ (coendTowerMap Red z))
      map_add' := fun z₁ z₂ => by simp [map_add]
      map_smul' := fun r z => by
        simp only [RingHom.id_apply, map_smul, RestrictScalars.addEquiv_map_smul]
        exact algebraMap_smul R_low r _ }
  have heq : lhsMap = (Algebra.linearMap R_high R_low).comp (coendCounit F_high) := by
    apply coend_hom_ext
    intro X φ x
    change coendCounit F_low
        (RestrictScalars.addEquiv R_high R_low _
          (coendTowerMap Red (coendMk F_high X φ x))) =
      algebraMap R_high R_low (coendCounit F_high (coendMk F_high X φ x))
    have hmk : coendTowerMap Red (coendMk F_high X φ x) = coendTowerBil Red X φ x := by
      exact @coendLift_mk C _ R_high _ _ F_high
        (RestrictScalars R_high R_low (MatrixCoeffCoend F_low)) _
        (RestrictScalars.module R_high R_low (MatrixCoeffCoend F_low))
        (fun X => coendTowerBil Red X)
        (fun {_ _} f φ x => coendTowerBil_dinat Red f φ x) X φ x
    rw [hmk]
    change coendCounit F_low
        (RestrictScalars.addEquiv R_high R_low _
          ((RestrictScalars.addEquiv R_high R_low _).symm
            (coendMk F_low X
              (RestrictScalars.addEquiv R_high R_low _ (Red.reduceDual X φ))
              (RestrictScalars.addEquiv R_high R_low _ (Red.reduceMod X x))))) = _
    rw [AddEquiv.apply_symm_apply, coendCounit_mk, coendCounit_mk, Red.counit_reduce]
  exact LinearMap.congr_fun heq c

/-- Master theorem for `thm:aether-as-observer-colimit`: in any flat cocycle-coherent observer
network over `[CommRing R_N]`, (1) every local colimit leg `ι_a : C_a → ObserverColimit Net` is an
`R_N`-coalgebra isomorphism intertwining both counit and comultiplication (no observer frame is
algebraically privileged), (2) for every pair of observers `(a, b)`, the composite transition
`(ι_b)⁻¹ ∘ ι_a` recovers the flat kite-span coalgebra isomorphism `Φ_{ab}`, and (3) the colimit
cocone identifies `ι_b (Φ_{ab} c) = ι_a c`. -/
theorem aether_as_observer_colimit (Net : CoherentObserverNetwork C R_N) (a b : Net.Idx)
    (c : MatrixCoeffCoend (Net.frame a)) :
    Coalgebra.counit (R := R_N) ((colimitLegCoalgIso Net a).toLinearEquiv c) =
        Coalgebra.counit (R := R_N) c ∧
      TensorProduct.map
          (colimitLegCoalgIso Net a).toLinearEquiv.toLinearMap
          (colimitLegCoalgIso Net a).toLinearEquiv.toLinearMap
          (Coalgebra.comul (R := R_N) c) =
        Coalgebra.comul (R := R_N) ((colimitLegCoalgIso Net a).toLinearEquiv c) ∧
      (colimitLegCoalgIso Net b).symm.toLinearEquiv ((colimitLegCoalgIso Net a).toLinearEquiv c) =
        (coendTransportCoalgIso (Net.span a b)).toLinearEquiv c ∧
      colimitLeg Net b (coendTransport (Net.span a b) c) = colimitLeg Net a c := by
  refine ⟨(colimitLegCoalgIso Net a).counit_eq c,
    (colimitLegCoalgIso Net a).comul_eq c, ?_, colimitLeg_glue Net a b c⟩
  simp [colimitLegCoalgIso, CoalgIso.symm, coendTransportCoalgIso]

end FlatKiteSpanAndObserverColimit

section TruncatedJetWorkedExample

universe u

/-- Single-object index category `JetObj` representing a fixed finite jet truncation stage
`M_J = R_N[z]/(z^{J+1}) ≅ (Fin (J + 1) → R_N)`. -/
inductive JetObj : Type u
  | stage : JetObj
deriving DecidableEq

/-- Trivial one-object `SmallCategory` instance on `JetObj`. -/
instance instSmallCategoryJetObj : SmallCategory (JetObj.{u}) where
  Hom _ _ := PUnit.{u + 1}
  id _ := PUnit.unit
  comp _ _ := PUnit.unit

/-- Concrete truncated jet module `M_J = (Fin (J + 1) → R_N)` representing `R_N[z]/(z^{J+1})` in
the monomial basis `1, z, …, z^J` over any commutative ring `R_N` (simultaneously valid over `ℂ`
and over finite machine rings `ℤ/2^N ℤ`). -/
abbrev TruncatedJetMod (R_N : Type u) (J : ℕ) : Type u :=
  Fin (J + 1) → R_N

/-- Canonical constructive `DualPair` on `TruncatedJetMod R_N J` with `rank = J + 1` and identity
section/projection retracts. -/
def truncatedJetDualPair (R_N : Type u) [CommRing R_N] (J : ℕ) :
    DualPair R_N (TruncatedJetMod R_N J) where
  rank := J + 1
  sect := LinearMap.id
  proj := LinearMap.id
  retract := rfl

/-- Kronecker-delta pairing `e_i^*(e_j) = δ_{ij}` of the canonical basis `1, z, …, z^J` and dual
basis on `TruncatedJetMod R_N J`. -/
theorem truncatedJetDualPair_eval {R_N : Type u} [CommRing R_N] (J : ℕ) (i j : Fin (J + 1)) :
    (truncatedJetDualPair R_N J).dualFunctional i ((truncatedJetDualPair R_N J).basisElem j) =
      if i = j then 1 else 0 := by
  unfold truncatedJetDualPair DualPair.dualFunctional DualPair.basisElem
  simp [Pi.single_apply]

/-- Local observer fiber frame attached to the truncated jet module `R_N[z]/(z^{J+1})`. -/
def truncatedJetFrame (R_N : Type u) [CommRing R_N] (J : ℕ) :
    LocalObserverFrame JetObj.{u} R_N where
  objMod := fun _ => TruncatedJetMod R_N J
  map := fun _ => LinearMap.id
  map_id := fun _ => rfl
  map_comp := fun _ _ => rfl
  dualPair := fun _ => truncatedJetDualPair R_N J

/-- Elementary matrix-coefficient generator `E_{ij} = [e_i^* ⊗ e_j]` in the coend coalgebra of
`truncatedJetFrame R_N J`. -/
def jetMatrixCoeff (R_N : Type u) [CommRing R_N] (J : ℕ) (i j : Fin (J + 1)) :
    MatrixCoeffCoend (truncatedJetFrame R_N J) :=
  coendMk (truncatedJetFrame R_N J) JetObj.stage
    ((truncatedJetDualPair R_N J).dualFunctional i)
    ((truncatedJetDualPair R_N J).basisElem j)

/-- Exact Kronecker-delta counit law `ε(e_i^* ⊗ e_j) = δ_{ij}` on `R_N[z]/(z^{J+1})`. -/
theorem jetMatrixCoeff_counit {R_N : Type u} [CommRing R_N] (J : ℕ) (i j : Fin (J + 1)) :
    coendCounit (truncatedJetFrame R_N J) (jetMatrixCoeff R_N J i j) =
      if i = j then 1 else 0 := by
  unfold jetMatrixCoeff
  erw [coendCounit_mk]
  exact truncatedJetDualPair_eval J i j

/-- Exact matrix-coalgebra comultiplication law
`Δ(e_i^* ⊗ e_j) = ∑_{k=0}^J (e_i^* ⊗ e_k) ⊗ (e_k^* ⊗ e_j)` on `R_N[z]/(z^{J+1})`. -/
theorem jetMatrixCoeff_comul {R_N : Type u} [CommRing R_N] (J : ℕ) (i j : Fin (J + 1)) :
    coendComul (truncatedJetFrame R_N J) (jetMatrixCoeff R_N J i j) =
      ∑ k : Fin (J + 1),
        jetMatrixCoeff R_N J i k ⊗ₜ[R_N] jetMatrixCoeff R_N J k j := by
  unfold jetMatrixCoeff
  erw [coendComul_mk]
  rfl

/-- Diagonal multiplicative scaling `z^k ↦ q₁^k z^k` on `R_N[z]/(z^{J+1})` induced by an invertible
first-step causal glide parameter `q₁` (`q₁ * qi₁ = 1`, e.g. `qi₁ = 1 - ε` at `s₁ = F(0, ε) = ε`). -/
def jetGlideScalingEquiv {R_N : Type u} [CommRing R_N] (J : ℕ)
    (q₁ qi₁ : R_N) (hq₁ : q₁ * qi₁ = 1) :
    TruncatedJetMod R_N J ≃ₗ[R_N] TruncatedJetMod R_N J where
  toFun := fun v k => q₁ ^ (k : ℕ) * v k
  map_add' := fun v w => by
    ext k
    simp [mul_add]
  map_smul' := fun r v => by
    ext k
    simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]
    ring
  invFun := fun v k => qi₁ ^ (k : ℕ) * v k
  left_inv := fun v => by
    ext k
    calc
      qi₁ ^ (k : ℕ) * (q₁ ^ (k : ℕ) * v k) = (q₁ * qi₁) ^ (k : ℕ) * v k := by
        rw [mul_pow]
        ring
      _ = v k := by rw [hq₁, one_pow, one_mul]
  right_inv := fun v => by
    ext k
    calc
      q₁ ^ (k : ℕ) * (qi₁ ^ (k : ℕ) * v k) = (q₁ * qi₁) ^ (k : ℕ) * v k := by
        rw [mul_pow]
        ring
      _ = v k := by rw [hq₁, one_pow, one_mul]

/-- Flat kite-span automorphism of `truncatedJetFrame R_N J` induced by the multiplicative causal
glide scaling `z ↦ q₁ z`. -/
def jetGlideFlatSpan {R_N : Type u} [CommRing R_N] (J : ℕ)
    (q₁ qi₁ : R_N) (hq₁ : q₁ * qi₁ = 1) :
    FlatKiteSpan (truncatedJetFrame R_N J) (truncatedJetFrame R_N J) where
  equiv := fun _ => jetGlideScalingEquiv J q₁ qi₁ hq₁
  natural := fun _ _ => rfl

/-- Exact action of the multiplicative causal glide `z ↦ q₁ z` on the elementary matrix
coefficients `e_i^* ⊗ e_j`:
`Φ_{q₁}(e_i^* ⊗ e_j) = (qi₁^i * q₁^j) • (e_i^* ⊗ e_j)`, leaving diagonal trace modes `i = j`
invariant (`(qi₁ * q₁)^i = 1`) while scaling off-diagonal coherence modes by `qi₁^i * q₁^j`. -/
theorem jetGlideFlatSpan_transport_matrixCoeff {R_N : Type u} [CommRing R_N] (J : ℕ)
    (q₁ qi₁ : R_N) (hq₁ : q₁ * qi₁ = 1) (i j : Fin (J + 1)) :
    coendTransport (jetGlideFlatSpan J q₁ qi₁ hq₁) (jetMatrixCoeff R_N J i j) =
      (qi₁ ^ (i : ℕ) * q₁ ^ (j : ℕ)) • jetMatrixCoeff R_N J i j := by
  unfold jetMatrixCoeff
  erw [coendTransport_mk]
  have hvec :
      (jetGlideFlatSpan J q₁ qi₁ hq₁).equiv JetObj.stage
          ((truncatedJetDualPair R_N J).basisElem j) =
        (q₁ ^ (j : ℕ)) • (truncatedJetDualPair R_N J).basisElem j := by
    funext k
    change q₁ ^ (k : ℕ) * (Pi.single j (1 : R_N) : Fin (J + 1) → R_N) k =
      q₁ ^ (j : ℕ) * (Pi.single j (1 : R_N) : Fin (J + 1) → R_N) k
    by_cases hkj : k = j
    · subst hkj
      simp
    · simp [Pi.single_eq_of_ne hkj]
  have hdual :
      ((truncatedJetDualPair R_N J).dualFunctional i).comp
          ((jetGlideFlatSpan J q₁ qi₁ hq₁).equiv JetObj.stage).symm.toLinearMap =
        (qi₁ ^ (i : ℕ)) • (truncatedJetDualPair R_N J).dualFunctional i := by
    ext v
    rfl
  erw [hvec, hdual, coendMk_smul_left, coendMk_smul_right, smul_smul]

end TruncatedJetWorkedExample

section EveryItem

universe u

variable {C : Type u} [SmallCategory C] [DecidableEq C] {R_N : Type u} [CommRing R_N]

/-- The counit is multiplicative for the graded product, on all elements. -/
theorem coendCounit_gradedCoendMul {C₁ C₂ C₁₂ : Type u} [SmallCategory C₁] [SmallCategory C₂] [SmallCategory C₁₂]
    [DecidableEq C₁] [DecidableEq C₂] [DecidableEq C₁₂] {F₁ : LocalObserverFrame C₁ R_N} {F₂ : LocalObserverFrame C₂ R_N}
    {F₁₂ : LocalObserverFrame C₁₂ R_N} (G : GradedCoendPairing F₁ F₂ F₁₂) (c₁ : MatrixCoeffCoend F₁) (c₂ : MatrixCoeffCoend F₂) :
    coendCounit F₁₂ (gradedCoendMul G (c₁ ⊗ₜ[R_N] c₂)) = coendCounit F₁ c₁ * coendCounit F₂ c₂ := by
  have h : (TensorProduct.mk R_N _ _).compr₂ ((coendCounit F₁₂).comp (gradedCoendMul G)) =
      (LinearMap.mul R_N R_N).compl₁₂ (coendCounit F₁) (coendCounit F₂) := by
    apply coend_hom_ext
    intro X₁ φ₁ x₁
    apply coend_hom_ext
    intro X₂ φ₂ x₂
    exact coendCounit_gradedCoendMul_tmul G X₁ φ₁ x₁ X₂ φ₂ x₂
  exact LinearMap.congr_fun (LinearMap.congr_fun h c₁) c₂

/-- **Every item of `thm:aether-as-observer-colimit`.** (1) On generators the counit is the trace, and the comultiplication is the
displayed sum for every finite-free retract of the fibre. It is coassociative and counital. A tensor pairing induces a product for
which the counit is multiplicative. (2) A flat span induces a coalgebra isomorphism, given on generators by the displayed formula,
and this is functorial. (3) Every leg of the colimit is a coalgebra isomorphism, and the legs differ by the maps of the spans.
(4) A reduction of the fibres along a homomorphism of counting rings induces a map of the coends that commutes with the counits. -/
theorem aether_as_observer_colimit_every_item :
    ((∀ F : LocalObserverFrame C R_N,
        (∀ (X : C) (φ : Module.Dual R_N (F.objMod X)) (x : F.objMod X), Coalgebra.counit (R := R_N) (coendMk F X φ x) = φ x ∧
          ∀ P : DualPair R_N (F.objMod X), Coalgebra.comul (R := R_N) (coendMk F X φ x) =
            ∑ i : Fin P.rank, coendMk F X φ (P.basisElem i) ⊗ₜ[R_N] coendMk F X (P.dualFunctional i) x) ∧
        TensorProduct.assoc R_N (MatrixCoeffCoend F) (MatrixCoeffCoend F) (MatrixCoeffCoend F) ∘ₗ
            (coendComul F).rTensor (MatrixCoeffCoend F) ∘ₗ coendComul F =
          (coendComul F).lTensor (MatrixCoeffCoend F) ∘ₗ coendComul F ∧
        (coendCounit F).rTensor (MatrixCoeffCoend F) ∘ₗ coendComul F = TensorProduct.mk R_N R_N (MatrixCoeffCoend F) 1 ∧
        (coendCounit F).lTensor (MatrixCoeffCoend F) ∘ₗ coendComul F = (TensorProduct.mk R_N (MatrixCoeffCoend F) R_N).flip 1) ∧
      ∀ {C₁ C₂ C₁₂ : Type u} [SmallCategory C₁] [SmallCategory C₂] [SmallCategory C₁₂] [DecidableEq C₁] [DecidableEq C₂]
        [DecidableEq C₁₂] {F₁ : LocalObserverFrame C₁ R_N} {F₂ : LocalObserverFrame C₂ R_N} {F₁₂ : LocalObserverFrame C₁₂ R_N}
        (G : GradedCoendPairing F₁ F₂ F₁₂),
        (∀ X₁ φ₁ x₁ X₂ φ₂ x₂, gradedCoendMul G (coendMk F₁ X₁ φ₁ x₁ ⊗ₜ[R_N] coendMk F₂ X₂ φ₂ x₂) =
          coendMk F₁₂ (G.pairObj X₁ X₂) (G.mulDual X₁ X₂ φ₁ φ₂) (G.mulMod X₁ X₂ x₁ x₂)) ∧
        ∀ c₁ c₂, Coalgebra.counit (R := R_N) (gradedCoendMul G (c₁ ⊗ₜ[R_N] c₂)) =
          Coalgebra.counit (R := R_N) c₁ * Coalgebra.counit (R := R_N) c₂) ∧
    ((∀ {F₁ F₂ : LocalObserverFrame C R_N} (S : FlatKiteSpan F₁ F₂),
        (∀ X φ x, (coendTransportCoalgIso S).toLinearEquiv (coendMk F₁ X φ x) =
          coendMk F₂ X (φ.comp (S.equiv X).symm.toLinearMap) (S.equiv X x)) ∧
        ∀ c, Coalgebra.counit (R := R_N) ((coendTransportCoalgIso S).toLinearEquiv c) = Coalgebra.counit (R := R_N) c ∧
          TensorProduct.map (coendTransportCoalgIso S).toLinearEquiv.toLinearMap (coendTransportCoalgIso S).toLinearEquiv.toLinearMap
            (Coalgebra.comul (R := R_N) c) = Coalgebra.comul (R := R_N) ((coendTransportCoalgIso S).toLinearEquiv c)) ∧
      (∀ (F : LocalObserverFrame C R_N) c, (coendTransportCoalgIso (FlatKiteSpan.refl F)).toLinearEquiv c = c) ∧
      ∀ {F₁ F₂ F₃ : LocalObserverFrame C R_N} (S : FlatKiteSpan F₁ F₂) (T : FlatKiteSpan F₂ F₃) (U : FlatKiteSpan F₁ F₃),
        S.trans T = U → ∀ c, (coendTransportCoalgIso T).toLinearEquiv ((coendTransportCoalgIso S).toLinearEquiv c) =
          (coendTransportCoalgIso U).toLinearEquiv c) ∧
    (∀ (Net : CoherentObserverNetwork C R_N) (a b : Net.Idx) (c : MatrixCoeffCoend (Net.frame a)),
      (colimitLegCoalgIso Net a).toLinearEquiv c = colimitLeg Net a c ∧
      Coalgebra.counit (R := R_N) ((colimitLegCoalgIso Net a).toLinearEquiv c) = Coalgebra.counit (R := R_N) c ∧
      TensorProduct.map (colimitLegCoalgIso Net a).toLinearEquiv.toLinearMap (colimitLegCoalgIso Net a).toLinearEquiv.toLinearMap
        (Coalgebra.comul (R := R_N) c) = Coalgebra.comul (R := R_N) ((colimitLegCoalgIso Net a).toLinearEquiv c) ∧
      (colimitLegCoalgIso Net b).symm.toLinearEquiv ((colimitLegCoalgIso Net a).toLinearEquiv c) =
        (coendTransportCoalgIso (Net.span a b)).toLinearEquiv c ∧
      colimitLeg Net b ((coendTransportCoalgIso (Net.span a b)).toLinearEquiv c) = colimitLeg Net a c) ∧
    ∀ {R_high R_low : Type u} [CommRing R_high] [CommRing R_low] [Algebra R_high R_low] {F_high : LocalObserverFrame C R_high}
      {F_low : LocalObserverFrame C R_low} (Red : CoendTowerReduction F_high F_low),
      (∀ X φ x, RestrictScalars.addEquiv R_high R_low _ (coendTowerMap Red (coendMk F_high X φ x)) =
        coendMk F_low X (RestrictScalars.addEquiv R_high R_low _ (Red.reduceDual X φ))
          (RestrictScalars.addEquiv R_high R_low _ (Red.reduceMod X x))) ∧
      ∀ c, Coalgebra.counit (R := R_low) (RestrictScalars.addEquiv R_high R_low _ (coendTowerMap Red c)) =
        algebraMap R_high R_low (Coalgebra.counit (R := R_high) c) := by
  refine ⟨⟨fun F => ⟨fun X φ x => ⟨coendCounit_mk F X φ x, fun P => coendComul_mk_any_pair F X P φ x⟩, coend_coassoc F,
      coend_rTensor_counit_comul F, coend_lTensor_counit_comul F⟩,
      fun G => ⟨gradedCoendMul_mk_tmul G, coendCounit_gradedCoendMul G⟩⟩,
    ⟨fun S => ⟨coendTransport_mk S, fun c => ⟨(coendTransportCoalgIso S).counit_eq c, (coendTransportCoalgIso S).comul_eq c⟩⟩,
      fun F c => LinearMap.congr_fun (coendTransport_refl F) c,
      fun S T U h c => by subst h; exact (LinearMap.congr_fun (coendTransport_trans S T) c).symm⟩,
    fun Net a b c => ⟨rfl, aether_as_observer_colimit Net a b c⟩, fun Red => ⟨fun X φ x => ?_, coendTowerMap_counit Red⟩⟩
  have hmk : coendTowerMap Red (coendMk _ X φ x) = coendTowerBil Red X φ x := by
    exact @coendLift_mk C _ _ _ _ _
      (RestrictScalars _ _ (MatrixCoeffCoend _)) _
      (RestrictScalars.module _ _ (MatrixCoeffCoend _))
      (fun X => coendTowerBil Red X)
      (fun {_ _} f φ x => coendTowerBil_dinat Red f φ x) X φ x
  rw [hmk]
  rfl

end EveryItem

end QOU.Core.ObserverCoendColimit
