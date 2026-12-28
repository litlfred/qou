/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Core.CategoricalFoundations
import QOU.Core.OntologicalTranscriptionAndCountingTower
import QOU.PreTranscription.T2BraidedPreFibre
import Mathlib.Tactic.CategoryTheory.Coherence
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.TensorProduct.Basic
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith

/-!
# Functorial Semantics of Quantum Universes, `HopfHaarData`, Clean `QOUModel R`, and Emergent Unitarity

Formalizes over generic commutative counting rings `[CommRing R]` and ordered fields
`[Field K] [LinearOrder K] [IsStrictOrderedRing K]` (`0 sorry`, standard axioms only,
`0` `Real.*` / `Complex.*` / `NormedSpace` imports, `0` `[Coev]`, `0` square roots):

1. **§1 Pre-Archimedean `HopfHaarData C` vs. Finite-Rank `FrobeniusHopfData C` & `RingFreeQuantumUniverse`:**
   - `HopfHaarData C`: Hopf algebra `(A, μ, η, Δ, ε, S)` equipped with a left- and right-invariant
     Haar integral `haarIntegral : A ⟶ 𝟙_ C` and induced bilinear pairing `ev := mul ≫ haarIntegral`,
     carrying **zero** global `coevaluation` and **zero** `Δ_Hopf = Δ_Frob` identification so
     infinite coordinate Hopf algebras (`O(SU(2))`, `O_q(SU(2))` over `ℤ[q±¹]`) avoid Pareigis
     finite-projectivity collapse (`[pareigis1971]`, `[vandaele1998]`).
   - `PeterWeylFrobeniusTruncation`: bridges finite-rank `QOU.FrobeniusHopfData C` truncations
     `A_{≤ J}` (`[lyubashenko1995]`) to `HopfHaarData C`.
   - `RingFreeQuantumUniverse`: ring-free pair `(C, A)` over balanced braided monoidal `C` with
     natural **frame coaction** `δ_X : X ⟶ A ⊗ X` (`[bartlett-rudolph-spekkens2007]`,
     `[giacomini-castro-ruiz-brukner2019]`, `[vanrietvelde-hohn-giroud-castro-ruiz2020]`) and
     derived Haar-dual **convolution action** `▷_X : A ⊗ X ⟶ X` (`convActionApp_naturality`).

2. **§2 Clean, Light `QUModel R`, Observable Quotient `C ↠ C_τ ↪ ModuleCat R`, & Symmetric-Braided No-Go:**
   - `ObservableQuotient τ`: canonical factorization `C ↠[observableProj] C_τ ↪[observableBarFibre] E`
     (`Full` + `Faithful`, tolerating unfaithful braid kernels at `n ≥ 4`, `[cooper-long1997]`,
     `[bigelow1999]`, `[lawvere1963]`).
   - `symmetric_braided_fibre_forces_involutive_braiding`: proves any faithful braided functor into
     a symmetric monoidal category (`(ModuleCat R, flip)`) forces `β_{X,Y} ≫ β_{Y,X} = 𝟙`.
   - `QUModel R` & `QUModelSpecialization`: clean, light functorial models over `[CommRing R]`
     (zero `[Faithful]` on raw `C`, zero Hilbert/unitarity fields) + zero-breakage adapters to
     `QOU.QuantumUniverse R` (`CategoricalFoundations.lean`).

3. **§3 Clean, Light `QOUModel R` & Canonical Two-Layer Readout (`closedEval` + `fibreTrace`):**
   - `QOUModel R`: imposes duals for objects with finitely generated projective fibre, non-degenerate Haar pairing `Function.Injective haarPairingMap`
     (`ker τ(ev_A)^♭ = 0`), reduced-adjoint observability, antisymmetric volume `Λ²_R V ≅ 𝟙_ D`
     (proving `transcribed_exteriorSquare_iso_unit`), and local 2-strand chirality
     `τ(β_{V₀,V₀}) ≠ τ(β_{V₀,V₀}⁻¹)` (proving `two_strand_braiding_sq_ne_id`).
   - Canonical Two-Layer Readout: pre-`τ` `closedEval : End(𝟙_ C) →* R` on closed single-particle
     links and post-`τ` `fibreTrace : Matrix (Fin n) (Fin n) R →ₗ[R] R` on module endomorphisms,
     together with `matrix_tracial_eq_smul_trace` proving `tr_R` is the unique tracial `R`-linear
     functional up to normalization over every `[CommRing R]`.

4. **§4 Three `[CommRing R]` Naturality Theorems:**
   - Tannakian end comparison `tannakianEndComparison` & coend wedge `matrixCoeffMap_dinatural`
     (`[ulbrich1990]`, `[deligne1990]`, `[lusztig1993]`).
   - Monoidal gauge naturality `monoidalAut_app_unit_eq_id` + exact `[CommRing R]` `SL₂(R)` volume
     theorem `preserves_altVolume2_iff_det_eq_one`.
   - Base-change naturality `tannakian_gauge_and_baseChange_naturality`.

5. **§5 Purely Algebraic Rank-2 & Rational Emergent Unitarity (`0 sorry`, `0` square roots):**
   - `classical_limit_forces_rank_two`: `n * (n - 1) = 2 ↔ n = 2` and `n.choose 2 = 1 ↔ n = 2`,
     excluding all `n ≥ 3` non-unitary Bichon functors at the `q ↦ 1` swap specialization without
     assuming unitarity!
   - `bichon_rank_two_discriminant_identities` & `rank_two_emergent_unitarity`: over any ordered
     field `K` (`q > 0, q ≠ 1`), proves that every `E ∈ GL₂(K)` satisfying Bichon's loop equation
     `Tr(E⁻¹ Eᵀ) = -(q + q⁻¹)` has exact-square discriminant `((q-1)/(q+1)·(b-c))² > 0`, constructs
     an explicit rational `G ∈ GL₂(K)` with `Gᵀ E G = E_std` (`!![0, 1; -q⁻¹, 0]`), and proves the
     induced metric `H = (G Gᵀ)⁻¹` is symmetric and strictly positive-definite (`vᵀ H v > 0` for
     all `v ≠ 0`) with `E_std² = -q⁻¹ I₂` and `q · Tr(E_stdᵀ E_std) = q + q⁻¹`!

-- Ref: [lawvere1963] F. W. Lawvere, Proc. Natl. Acad. Sci. USA 50 (1963), 869–872.
-- Ref: [lack2004] S. Lack, Theory Appl. Categ. 13 (2004), 147–163.
-- Ref: [pareigis1971] B. Pareigis, J. Algebra 18 (1971), 588–596.
-- Ref: [vandaele1998] A. Van Daele, Adv. Math. 140 (1998), 323–366.
-- Ref: [lyubashenko1995] V. Lyubashenko, J. Pure Appl. Algebra 98 (1995), 279–327.
-- Ref: [ulbrich1990] K.-H. Ulbrich, Israel J. Math. 72 (1990), 252–256.
-- Ref: [bartlett-rudolph-spekkens2007] S. D. Bartlett, T. Rudolph, R. W. Spekkens, Rev. Mod. Phys. 79 (2007), 555–609.
-- Ref: [giacomini-castro-ruiz-brukner2019] F. Giacomini, E. Castro-Ruiz, Č. Brukner, Nat. Commun. 10 (2019), 494.
-- Ref: [vanrietvelde-hohn-giroud-castro-ruiz2020] A. Vanrietvelde, P. A. Höhn, F. Giacomini, E. Castro-Ruiz, switching quantum reference frames via a perspective-neutral framework, Quantum 4 (2020), 225.
-- Ref: [toen-vaquie2009] B. Toën, M. Vaquié, J. K-Theory 3 (2009), 437–500.
-- Ref: [cooper-long1997] D. Cooper, D. D. Long, Invent. Math. 127 (1997), 535–570.
-- Ref: [bigelow1999] S. J. Bigelow, Geom. Topol. 3 (1999), 397–404.
-- Ref: [reshetikhin-turaev1990] N. Reshetikhin, V. G. Turaev, Commun. Math. Phys. 127 (1990), 1–26.
-- Ref: [kock2004] J. Kock, Frobenius Algebras and 2D TQFTs, CUP (2004).
-- Ref: [lusztig1993] G. Lusztig, Introduction to Quantum Groups, Birkhäuser (1993).
-- Ref: [deligne1990] P. Deligne, Catégories tannakiennes, Grothendieck Festschrift II (1990).
-- Ref: [bichon2003] J. Bichon, Geom. Dedicata 100 (2003), 153–185.
-/

set_option autoImplicit false

namespace QOU.Core.FunctorialModels

open CategoryTheory
open scoped CategoryTheory CategoryTheory.MonoidalCategory TensorProduct
open QOU.Core.DenominatorFreeCommRingFormulations
open QOU.Core.OntologicalTranscriptionAndCountingTower

universe u v u' v' w w'

/-! ## §1 Pre-Archimedean `HopfHaarData C`, Truncations `A_{≤ J}`, & `RingFreeQuantumUniverse` -/

/-- **Pre-Archimedean Hopf–Haar Data (`HopfHaarData C`):**
A braided Hopf algebra `(A, μ, η, Δ, ε, S)` in `C` equipped with a left- and right-invariant
**Haar integral** `haarIntegral : A ⟶ 𝟙_ C`. Carries **no** global `coevaluation : 𝟙_ C ⟶ A ⊗ A`
and **no** `Δ_Hopf = Δ_Frob` axiom, avoiding Pareigis finite-projectivity collapse (`[pareigis1971]`)
on infinite coordinate Hopf algebras (`O(SU(2))`, `O_q(SU(2))` over `ℤ[q±¹]`, `[vandaele1998]`). -/
structure HopfHaarData (C : Type u) [Category.{v} C] [MonoidalCategory C] [BraidedCategory C] where
  /-- Underlying aether object `A ∈ Ob(C)`. -/
  obj : C
  /-- Multiplication `μ : A ⊗ A ⟶ A`. -/
  mul : (obj ⊗ obj) ⟶ obj
  /-- Unit `η : 𝟙_ C ⟶ A`. -/
  unit : (𝟙_ C) ⟶ obj
  /-- Comultiplication `Δ : A ⟶ A ⊗ A`. -/
  comul : obj ⟶ (obj ⊗ obj)
  /-- Counit `ε : A ⟶ 𝟙_ C`. -/
  counit : obj ⟶ (𝟙_ C)
  /-- Antipode `S : A ⟶ A`. -/
  antipode : obj ⟶ obj
  /-- Invariant Haar integral `∫_A : A ⟶ 𝟙_ C`. -/
  haarIntegral : obj ⟶ (𝟙_ C)
  /-- Left unit law `(η ▷ A) ≫ μ = λ_A`. -/
  one_mul : (unit ▷ obj) ≫ mul = (λ_ obj).hom
  /-- Right unit law `(A ◁ η) ≫ μ = ρ_A`. -/
  mul_one : (obj ◁ unit) ≫ mul = (ρ_ obj).hom
  /-- Associativity `(μ ▷ A) ≫ μ = α ≫ (A ◁ μ) ≫ μ`. -/
  mul_assoc : (mul ▷ obj) ≫ mul = (α_ obj obj obj).hom ≫ (obj ◁ mul) ≫ mul
  /-- Left counit law `Δ ≫ (ε ▷ A) = λ_A⁻¹`. -/
  counit_comul : comul ≫ (counit ▷ obj) = (λ_ obj).inv
  /-- Right counit law `Δ ≫ (A ◁ ε) = ρ_A⁻¹`. -/
  comul_counit : comul ≫ (obj ◁ counit) = (ρ_ obj).inv
  /-- Coassociativity `Δ ≫ (A ◁ Δ) = Δ ≫ (Δ ▷ A) ≫ α`. -/
  comul_assoc : comul ≫ (obj ◁ comul) = comul ≫ (comul ▷ obj) ≫ (α_ obj obj obj).hom
  /-- Braided anti-multiplicativity of `S`. -/
  antipode_anti_mul :
    mul ≫ antipode = (antipode ⊗ₘ antipode) ≫ (β_ obj obj).hom ≫ mul
  /-- Braided anti-comultiplicativity of `S`. -/
  antipode_anti_comul :
    antipode ≫ comul = comul ≫ (β_ obj obj).hom ≫ (antipode ⊗ₘ antipode)
  /-- `S` fixes `η`. -/
  antipode_unit : unit ≫ antipode = unit
  /-- `S` fixes `ε`. -/
  antipode_counit : antipode ≫ counit = counit
  /-- `S`-invariance of the Haar integral `S ≫ ∫_A = ∫_A`. -/
  antipode_haarIntegral : antipode ≫ haarIntegral = haarIntegral
  /-- Left Haar invariance: `(A ◁ ∫_A) ∘ Δ = η ∘ ∫_A` (modulo `ρ_A`). -/
  haar_left_invariant :
    comul ≫ (obj ◁ haarIntegral) ≫ (ρ_ obj).hom = haarIntegral ≫ unit
  /-- Right Haar invariance: `(∫_A ▷ A) ∘ Δ = η ∘ ∫_A` (modulo `λ_A`). -/
  haar_right_invariant :
    comul ≫ (haarIntegral ▷ obj) ≫ (λ_ obj).hom = haarIntegral ≫ unit
  /-- Normalisability: the Haar integral of the unit, `c = ∫_A ∘ η ∈ End(𝟙)`, is invertible.
  Rescaling by `c⁻¹` then gives a normalised integral (owner card 2026-12-13). -/
  haar_normalisable : IsIso (unit ≫ haarIntegral)

namespace HopfHaarData

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]

/-- Bilinear Haar evaluation pairing `ev_A := μ ≫ ∫_A : A ⊗ A ⟶ 𝟙_ C`. -/
def ev (H : HopfHaarData C) : (H.obj ⊗ H.obj) ⟶ (𝟙_ C) :=
  H.mul ≫ H.haarIntegral

end HopfHaarData

/-- **Finite-Rank Peter–Weyl Frobenius Truncation (`PeterWeylFrobeniusTruncation`):**
Exhibits a finite-rank `FrobeniusHopfData` subobject `A_{≤ J} ↪ A` (carrying self-duality
`coevaluation` and untwisted trace symmetry) whose evaluation agrees with the restriction of the
ambient Haar pairing `H.ev`. -/
structure PeterWeylFrobeniusTruncation {C : Type u} [Category.{v} C] [MonoidalCategory C]
    [BraidedCategory C] (H : HopfHaarData C) where
  /-- Finite-rank Frobenius–Hopf truncation `A_{≤ J}`. -/
  truncFrob : QOU.FrobeniusHopfData C
  /-- Monomorphic inclusion `ι_J : A_{≤ J} ⟶ A`. -/
  incl : truncFrob.obj ⟶ H.obj
  incl_mono : Mono incl
  /-- Untwisted Frobenius trace symmetry on `A_{≤ J}`. -/
  frobenius_symmetric : ∀ f : truncFrob.obj ⟶ truncFrob.obj,
    truncFrob.leftTrace f = truncFrob.rightTrace f
  /-- Compatibility of the Frobenius pairing on `A_{≤ J}` with `H.ev`. -/
  ev_compat : (incl ⊗ₘ incl) ≫ H.ev = truncFrob.ev

/-- Canonical `HopfHaarData` on `𝟙_ C` whenever `(β_ (𝟙_ C) (𝟙_ C)).hom = 𝟙 _`. -/
def unitHopfHaarDataOfUnitBraidingId (C : Type u) [Category.{v} C] [MonoidalCategory C]
    [BraidedCategory C] (hβ : (β_ (𝟙_ C) (𝟙_ C)).hom = 𝟙 (𝟙_ C ⊗ 𝟙_ C)) :
    HopfHaarData C where
  obj := 𝟙_ C
  mul := (λ_ (𝟙_ C)).hom
  unit := 𝟙 (𝟙_ C)
  comul := (λ_ (𝟙_ C)).inv
  counit := 𝟙 (𝟙_ C)
  antipode := 𝟙 (𝟙_ C)
  haarIntegral := 𝟙 (𝟙_ C)
  one_mul := by coherence
  mul_one := by coherence
  mul_assoc := by coherence
  counit_comul := by coherence
  comul_counit := by coherence
  comul_assoc := by coherence
  antipode_anti_mul := by
    rw [hβ]
    coherence
  antipode_anti_comul := by
    rw [hβ]
    coherence
  antipode_unit := Category.id_comp _
  antipode_counit := Category.id_comp _
  antipode_haarIntegral := Category.id_comp _
  haar_left_invariant := by coherence
  haar_right_invariant := by coherence
  haar_normalisable := by infer_instance

/-- **Ring-Free Quantum Universe (`RingFreeQuantumUniverse`):**
An ontological pair `(C, A)` consisting of a balanced braided monoidal category `C` (assuming **no**
ground ring, **no** preadditivity, **no** `R`-linearity, and **no** kernels on `C`), a pre-archimedean
`HopfHaarData` object `A ∈ Ob(C)`, and a natural **frame coaction**
`δ : 𝟭 C ⟶ tensorLeft A` (`δ_X : X ⟶ A ⊗ X`). -/
structure RingFreeQuantumUniverse where
  /-- Underlying category of systems and processes. -/
  C : Type u
  [catInst : Category.{v} C]
  [monInst : MonoidalCategory C]
  [braidedInst : @BraidedCategory C catInst monInst]
  [balancedInst : @QOU.BraidKnot.Balanced.BalancedCategory C catInst monInst braidedInst]
  /-- Pre-archimedean Hopf–Haar aether object `A ∈ Ob(C)`. -/
  hopfHaar : @HopfHaarData C catInst monInst braidedInst
  /-- **Frame coaction** `δ : 𝟭 C ⟶ A ⊗ -` (`δ_X : X ⟶ A ⊗ X`, natural in `X`). -/
  aetherCoaction :
    @NatTrans C catInst C catInst (𝟭 C)
      (@MonoidalCategory.tensorLeft C catInst monInst hopfHaar.obj)
  /-- Coassociativity of the frame coaction, `(Δ ⊗ X) ∘ δ_X = (A ⊗ δ_X) ∘ δ_X`. -/
  coaction_coassoc : ∀ X : C, aetherCoaction.app X ≫ (hopfHaar.obj ◁ aetherCoaction.app X) =
    aetherCoaction.app X ≫ (hopfHaar.comul ▷ X) ≫ (α_ hopfHaar.obj hopfHaar.obj X).hom
  /-- Counit law of the frame coaction, `λ_X ∘ (ε ⊗ X) ∘ δ_X = 𝟙`. -/
  coaction_counit : ∀ X : C,
    aetherCoaction.app X ≫ (hopfHaar.counit ▷ X) ≫ (λ_ X).hom = 𝟙 X
  /-- Universality of the frame coaction: every natural family `φ_X : X ⟶ B ⊗ X` factors through
  `δ` by a unique morphism `A ⟶ B`. -/
  coaction_universal : ∀ (B : C)
    (φ : @NatTrans C catInst C catInst (𝟭 C) (@MonoidalCategory.tensorLeft C catInst monInst B)),
    ∃! f : hopfHaar.obj ⟶ B, ∀ X : C, φ.app X = aetherCoaction.app X ≫ (f ▷ X)

namespace RingFreeQuantumUniverse

attribute [instance] RingFreeQuantumUniverse.catInst RingFreeQuantumUniverse.monInst
  RingFreeQuantumUniverse.braidedInst RingFreeQuantumUniverse.balancedInst

variable (U : RingFreeQuantumUniverse.{u, v})

/-- Component `δ_X : X ⟶ A ⊗ X` of the frame coaction on `X ∈ Ob(C)`. -/
def coactionApp (X : U.C) : X ⟶ (U.hopfHaar.obj ⊗ X) :=
  U.aetherCoaction.app X

/-- Naturality of the frame coaction: `f ≫ δ_Y = δ_X ≫ (A ◁ f)` for every process `f : X ⟶ Y`. -/
theorem coactionApp_naturality {X Y : U.C} (f : X ⟶ Y) :
    f ≫ U.coactionApp Y = U.coactionApp X ≫ (U.hopfHaar.obj ◁ f) :=
  U.aetherCoaction.naturality f

/-- Component `▷_X : A ⊗ X ⟶ X` of the Haar-dual **convolution action** derived from `δ_X` and
`ev_A = μ ≫ ∫_A : A ⊗ A ⟶ 𝟙_ C` (requiring zero `coevaluation`!):
`A ⊗ X ⟶[A ◁ δ_X] A ⊗ (A ⊗ X) ⟶[α⁻¹] (A ⊗ A) ⊗ X ⟶[ev_A ▷ X] 𝟙_ C ⊗ X ⟶[λ_ X] X`. -/
def convActionApp (X : U.C) : (U.hopfHaar.obj ⊗ X) ⟶ X :=
  (U.hopfHaar.obj ◁ U.coactionApp X) ≫
    (α_ U.hopfHaar.obj U.hopfHaar.obj X).inv ≫
    (U.hopfHaar.ev ▷ X) ≫
    (λ_ X).hom

/-- **Derived Naturality of the Haar-Dual Convolution Action (`convActionApp_naturality`):**
For every morphism `f : X ⟶ Y` in `U.C`, `(A ◁ f) ≫ ▷_Y = ▷_X ≫ f`. -/
theorem convActionApp_naturality {X Y : U.C} (f : X ⟶ Y) :
    (U.hopfHaar.obj ◁ f) ≫ U.convActionApp Y = U.convActionApp X ≫ f := by
  unfold convActionApp
  let A := U.hopfHaar.obj
  have h1 : (A ◁ f) ≫ (A ◁ U.coactionApp Y) = (A ◁ U.coactionApp X) ≫ (A ◁ (A ◁ f)) := by
    rw [← MonoidalCategory.whiskerLeft_comp, U.coactionApp_naturality f,
      MonoidalCategory.whiskerLeft_comp]
  have h2 : (A ◁ (A ◁ f)) ≫ (α_ A A Y).inv = (α_ A A X).inv ≫ ((A ⊗ A) ◁ f) :=
    MonoidalCategory.associator_inv_naturality_right A A f
  have h3 : ((A ⊗ A) ◁ f) ≫ (U.hopfHaar.ev ▷ Y) = (U.hopfHaar.ev ▷ X) ≫ ((𝟙_ U.C) ◁ f) :=
    MonoidalCategory.whisker_exchange U.hopfHaar.ev f
  have h4 : ((𝟙_ U.C) ◁ f) ≫ (λ_ Y).hom = (λ_ X).hom ≫ f :=
    MonoidalCategory.leftUnitor_naturality f
  calc (A ◁ f) ≫ (A ◁ U.coactionApp Y) ≫ (α_ A A Y).inv ≫ (U.hopfHaar.ev ▷ Y) ≫ (λ_ Y).hom
      = ((A ◁ f) ≫ (A ◁ U.coactionApp Y)) ≫ (α_ A A Y).inv ≫ (U.hopfHaar.ev ▷ Y) ≫ (λ_ Y).hom := by
          simp only [Category.assoc]
    _ = (A ◁ U.coactionApp X) ≫ ((A ◁ (A ◁ f)) ≫ (α_ A A Y).inv) ≫ (U.hopfHaar.ev ▷ Y) ≫ (λ_ Y).hom := by
          rw [h1]; simp only [Category.assoc]
    _ = (A ◁ U.coactionApp X) ≫ (α_ A A X).inv ≫ (((A ⊗ A) ◁ f) ≫ (U.hopfHaar.ev ▷ Y)) ≫ (λ_ Y).hom := by
          rw [h2]; simp only [Category.assoc]
    _ = (A ◁ U.coactionApp X) ≫ (α_ A A X).inv ≫ (U.hopfHaar.ev ▷ X) ≫ (((𝟙_ U.C) ◁ f) ≫ (λ_ Y).hom) := by
          rw [h3]; simp only [Category.assoc]
    _ = ((A ◁ U.coactionApp X) ≫ (α_ A A X).inv ≫ (U.hopfHaar.ev ▷ X) ≫ (λ_ X).hom) ≫ f := by
          rw [h4]; simp only [Category.assoc]

/-- Bundled natural transformation `▷ : A ⊗ - ⟶ 𝟭 C` of the convolution action. -/
def aetherConvAction : MonoidalCategory.tensorLeft U.hopfHaar.obj ⟶ 𝟭 U.C where
  app := U.convActionApp
  naturality _ _ f := U.convActionApp_naturality f

/-- Canonical unit coaction `δ⁰_X := λ_X⁻¹ ≫ (η_A ▷ X) : X ⟶ 𝟙_ C ⊗ X ⟶ A ⊗ X`. -/
def unitCoaction {C : Type u} [Category.{v} C] [MonoidalCategory C]
    (A : C) (η : (𝟙_ C) ⟶ A) : 𝟭 C ⟶ MonoidalCategory.tensorLeft A where
  app X := (λ_ X).inv ≫ (η ▷ X)
  naturality X Y f := by
    dsimp [MonoidalCategory.tensorLeft]
    calc f ≫ (λ_ Y).inv ≫ (η ▷ Y)
        = (f ≫ (λ_ Y).inv) ≫ (η ▷ Y) := (Category.assoc _ _ _).symm
      _ = ((λ_ X).inv ≫ ((𝟙_ C) ◁ f)) ≫ (η ▷ Y) := by
          rw [MonoidalCategory.leftUnitor_inv_naturality f]
      _ = (λ_ X).inv ≫ (((𝟙_ C) ◁ f) ≫ (η ▷ Y)) := Category.assoc _ _ _
      _ = (λ_ X).inv ≫ ((η ▷ X) ≫ (A ◁ f)) := by
          rw [(MonoidalCategory.whisker_exchange η f).symm]
      _ = ((λ_ X).inv ≫ (η ▷ X)) ≫ (A ◁ f) := (Category.assoc _ _ _).symm

end RingFreeQuantumUniverse

/-- On `ModuleCat R`, `(β_ (𝟙_ (ModuleCat R)) (𝟙_ (ModuleCat R))).hom = 𝟙 _`. -/
theorem moduleCat_braiding_tensorUnit_self_eq_id (R : Type w) [CommRing R] :
    (β_ (𝟙_ (ModuleCat.{w} R)) (𝟙_ (ModuleCat.{w} R))).hom =
      𝟙 (𝟙_ (ModuleCat.{w} R) ⊗ 𝟙_ (ModuleCat.{w} R)) := by
  ext1
  apply TensorProduct.ext
  apply LinearMap.ext_ring
  apply LinearMap.ext_ring
  rfl

/-- Non-toy inhabitant of `RingFreeQuantumUniverse` on `ModuleCat R` for any `[CommRing R]`. -/
noncomputable def moduleCatUnitRingFreeQU (R : Type w) [CommRing R] :
    RingFreeQuantumUniverse.{w + 1, w} :=
  letI : QOU.BraidKnot.Balanced.BalancedCategory (ModuleCat.{w} R) :=
    MathlibExt.BalancedCategory.ofSymmetric (ModuleCat.{w} R)
  { C := ModuleCat.{w} R
    hopfHaar := unitHopfHaarDataOfUnitBraidingId (ModuleCat.{w} R)
      (moduleCat_braiding_tensorUnit_self_eq_id R)
    aetherCoaction := RingFreeQuantumUniverse.unitCoaction (𝟙_ (ModuleCat.{w} R)) (𝟙 _)
    coaction_coassoc := fun X => by
      simp only [RingFreeQuantumUniverse.unitCoaction, unitHopfHaarDataOfUnitBraidingId,
        MonoidalCategory.id_whiskerRight, Category.comp_id]
      erw [← MonoidalCategory.leftUnitor_inv_naturality, MonoidalCategory.leftUnitor_tensor_inv]
    coaction_counit := fun X => by
      simp only [RingFreeQuantumUniverse.unitCoaction, unitHopfHaarDataOfUnitBraidingId,
        MonoidalCategory.id_whiskerRight, Category.comp_id]
      exact (λ_ X).inv_hom_id
    coaction_universal := fun B φ => by
      have hφ : ∀ (X : ModuleCat.{w} R) (x : X), (φ.app X).hom x =
          (φ.app (𝟙_ (ModuleCat.{w} R)) ≫ (ρ_ B).hom).hom (1 : R) ⊗ₜ[R] x := by
        intro X x
        let t : 𝟙_ (ModuleCat.{w} R) ⟶ X := ModuleCat.ofHom (LinearMap.toSpanSingleton R X x)
        have ht : t.hom (1 : R) = x := one_smul R x
        have hn : (φ.app X).hom (t.hom (1 : R)) =
            (B ◁ t).hom ((φ.app (𝟙_ (ModuleCat.{w} R))).hom (1 : R)) :=
          LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (φ.naturality t)) (1 : R)
        have hρ : ∀ s : (B ⊗ 𝟙_ (ModuleCat.{w} R) : ModuleCat.{w} R),
            (B ◁ t).hom s = (ρ_ B).hom.hom s ⊗ₜ[R] x := by
          intro s
          refine TensorProduct.induction_on s ?_ (fun b r => ?_) (fun a b ha hb => ?_)
          · rw [map_zero, map_zero, TensorProduct.zero_tmul]
          · change b ⊗ₜ[R] ((r : R) • x) = ((r : R) • b) ⊗ₜ[R] x
            rw [TensorProduct.smul_tmul]
          · rw [map_add, map_add, ha, hb, TensorProduct.add_tmul]
        rw [ht] at hn
        exact hn.trans (hρ _)
      refine ⟨φ.app (𝟙_ (ModuleCat.{w} R)) ≫ (ρ_ B).hom, fun X => ?_, fun f hf => ?_⟩
      · apply ModuleCat.hom_ext
        apply LinearMap.ext
        intro x
        exact hφ X x
      · apply ModuleCat.hom_ext
        apply LinearMap.ext_ring
        have h : (φ.app (𝟙_ (ModuleCat.{w} R))).hom (1 : R) = f.hom (1 : R) ⊗ₜ[R] (1 : R) :=
          LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (hf (𝟙_ (ModuleCat.{w} R)))) (1 : R)
        change f.hom (1 : R) = (ρ_ B).hom.hom ((φ.app (𝟙_ (ModuleCat.{w} R))).hom (1 : R))
        rw [h]
        exact (one_smul R (f.hom (1 : R))).symm }

/-! ## §2 Observable Quotient `C ↠ C_τ ↪ E`, Symmetric-Braided No-Go, & Clean `QUModel R` -/

section ObservableQuotientAndBraidedNoGo

/-- **Automatic Observable Quotient Category (`ObservableQuotient τ`):**
Given any transcription functor `τ : C ⥤ E` (not assumed faithful on raw `C`, e.g. with braid-group
kernels at `n ≥ 4`), `ObservableQuotient τ` has objects `Ob(C)` and morphisms equal to the image
subtype `{ g : τ.obj X ⟶ τ.obj Y // ∃ f : X ⟶ Y, τ.map f = g }` (`0` `Quot.out` choice!). -/
structure ObservableQuotient {C : Type u} [Category.{v} C]
    {E : Type u'} [Category.{v'} E] (_τ : C ⥤ E) where
  /-- Underlying object of `C`. -/
  of : C

namespace ObservableQuotient

variable {C : Type u} [Category.{v} C] {E : Type u'} [Category.{v'} E] (τ : C ⥤ E)

instance : Category.{v'} (ObservableQuotient τ) where
  Hom X Y := { g : τ.obj X.of ⟶ τ.obj Y.of // ∃ f : X.of ⟶ Y.of, τ.map f = g }
  id X := ⟨𝟙 (τ.obj X.of), ⟨𝟙 X.of, τ.map_id X.of⟩⟩
  comp {X Y Z} g₁ g₂ :=
    ⟨g₁.1 ≫ g₂.1, by
      rcases g₁.2 with ⟨f₁, hf₁⟩
      rcases g₂.2 with ⟨f₂, hf₂⟩
      exact ⟨f₁ ≫ f₂, by rw [τ.map_comp, hf₁, hf₂]⟩⟩
  id_comp g := Subtype.ext (Category.id_comp g.1)
  comp_id g := Subtype.ext (Category.comp_id g.1)
  assoc g₁ g₂ g₃ := Subtype.ext (Category.assoc g₁.1 g₂.1 g₃.1)

/-- Full projection functor `π_τ : C ⥤ ObservableQuotient τ`. -/
def observableProj : C ⥤ ObservableQuotient τ where
  obj X := ⟨X⟩
  map f := ⟨τ.map f, ⟨f, rfl⟩⟩
  map_id X := Subtype.ext (τ.map_id X)
  map_comp f g := Subtype.ext (τ.map_comp f g)

instance observableProj_full : (observableProj τ).Full where
  map_surjective g := by
    rcases g.2 with ⟨f, hf⟩
    exact ⟨f, Subtype.ext hf⟩

/-- Induced **faithful** quotient transcription functor `τ̄ : ObservableQuotient τ ⥤ E`. -/
def observableBarFibre : ObservableQuotient τ ⥤ E where
  obj X := τ.obj X.of
  map g := g.1
  map_id _ := rfl
  map_comp _ _ := rfl

instance observableBarFibre_faithful : (observableBarFibre τ).Faithful where
  map_injective h := Subtype.ext h

/-- Exact factorization `π_τ ⋙ τ̄ = τ`. -/
theorem observableQuotient_factorization :
    observableProj τ ⋙ observableBarFibre τ = τ :=
  rfl

end ObservableQuotient

/-- **Symmetric-Braided Fibre No-Go (`symmetric_braided_fibre_forces_involutive_braiding`):**
If `F : C ⥤ E` is a **faithful** functor from a braided monoidal category `C` into a **symmetric**
monoidal category `E` (such as `(ModuleCat R, flip)`) equipped with tensor coherence isomorphisms
`μ X Y : F.obj X ⊗ F.obj Y ≅ F.obj (X ⊗ Y)` intertwining the braidings, then the braiding of `C`
is forced to be involutive (`β_{X,Y} ≫ β_{Y,X} = 𝟙`). -/
theorem symmetric_braided_fibre_forces_involutive_braiding
    {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
    {E : Type u'} [Category.{v'} E] [MonoidalCategory E] [SymmetricCategory E]
    (F : C ⥤ E) [F.Faithful]
    (μ : ∀ X Y : C, F.obj X ⊗ F.obj Y ≅ F.obj (X ⊗ Y))
    (hbraid : ∀ X Y : C,
      (μ X Y).hom ≫ F.map (β_ X Y).hom = (β_ (F.obj X) (F.obj Y)).hom ≫ (μ Y X).hom)
    (X Y : C) :
    (β_ X Y).hom ≫ (β_ Y X).hom = 𝟙 (X ⊗ Y) := by
  apply F.map_injective
  rw [F.map_comp, F.map_id]
  apply (Iso.cancel_iso_hom_left (μ X Y) _ _).mp
  calc (μ X Y).hom ≫ F.map (β_ X Y).hom ≫ F.map (β_ Y X).hom
      = ((μ X Y).hom ≫ F.map (β_ X Y).hom) ≫ F.map (β_ Y X).hom :=
          (Category.assoc _ _ _).symm
    _ = ((β_ (F.obj X) (F.obj Y)).hom ≫ (μ Y X).hom) ≫ F.map (β_ Y X).hom := by
          rw [hbraid X Y]
    _ = (β_ (F.obj X) (F.obj Y)).hom ≫ ((μ Y X).hom ≫ F.map (β_ Y X).hom) :=
          Category.assoc _ _ _
    _ = (β_ (F.obj X) (F.obj Y)).hom ≫ (β_ (F.obj Y) (F.obj X)).hom ≫ (μ X Y).hom := by
          rw [hbraid Y X]
    _ = ((β_ (F.obj X) (F.obj Y)).hom ≫ (β_ (F.obj Y) (F.obj X)).hom) ≫ (μ X Y).hom :=
          (Category.assoc _ _ _).symm
    _ = 𝟙 (F.obj X ⊗ F.obj Y) ≫ (μ X Y).hom := by
          rw [SymmetricCategory.symmetry]
    _ = (μ X Y).hom ≫ 𝟙 (F.obj (X ⊗ Y)) := by
          rw [Category.id_comp, Category.comp_id]

/-- Contrapositive: whenever `(β_ V V).hom ≫ (β_ V V).hom ≠ 𝟙 (V ⊗ V)`, **no** faithful braided
functor into a symmetric monoidal category can exist. -/
theorem no_faithful_symmetric_braided_fibre_of_chiral
    {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
    {E : Type u'} [Category.{v'} E] [MonoidalCategory E] [SymmetricCategory E]
    (F : C ⥤ E) [F.Faithful]
    (μ : ∀ X Y : C, F.obj X ⊗ F.obj Y ≅ F.obj (X ⊗ Y))
    (hbraid : ∀ X Y : C,
      (μ X Y).hom ≫ F.map (β_ X Y).hom = (β_ (F.obj X) (F.obj Y)).hom ≫ (μ Y X).hom)
    {V : C} (hchiral : (β_ V V).hom ≫ (β_ V V).hom ≠ 𝟙 (V ⊗ V)) : False :=
  hchiral (symmetric_braided_fibre_forces_involutive_braiding F μ hbraid V V)

end ObservableQuotientAndBraidedNoGo

/-- **Clean, Light Model of a Quantum Universe (`QUModel R`):**
Equips a `RingFreeQuantumUniverse` `base = (C, A)` with a strong monoidal transcription functor
`transcribe : C ⥤ D` (global `[Faithful]` on raw `C` is **not** assumed; `ObservableQuotient`
supplies the faithful quotient automatically) into an `R`-linear balanced braided monoidal category
`D` carrying a faithful `R`-linear strong monoidal fibre functor `fibre : D ⥤ ModuleCat R`, unit
simplicity `R ≃+* End(𝟙_ D)`, and universal first-order differential forms `Ω¹(τ A) = ker τ(μ)`.
Contains **zero** Hilbert-space, dagger, or unitarity fields. -/
structure QUModel (R : Type w) [CommRing R] where
  /-- Underlying ring-free quantum universe `(C, A)`. -/
  base : RingFreeQuantumUniverse.{u, v}
  /-- Transcribed `R`-linear balanced braided monoidal category `D_R`. -/
  D : Type u'
  [dCatInst : Category.{v'} D]
  [dMonInst : MonoidalCategory D]
  [dPreInst : @Preadditive D dCatInst]
  [dLinInst : @CategoryTheory.Linear R _ D dCatInst dPreInst]
  [dBraidedInst : @BraidedCategory D dCatInst dMonInst]
  [dBalancedInst : @QOU.BraidKnot.Balanced.BalancedCategory D dCatInst dMonInst dBraidedInst]
  /-- Strong monoidal **transcription functor** `τ_D : C ⥤ D_R`. -/
  transcribe : @Functor base.C base.catInst D dCatInst
  [transcribeMonoidal : @Functor.Monoidal base.C base.catInst base.monInst D dCatInst dMonInst transcribe]
  /-- Faithful `R`-linear strong monoidal **module fibre functor** `F : D_R ⥤ ModuleCat R`. -/
  fibre : @Functor D dCatInst (ModuleCat.{w} R) inferInstance
  [fibreMonoidal : @Functor.Monoidal D dCatInst dMonInst (ModuleCat.{w} R) inferInstance inferInstance fibre]
  [fibreFaithful : @Functor.Faithful D dCatInst (ModuleCat.{w} R) inferInstance fibre]
  [fibreAdditive : @Functor.Additive D (ModuleCat.{w} R) dCatInst inferInstance dPreInst inferInstance fibre]
  [fibreLinear : @Functor.Linear R _ D (ModuleCat.{w} R) dCatInst inferInstance dPreInst inferInstance dLinInst inferInstance fibre]
  /-- Transcribed Hopf–Haar image `A_R` in `D_R`, identified with `transcribe.obj A`. -/
  transcribedHopfHaar : @HopfHaarData D dCatInst dMonInst dBraidedInst
  transcribedObjIso : transcribedHopfHaar.obj ≅ transcribe.obj base.hopfHaar.obj
  /-- Simplicity of the transcribed monoidal unit: `R ≃+* End_{D_R}(𝟙_ D)`. -/
  unitEndEquiv : R ≃+* End (𝟙_ D)
  /-- Universal first-order differential calculus `Ω¹(τ A) = ker τ(μ)` in `D_R`. -/
  differentialForms : Limits.KernelFork transcribedHopfHaar.mul
  differentialForms_isLimit : Limits.IsLimit differentialForms

namespace QUModel

attribute [instance] QUModel.dCatInst QUModel.dMonInst QUModel.dPreInst QUModel.dLinInst
  QUModel.dBraidedInst QUModel.dBalancedInst QUModel.transcribeMonoidal
  QUModel.fibreMonoidal QUModel.fibreFaithful QUModel.fibreAdditive QUModel.fibreLinear

variable {R : Type w} [CommRing R] (M : QUModel.{u, v, u', v', w} R)

/-- Composite strong monoidal transcription functor `τ := transcribe ⋙ fibre : C ⥤ ModuleCat R`. -/
def compositeFibre : M.base.C ⥤ ModuleCat.{w} R :=
  M.transcribe ⋙ M.fibre

instance compositeFibre_monoidal : (M.compositeFibre).Monoidal := by
  unfold compositeFibre
  infer_instance

/-- Canonical faithful observable quotient `C_τ` of `M.compositeFibre`. -/
abbrev observableCategory : Type u :=
  ObservableQuotient M.compositeFibre

/-- **Pre-Transcription Closed Diagram Readout (`closedEval`):**
Maps any closed process `e : 𝟙_ C ⟶ 𝟙_ C` in the ring-free quantum universe `C` to `R` via the
strong monoidal unit isomorphism `εIso M.transcribe : 𝟙_ D ≅ M.transcribe.obj (𝟙_ C)` and
`M.unitEndEquiv.symm : End(𝟙_ D) ≃+* R`. -/
def closedEval : End (𝟙_ M.base.C) →* R where
  toFun e :=
    M.unitEndEquiv.symm
      ((Functor.Monoidal.εIso M.transcribe).hom ≫
        M.transcribe.map e ≫
        (Functor.Monoidal.εIso M.transcribe).inv)
  map_one' := by
    change M.unitEndEquiv.symm (_ ≫ M.transcribe.map (𝟙 (𝟙_ M.base.C)) ≫ _) = 1
    rw [M.transcribe.map_id, Category.id_comp, Iso.hom_inv_id]
    exact M.unitEndEquiv.symm.map_one
  map_mul' e₁ e₂ := by
    -- In `CategoryTheory.End`, `e₁ * e₂` is `e₂ ≫ e₁`!
    change M.unitEndEquiv.symm (_ ≫ M.transcribe.map (e₂ ≫ e₁) ≫ _) =
      M.unitEndEquiv.symm _ * M.unitEndEquiv.symm _
    rw [← M.unitEndEquiv.symm.map_mul]
    congr 1
    change _ ≫ M.transcribe.map (e₂ ≫ e₁) ≫ _ =
      (_ ≫ M.transcribe.map e₂ ≫ _) ≫ (_ ≫ M.transcribe.map e₁ ≫ _)
    rw [M.transcribe.map_comp]
    simp only [Category.assoc, Iso.inv_hom_id_assoc]

/-- Transcribed `R`-module Haar flat map
`τ(ev_A)^♭ : F(A_R) →ₗ[R] (F(A_R) →ₗ[R] 𝟙_ (ModuleCat R))`. -/
noncomputable def haarPairingMap :
    M.fibre.obj M.transcribedHopfHaar.obj →ₗ[R]
      (M.fibre.obj M.transcribedHopfHaar.obj →ₗ[R] (𝟙_ (ModuleCat.{w} R))) :=
  let A_D := M.transcribedHopfHaar.obj
  let evMod : (M.fibre.obj A_D ⊗ M.fibre.obj A_D) ⟶ 𝟙_ (ModuleCat.{w} R) :=
    Functor.LaxMonoidal.μ M.fibre A_D A_D ≫
      M.fibre.map M.transcribedHopfHaar.ev ≫
      (Functor.Monoidal.εIso M.fibre).inv
  { toFun := fun a => evMod.hom.comp (TensorProduct.mk R _ _ a)
    map_add' := fun a₁ a₂ => by
      ext b
      change evMod.hom ((a₁ + a₂) ⊗ₜ[R] b) = evMod.hom (a₁ ⊗ₜ[R] b) + evMod.hom (a₂ ⊗ₜ[R] b)
      rw [TensorProduct.add_tmul, map_add]
    map_smul' := fun r a => by
      ext b
      change evMod.hom ((r • a) ⊗ₜ[R] b) = r • evMod.hom (a ⊗ₜ[R] b)
      rw [← TensorProduct.smul_tmul', map_smul] }

/-- **Zero-breakage adapter (`toQuantumUniverseOfTruncation`):** given a finite-rank Frobenius–Hopf
truncation `A_{≤ J}` in `M.D` with its differential kernel fork, produces a `QOU.QuantumUniverse R`
(`CategoricalFoundations.lean`). -/
def toQuantumUniverseOfTruncation
    (trunc : PeterWeylFrobeniusTruncation M.transcribedHopfHaar)
    (diffForms : Limits.KernelFork trunc.truncFrob.mul)
    (diffForms_isLimit : Limits.IsLimit diffForms) :
    QOU.QuantumUniverse.{u', v', w} R where
  C := M.D
  frobHopf := trunc.truncFrob
  fibreFunctor := M.fibre
  frobenius_symmetric := trunc.frobenius_symmetric
  unitEndEquiv := M.unitEndEquiv
  differentialForms := diffForms
  differentialForms_isLimit := diffForms_isLimit

/-- Converts `M.base` (`QOU.Core.FunctorialModels.RingFreeQuantumUniverse`) to the pure Stage `T0`
`QOU.PreTranscription.T0RingFree.RingFreeQuantumUniverse`. -/
abbrev toStageT0Base : QOU.PreTranscription.T0RingFree.RingFreeQuantumUniverse.{u, v} where
  C := M.base.C
  hopfHaar :=
    { obj := M.base.hopfHaar.obj
      mul := M.base.hopfHaar.mul
      unit := M.base.hopfHaar.unit
      comul := M.base.hopfHaar.comul
      counit := M.base.hopfHaar.counit
      antipode := M.base.hopfHaar.antipode
      haarIntegral := M.base.hopfHaar.haarIntegral
      one_mul := M.base.hopfHaar.one_mul
      mul_one := M.base.hopfHaar.mul_one
      mul_assoc := M.base.hopfHaar.mul_assoc
      counit_comul := M.base.hopfHaar.counit_comul
      comul_counit := M.base.hopfHaar.comul_counit
      comul_assoc := M.base.hopfHaar.comul_assoc
      antipode_anti_mul := M.base.hopfHaar.antipode_anti_mul
      antipode_anti_comul := M.base.hopfHaar.antipode_anti_comul
      antipode_unit := M.base.hopfHaar.antipode_unit
      antipode_counit := M.base.hopfHaar.antipode_counit
      antipode_haarIntegral := M.base.hopfHaar.antipode_haarIntegral
      haar_left_invariant := M.base.hopfHaar.haar_left_invariant
      haar_right_invariant := M.base.hopfHaar.haar_right_invariant
      haar_normalisable := M.base.hopfHaar.haar_normalisable }
  aetherCoaction := M.base.aetherCoaction
  coaction_coassoc := M.base.coaction_coassoc
  coaction_counit := M.base.coaction_counit
  coaction_universal := M.base.coaction_universal

/-- Extracts the Stage `T2` pre-fibre `R`-linear braided target category `D_R` of `M : QUModel R`. -/
abbrev toBraidedPreFibreCategory :
    QOU.PreTranscription.T2BraidedPreFibre.BraidedPreFibreCategory.{u', v', w} R where
  D := M.D
  hopfHaar :=
    { obj := M.transcribedHopfHaar.obj
      mul := M.transcribedHopfHaar.mul
      unit := M.transcribedHopfHaar.unit
      comul := M.transcribedHopfHaar.comul
      counit := M.transcribedHopfHaar.counit
      antipode := M.transcribedHopfHaar.antipode
      haarIntegral := M.transcribedHopfHaar.haarIntegral
      one_mul := M.transcribedHopfHaar.one_mul
      mul_one := M.transcribedHopfHaar.mul_one
      mul_assoc := M.transcribedHopfHaar.mul_assoc
      counit_comul := M.transcribedHopfHaar.counit_comul
      comul_counit := M.transcribedHopfHaar.comul_counit
      comul_assoc := M.transcribedHopfHaar.comul_assoc
      antipode_anti_mul := M.transcribedHopfHaar.antipode_anti_mul
      antipode_anti_comul := M.transcribedHopfHaar.antipode_anti_comul
      antipode_unit := M.transcribedHopfHaar.antipode_unit
      antipode_counit := M.transcribedHopfHaar.antipode_counit
      antipode_haarIntegral := M.transcribedHopfHaar.antipode_haarIntegral
      haar_left_invariant := M.transcribedHopfHaar.haar_left_invariant
      haar_right_invariant := M.transcribedHopfHaar.haar_right_invariant
      haar_normalisable := M.transcribedHopfHaar.haar_normalisable }
  unitEndEquiv := M.unitEndEquiv
  differentialForms := M.differentialForms
  differentialForms_isLimit := M.differentialForms_isLimit

/-- Canonical `T0 → T1 → T2 → T3` factorized transcription spine `C ↠ C_τ → D_R → ModuleCat R`
induced by `M : QUModel R`. -/
noncomputable def toFactorizedTranscription :
    QOU.PreTranscription.T2BraidedPreFibre.FactorizedTargetTranscription.{u, v, u', v', w + 1, w, w}
      R (ModuleCat.{w} R) where
  base := M.toStageT0Base
  target := M.toBraidedPreFibreCategory
  transcribe := M.transcribe
  transcribedObjIso := M.transcribedObjIso
  fibre := M.fibre

end QUModel

/-- Stage `T3` `ModuleCat R` specialization of `FactorizedTargetTranscription`:
`C ↠ C_τ → D_R → ModuleCat R`. -/
abbrev FactorizedTranscription (R : Type w) [CommRing R] :=
  QOU.PreTranscription.T2BraidedPreFibre.FactorizedTargetTranscription.{u, v, u', v', w + 1, w, w}
    R (ModuleCat.{w} R)

/-- **Specialization Morphism of Quantum Universe Models (`QUModelSpecialization`):**
Along a ring homomorphism `φ : R →+* S` between commutative counting rings and a base functor
`F_base : M.base.C ⥤ N.base.C`, intertwines `M : QUModel R` and `N : QUModel S` via `φ`-semilinear
maps `M.compositeFibre.obj X →ₛₗ[φ] N.compositeFibre.obj (F_base.obj X)` natural in `X`. -/
structure QUModelSpecialization {R : Type w} {S : Type w'} [CommRing R] [CommRing S]
    (M : QUModel.{u, v, u', v', w} R) (N : QUModel.{u, v, u', v', w'} S)
    (F_base : M.base.C ⥤ N.base.C) (φ : R →+* S) where
  /-- Component `φ`-semilinear intertwining map on each object `X ∈ Ob(M.base.C)`. -/
  app : ∀ X : M.base.C,
    (M.compositeFibre.obj X) →ₛₗ[φ] (N.compositeFibre.obj (F_base.obj X))
  /-- Naturality with respect to morphisms `f : X ⟶ Y` in `M.base.C`. -/
  naturality : ∀ {X Y : M.base.C} (f : X ⟶ Y),
    (N.compositeFibre.map (F_base.map f)).hom.comp (app X) =
      (app Y).comp (M.compositeFibre.map f).hom

namespace QUModelSpecialization

/-- Identity specialization on `M : QUModel R` along `RingHom.id R`. -/
def id {R : Type w} [CommRing R] (M : QUModel.{u, v, u', v', w} R) :
    QUModelSpecialization M M (𝟭 M.base.C) (RingHom.id R) where
  app _ := LinearMap.id
  naturality _ := rfl

end QUModelSpecialization

/-- **Reverse adapter (`toQUModelFromLegacy`):** any legacy `QU : QOU.QuantumUniverse R` equipped
with left and right Haar invariance on `QU.frobHopf` and a universal frame coaction `coact` lifts directly to
`QUModel R` (`D := QU.C`, `transcribe := 𝟭 QU.C`). -/
def toQUModelFromLegacy {R : Type w} [CommRing R]
    (QU : QOU.QuantumUniverse.{u, v, w} R)
    (hHaarLeft :
      letI := QU.catInst; letI := QU.monInst; letI := QU.braidedInst
      QU.frobHopf.comul ≫ (QU.frobHopf.obj ◁ QU.frobHopf.frobeniusForm) ≫ (ρ_ QU.frobHopf.obj).hom =
        QU.frobHopf.frobeniusForm ≫ QU.frobHopf.unit)
    (hHaarRight :
      letI := QU.catInst; letI := QU.monInst; letI := QU.braidedInst
      QU.frobHopf.comul ≫ (QU.frobHopf.frobeniusForm ▷ QU.frobHopf.obj) ≫ (λ_ QU.frobHopf.obj).hom =
        QU.frobHopf.frobeniusForm ≫ QU.frobHopf.unit)
    (hHaarNorm :
      letI := QU.catInst; letI := QU.monInst; letI := QU.braidedInst
      IsIso (QU.frobHopf.unit ≫ QU.frobHopf.frobeniusForm))
    (coact :
      letI := QU.catInst; letI := QU.monInst; letI := QU.braidedInst
      (𝟭 QU.C) ⟶ MonoidalCategory.tensorLeft QU.frobHopf.obj)
    (hCoassoc :
      letI := QU.catInst; letI := QU.monInst; letI := QU.braidedInst
      ∀ X : QU.C, coact.app X ≫ (QU.frobHopf.obj ◁ coact.app X) =
        coact.app X ≫ (QU.frobHopf.comul ▷ X) ≫ (α_ QU.frobHopf.obj QU.frobHopf.obj X).hom)
    (hCounit :
      letI := QU.catInst; letI := QU.monInst; letI := QU.braidedInst
      ∀ X : QU.C, coact.app X ≫ (QU.frobHopf.counit ▷ X) ≫ (λ_ X).hom = 𝟙 X)
    (hUniversal :
      letI := QU.catInst; letI := QU.monInst; letI := QU.braidedInst
      ∀ (B : QU.C) (φ : (𝟭 QU.C) ⟶ MonoidalCategory.tensorLeft B),
        ∃! f : QU.frobHopf.obj ⟶ B, ∀ X : QU.C, φ.app X = coact.app X ≫ (f ▷ X)) :
    QUModel.{u, v, u, v, w} R :=
  letI := QU.catInst
  letI := QU.monInst
  letI := QU.preInst
  letI := QU.linInst
  letI := QU.braidedInst
  letI := QU.balancedInst
  letI := QU.fibreMonoidal
  letI := QU.fibreFaithful
  letI := QU.fibreAdditive
  letI := QU.fibreLinear
  let hh : HopfHaarData QU.C :=
    { obj := QU.frobHopf.obj
      mul := QU.frobHopf.mul
      unit := QU.frobHopf.unit
      comul := QU.frobHopf.comul
      counit := QU.frobHopf.counit
      antipode := QU.frobHopf.antipode
      haarIntegral := QU.frobHopf.frobeniusForm
      one_mul := QU.frobHopf.one_mul
      mul_one := QU.frobHopf.mul_one
      mul_assoc := QU.frobHopf.mul_assoc
      counit_comul := QU.frobHopf.counit_comul
      comul_counit := QU.frobHopf.comul_counit
      comul_assoc := QU.frobHopf.comul_assoc
      antipode_anti_mul := QU.frobHopf.antipode_anti_mul
      antipode_anti_comul := QU.frobHopf.antipode_anti_comul
      antipode_unit := QU.frobHopf.antipode_unit
      antipode_counit := QU.frobHopf.antipode_counit
      antipode_haarIntegral := QU.frobHopf.antipode_frobeniusForm
      haar_left_invariant := hHaarLeft
      haar_right_invariant := hHaarRight
      haar_normalisable := hHaarNorm }
  { base :=
      { C := QU.C
        hopfHaar := hh
        aetherCoaction := coact
        coaction_coassoc := hCoassoc
        coaction_counit := hCounit
        coaction_universal := hUniversal }
    D := QU.C
    transcribe := 𝟭 QU.C
    fibre := QU.fibreFunctor
    transcribedHopfHaar := hh
    transcribedObjIso := Iso.refl QU.frobHopf.obj
    unitEndEquiv := QU.unitEndEquiv
    differentialForms := QU.differentialForms
    differentialForms_isLimit := QU.differentialForms_isLimit }

/-! ## §3 Clean, Light `QOUModel R` & Canonical Two-Layer Readout (`closedEval` + `fibreTrace`) -/

/-- **Clean, Light Model of a Quantum Observable Universe (`QOUModel R`):**
Extends `QUModel R` with rigidity on `D_R`, non-degenerate Haar pairing `ker τ(ev_A)^♭ = 0`,
reduced-adjoint observability, a Noetherian vacuum algebra, antisymmetric rank-2 exterior volume
`Λ²_R τ(V₀) ≅ 𝟙_ D`, and local 2-strand chirality `τ(β_{V₀,V₀}) ≠ τ(β_{V₀,V₀}⁻¹)`. Contains **zero**
Hilbert-space, dagger, or unitarity assumptions!

Rigidity is asked of the objects whose fibre is finitely generated and projective. No other object can
have a dual (`MathlibExt.DualizableFibre.finite_of_exactPairing`, `projective_of_exactPairing`), so the
Hopf–Haar object may have infinite rank. -/
structure QOUModel (R : Type w) [CommRing R]
    extends QUModel.{u, v, u', v', w} R where
  /-- **Rigidity:** every object of `D_R` with finitely generated projective fibre has left and right
  duals. -/
  rigid : ∀ W : D, Module.Finite R (fibre.obj W) → Module.Projective R (fibre.obj W) →
    Nonempty (HasLeftDual W) ∧ Nonempty (HasRightDual W)
  /-- Non-degeneracy of the transcribed Haar pairing (`ker τ(ev_A)^♭ = 0`). -/
  haarPairing_nondeg : Function.Injective toQUModel.haarPairingMap
  /-- Reduced adjoint object `Ad(τ A)` in `D_R`. -/
  adjointObj : D
  adjointIncl : adjointObj ⟶ transcribedHopfHaar.obj
  adjoint_mono : Mono adjointIncl
  adjoint_augmented : adjointIncl ≫ transcribedHopfHaar.counit = 0
  adjoint_nontrivial : adjointIncl ≠ 0
  adjoint_vanishing : Subsingleton ((𝟙_ D) ⟶ adjointObj)
  /-- Fundamental source object `V₀ ∈ Ob(C)` in the ring-free quantum universe. -/
  fundamentalSource : base.C
  exteriorSquare : D
  exteriorSquareProj :
    (transcribe.obj fundamentalSource ⊗ transcribe.obj fundamentalSource) ⟶ exteriorSquare
  exteriorSquare_epi : Epi exteriorSquareProj
  volumeIso : exteriorSquare ≅ (𝟙_ D)
  twistScalar : R
  twistScalarInv : R
  twistScalar_mul_inv : twistScalar * twistScalarInv = 1
  twist_fundamental :
    _root_.MathlibExt.BalancedCategory.twist (transcribe.obj fundamentalSource) =
      twistScalar • 𝟙 (transcribe.obj fundamentalSource)
  exteriorSquare_antisym :
    (β_ (transcribe.obj fundamentalSource) (transcribe.obj fundamentalSource)).hom ≫
        exteriorSquareProj =
      (-twistScalarInv) • exteriorSquareProj
  /-- The transcribed coform `η : 𝟙 ⟶ V ⊗ V`, adjoint to the volume form. -/
  coform : 𝟙_ D ⟶ transcribe.obj fundamentalSource ⊗ transcribe.obj fundamentalSource
  coform_snake_left :
    (λ_ (transcribe.obj fundamentalSource)).inv ≫ coform ▷ transcribe.obj fundamentalSource ≫
      (α_ _ _ _).hom ≫ transcribe.obj fundamentalSource ◁ (exteriorSquareProj ≫ volumeIso.hom) ≫
      (ρ_ (transcribe.obj fundamentalSource)).hom = 𝟙 (transcribe.obj fundamentalSource)
  coform_snake_right :
    (ρ_ (transcribe.obj fundamentalSource)).inv ≫ transcribe.obj fundamentalSource ◁ coform ≫
      (α_ _ _ _).inv ≫ (exteriorSquareProj ≫ volumeIso.hom) ▷ transcribe.obj fundamentalSource ≫
      (λ_ (transcribe.obj fundamentalSource)).hom = 𝟙 (transcribe.obj fundamentalSource)
  /-- **Observability (b):** the transcribed vacuum algebra `R⟨τ(V)⟩/(τ(η))` is Noetherian. -/
  vacuumNoetherian :
    MathlibExt.VacuumAlgebra.IsNoetherianAlg
      (MathlibExt.VacuumAlgebra.Vac R (MathlibExt.VacuumAlgebra.transcribedCoform fibre coform))
  /-- **Local 2-strand chirality:** the transcribed braiding on `V₀ ⊗ V₀` differs from its inverse. -/
  two_strand_chirality :
    toQUModel.compositeFibre.map (β_ fundamentalSource fundamentalSource).hom ≠
      toQUModel.compositeFibre.map (β_ fundamentalSource fundamentalSource).inv

namespace QOUModel

variable {R : Type w} [CommRing R] (M : QOUModel.{u, v, u', v', w} R)

/-- From `volumeIso : exteriorSquare ≅ 𝟙_ D` and strong monoidality of `fibre : D ⥤ ModuleCat R`,
the transcribed exterior square `F(Λ² V) ` is canonically isomorphic to `𝟙_ (ModuleCat R)` (`≅ R`). -/
noncomputable def transcribed_exteriorSquare_iso_unit :
    M.fibre.obj M.exteriorSquare ≅ 𝟙_ (ModuleCat.{w} R) :=
  M.fibre.mapIso M.volumeIso ≪≫ (Functor.Monoidal.εIso M.fibre).symm

/-- Local 2-strand chirality `τ(β_{V₀,V₀}) ≠ τ(β_{V₀,V₀}⁻¹)` implies `τ(β_{V₀,V₀})² ≠ 𝟙`. -/
theorem two_strand_braiding_sq_ne_id :
    let b := M.toQUModel.compositeFibre.map (β_ M.fundamentalSource M.fundamentalSource).hom
    b ≫ b ≠ 𝟙 _ := by
  intro b hsq
  apply M.two_strand_chirality
  let binv := M.toQUModel.compositeFibre.map (β_ M.fundamentalSource M.fundamentalSource).inv
  have h_inv : b ≫ binv = 𝟙 _ := by
    rw [← M.toQUModel.compositeFibre.map_comp, Iso.hom_inv_id,
      M.toQUModel.compositeFibre.map_id]
  calc b = b ≫ 𝟙 _ := (Category.comp_id b).symm
    _ = b ≫ (b ≫ binv) := by rw [h_inv]
    _ = (b ≫ b) ≫ binv := (Category.assoc b b binv).symm
    _ = 𝟙 _ ≫ binv := by rw [hsq]
    _ = binv := Category.id_comp binv

end QOUModel

/-- **Post-Transcription Fibre Module Trace (`fibreTrace`):**
On finite-rank free transcribed modules `R^n`, the post-`τ` scalar readout of an operator
`T ∈ End_R(R^n) ≅ Matrix (Fin n) (Fin n) R` is the standard `R`-linear matrix trace `tr_R`. -/
def fibreTrace {R : Type*} [CommRing R] (n : ℕ) :
    Matrix (Fin n) (Fin n) R →ₗ[R] R :=
  Matrix.traceLinearMap (Fin n) R R

/-- **Uniqueness of the Post-Transcription Fibre Trace (`matrix_tracial_eq_smul_trace`):**
Over **every** commutative ring `[CommRing R]`, every tracial `R`-linear functional
`φ : Matrix (Fin (n + 1)) (Fin (n + 1)) R →ₗ[R] R` (`∀ X Y, φ (X * Y) = φ (Y * X)`) is uniquely
determined up to overall normalization by `fibreTrace`:
`∀ A, φ A = φ (Matrix.single 0 0 1) * A.trace`. -/
theorem matrix_tracial_eq_smul_trace {R : Type*} [CommRing R] {n : ℕ}
    (φ : Matrix (Fin (n + 1)) (Fin (n + 1)) R →ₗ[R] R)
    (htrac : ∀ X Y : Matrix (Fin (n + 1)) (Fin (n + 1)) R, φ (X * Y) = φ (Y * X))
    (A : Matrix (Fin (n + 1)) (Fin (n + 1)) R) :
    φ A = φ (Matrix.single 0 0 1) * A.trace := by
  have hoff : ∀ i j : Fin (n + 1), i ≠ j → φ (Matrix.single i j (1 : R)) = 0 := by
    intro i j hij
    have h1 : Matrix.single i i (1 : R) * Matrix.single i j (1 : R) = Matrix.single i j (1 : R) := by
      rw [Matrix.single_mul_single_same, one_mul]
    have h2 : Matrix.single i j (1 : R) * Matrix.single i i (1 : R) = 0 := by
      ext p q
      simp only [Matrix.mul_apply, Matrix.zero_apply, Matrix.single]
      refine Finset.sum_eq_zero fun k _ => ?_
      by_cases hjk : j = k
      · subst hjk
        simp [hij]
      · simp [hjk]
    calc φ (Matrix.single i j (1 : R))
        = φ (Matrix.single i i (1 : R) * Matrix.single i j (1 : R)) := by rw [h1]
      _ = φ (Matrix.single i j (1 : R) * Matrix.single i i (1 : R)) := htrac _ _
      _ = φ 0 := by rw [h2]
      _ = 0 := map_zero φ
  let z0 : Fin (n + 1) := 0
  have hdiag : ∀ i : Fin (n + 1), φ (Matrix.single i i (1 : R)) = φ (Matrix.single z0 z0 (1 : R)) := by
    intro i
    have h1 : Matrix.single i z0 (1 : R) * Matrix.single z0 i (1 : R) = Matrix.single i i (1 : R) := by
      rw [Matrix.single_mul_single_same, one_mul]
    have h2 : Matrix.single z0 i (1 : R) * Matrix.single i z0 (1 : R) = Matrix.single z0 z0 (1 : R) := by
      rw [Matrix.single_mul_single_same, one_mul]
    calc φ (Matrix.single i i (1 : R))
        = φ (Matrix.single i z0 (1 : R) * Matrix.single z0 i (1 : R)) := by rw [h1]
      _ = φ (Matrix.single z0 i (1 : R) * Matrix.single i z0 (1 : R)) := htrac _ _
      _ = φ (Matrix.single z0 z0 (1 : R)) := by rw [h2]
  have hexp : A = ∑ i : Fin (n + 1), ∑ j : Fin (n + 1), A i j • Matrix.single i j (1 : R) := by
    ext p q
    simp only [Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul]
    rw [Finset.sum_eq_single p]
    · rw [Finset.sum_eq_single q]
      · rw [Matrix.single_apply_same, mul_one]
      · intro b _ hb
        have h0 : Matrix.single p b (1 : R) p q = 0 := by
          simp only [Matrix.single, Matrix.of_apply, ite_eq_right_iff]
          rintro ⟨_, hbq⟩
          exact False.elim (hb hbq)
        rw [h0, mul_zero]
      · intro hq; exact False.elim (hq (Finset.mem_univ q))
    · intro b _ hb
      refine Finset.sum_eq_zero fun c _ => ?_
      have h0 : Matrix.single b c (1 : R) p q = 0 := by
        simp only [Matrix.single, Matrix.of_apply, ite_eq_right_iff]
        rintro ⟨hbp, _⟩
        exact False.elim (hb hbp)
      rw [h0, mul_zero]
    · intro hp; exact False.elim (hp (Finset.mem_univ p))
  conv_lhs => rw [hexp]
  simp only [map_sum, map_smul, smul_eq_mul]
  have hrow : ∀ i : Fin (n + 1),
      (∑ j : Fin (n + 1), A i j * φ (Matrix.single i j (1 : R))) =
        A i i * φ (Matrix.single z0 z0 (1 : R)) := by
    intro i
    rw [Finset.sum_eq_single i]
    · rw [hdiag i]
    · intro j _ hji
      rw [hoff i j hji.symm, mul_zero]
    · intro hi; exact False.elim (hi (Finset.mem_univ i))
  simp_rw [hrow]
  rw [← Finset.sum_mul, mul_comm]
  rfl

/-! ## §4 Three `[CommRing R]` Naturality Theorems (Tannakian, Gauge + `SL₂(R)`, & Base Change) -/

section TannakianEndAndMatrixCoefficients

/-- **Tannakian `R`-Algebra of Natural Endomorphisms (`UniversalEnd R H`):**
For any functor `H : C ⥤ ModuleCat R` over `[CommRing R]`, `UniversalEnd R H` is the `R`-algebra
of natural endomorphism families `η_X : H.obj X →ₗ[R] H.obj X`. -/
structure UniversalEnd (R : Type w) [CommRing R]
    {C : Type u} [Category.{v} C] (H : C ⥤ ModuleCat.{w} R) where
  /-- Component `R`-linear endomorphism at `X : C`. -/
  app : ∀ X : C, H.obj X →ₗ[R] H.obj X
  /-- Naturality square: `(H.map f) ∘ η_X = η_Y ∘ (H.map f)`. -/
  naturality : ∀ {X Y : C} (f : X ⟶ Y),
    (H.map f).hom.comp (app X) = (app Y).comp (H.map f).hom

namespace UniversalEnd

variable {R : Type w} [CommRing R] {C : Type u} [Category.{v} C] {H : C ⥤ ModuleCat.{w} R}

@[ext]
theorem ext {η₁ η₂ : UniversalEnd R H} (h : ∀ X : C, η₁.app X = η₂.app X) : η₁ = η₂ := by
  cases η₁; cases η₂; congr; funext X; exact h X

instance : Zero (UniversalEnd R H) where
  zero := ⟨fun _ => 0, fun _ => by ext; simp⟩

instance : One (UniversalEnd R H) where
  one := ⟨fun _ => LinearMap.id, fun _ => by ext; simp⟩

instance : Add (UniversalEnd R H) where
  add η₁ η₂ := ⟨fun X => η₁.app X + η₂.app X, fun f => by
    ext x
    have h1 := LinearMap.congr_fun (η₁.naturality f) x
    have h2 := LinearMap.congr_fun (η₂.naturality f) x
    simp only [LinearMap.comp_apply, LinearMap.add_apply, map_add] at h1 h2 ⊢
    rw [h1, h2]⟩

instance : Neg (UniversalEnd R H) where
  neg η := ⟨fun X => -η.app X, fun f => by
    ext x
    have h1 := LinearMap.congr_fun (η.naturality f) x
    simp only [LinearMap.comp_apply, LinearMap.neg_apply, map_neg] at h1 ⊢
    rw [h1]⟩

instance : Sub (UniversalEnd R H) where
  sub η₁ η₂ := η₁ + -η₂

instance : Mul (UniversalEnd R H) where
  mul η₁ η₂ := ⟨fun X => (η₁.app X).comp (η₂.app X), fun f => by
    rw [← LinearMap.comp_assoc, η₁.naturality f, LinearMap.comp_assoc, η₂.naturality f,
      ← LinearMap.comp_assoc]⟩

instance : SMul R (UniversalEnd R H) where
  smul r η := ⟨fun X => r • η.app X, fun f => by
    ext x
    have h1 := LinearMap.congr_fun (η.naturality f) x
    simp only [LinearMap.comp_apply, LinearMap.smul_apply, map_smul] at h1 ⊢
    rw [h1]⟩

instance : AddCommGroup (UniversalEnd R H) where
  add_assoc a b c := by ext X x; exact add_assoc _ _ _
  zero_add a := by ext X x; exact zero_add _
  add_zero a := by ext X x; exact add_zero _
  nsmul := nsmulRec
  zsmul := zsmulRec
  neg_add_cancel a := by ext X x; exact neg_add_cancel _
  sub_eq_add_neg _ _ := rfl
  add_comm a b := by ext X x; exact add_comm _ _

instance : Ring (UniversalEnd R H) where
  left_distrib a b c := by
    ext X x
    exact map_add (a.app X) (b.app X x) (c.app X x)
  right_distrib _ _ _ := by
    ext X x
    rfl
  zero_mul _ := by
    ext X x
    rfl
  mul_zero a := by
    ext X x
    exact map_zero (a.app X)
  mul_assoc _ _ _ := by ext X x; rfl
  one_mul _ := by ext X x; rfl
  mul_one _ := by ext X x; rfl

instance : Module R (UniversalEnd R H) where
  one_smul a := by ext X x; exact one_smul R _
  mul_smul r s a := by ext X x; exact mul_smul r s _
  smul_zero r := by ext X x; exact smul_zero r
  smul_add r a b := by ext X x; exact smul_add r _ _
  add_smul r s a := by ext X x; exact add_smul r s _
  zero_smul a := by ext X x; exact zero_smul R _

end UniversalEnd

/-- **Tannakian End Comparison Theorem (`tannakianEndComparison`):**
For any `QUModel R` `M` with composite transcription functor `H := M.compositeFibre : C ⥤ ModuleCat R`,
the Haar-dual convolution action `▷_X : A ⊗ X ⟶ X` (`M.base.convActionApp X`) together with
`LaxMonoidal.μ H A X` induces a canonical `R`-linear comparison map
`tannakianEndComparison M : H(A) →ₗ[R] UniversalEnd R H`. -/
noncomputable def tannakianEndComparison {R : Type w} [CommRing R]
    (M : QUModel.{u, v, u', v', w} R) :
    (M.compositeFibre.obj M.base.hopfHaar.obj) →ₗ[R] UniversalEnd R M.compositeFibre :=
  let H := M.compositeFibre
  let A := M.base.hopfHaar.obj
  let actAt (X : M.base.C) (a : H.obj A) : H.obj X →ₗ[R] H.obj X :=
    ((Functor.LaxMonoidal.μ H A X ≫ H.map (M.base.convActionApp X)).hom).comp
      (TensorProduct.mk R (H.obj A) (H.obj X) a)
  have hnat : ∀ (a : H.obj A) {X Y : M.base.C} (f : X ⟶ Y),
      (H.map f).hom.comp (actAt X a) = (actAt Y a).comp (H.map f).hom := by
    intro a X Y f
    ext x
    have hmor : (Functor.LaxMonoidal.μ H A X ≫ H.map (M.base.convActionApp X)) ≫ H.map f =
        (H.obj A ◁ H.map f) ≫
          (Functor.LaxMonoidal.μ H A Y ≫ H.map (M.base.convActionApp Y)) := by
      rw [Category.assoc, ← H.map_comp, ← M.base.convActionApp_naturality f, H.map_comp,
        ← Category.assoc, ← Functor.LaxMonoidal.μ_natural_right H A f, Category.assoc]
    have heval := congr_arg (fun k => k.hom (a ⊗ₜ[R] x)) hmor
    have hlhs : ((Functor.LaxMonoidal.μ H A X ≫ H.map (M.base.convActionApp X)) ≫ H.map f).hom
        (a ⊗ₜ[R] x) = ((H.map f).hom.comp (actAt X a)) x := rfl
    have hrhs : ((H.obj A ◁ H.map f) ≫
          (Functor.LaxMonoidal.μ H A Y ≫ H.map (M.base.convActionApp Y))).hom (a ⊗ₜ[R] x) =
        ((actAt Y a).comp (H.map f).hom) x := by
      change (Functor.LaxMonoidal.μ H A Y ≫ H.map (M.base.convActionApp Y)).hom
        (((H.map f).hom).lTensor (H.obj A) (a ⊗ₜ[R] x)) = _
      rw [LinearMap.lTensor_tmul]
      rfl
    rw [← hlhs, ← hrhs]
    exact heval
  { toFun := fun a =>
      { app := fun X => actAt X a
        naturality := fun f => hnat a f }
    map_add' := fun a₁ a₂ => by
      ext X x
      change (Functor.LaxMonoidal.μ H A X ≫ H.map (M.base.convActionApp X)).hom ((a₁ + a₂) ⊗ₜ[R] x) =
        (Functor.LaxMonoidal.μ H A X ≫ H.map (M.base.convActionApp X)).hom (a₁ ⊗ₜ[R] x) +
          (Functor.LaxMonoidal.μ H A X ≫ H.map (M.base.convActionApp X)).hom (a₂ ⊗ₜ[R] x)
      rw [TensorProduct.add_tmul, map_add]
    map_smul' := fun r a => by
      ext X x
      change (Functor.LaxMonoidal.μ H A X ≫ H.map (M.base.convActionApp X)).hom ((r • a) ⊗ₜ[R] x) =
        r • (Functor.LaxMonoidal.μ H A X ≫ H.map (M.base.convActionApp X)).hom (a ⊗ₜ[R] x)
      rw [← TensorProduct.smul_tmul', map_smul] }

/-- **Dual Tannakian Matrix-Coefficient Map (`matrixCoeffMap`):**
Contracts `φ ∈ Dual R M_X` against `δ_X : M_X →ₗ[R] A_mod ⊗[R] M_X` via `(id_A ⊗ φ) ∘ δ_X`
(`[ulbrich1990]`). -/
noncomputable def matrixCoeffMap {R : Type*} [CommRing R]
    {A_mod M_X : Type*} [AddCommGroup A_mod] [Module R A_mod]
    [AddCommGroup M_X] [Module R M_X]
    (δ_X : M_X →ₗ[R] A_mod ⊗[R] M_X) :
    Module.Dual R M_X →ₗ[R] (M_X →ₗ[R] A_mod) where
  toFun φ := (TensorProduct.rid R A_mod).toLinearMap.comp
    ((LinearMap.lTensor A_mod φ).comp δ_X)
  map_add' φ₁ φ₂ := by
    ext x
    simp only [LinearMap.comp_apply, LinearMap.add_apply]
    rw [LinearMap.lTensor_add, LinearMap.add_apply, map_add]
  map_smul' r φ := by
    ext x
    simp only [LinearMap.comp_apply, RingHom.id_apply, LinearMap.smul_apply]
    rw [LinearMap.lTensor_smul, LinearMap.smul_apply, map_smul]

/-- Explicit action of `matrixCoeffMap` on a pure coaction term `δ_X x = a ⊗ₜ y`. -/
theorem matrixCoeffMap_eq_of_tmul {R : Type*} [CommRing R]
    {A_mod M_X : Type*} [AddCommGroup A_mod] [Module R A_mod]
    [AddCommGroup M_X] [Module R M_X]
    (δ_X : M_X →ₗ[R] A_mod ⊗[R] M_X) (φ : Module.Dual R M_X)
    {x y : M_X} {a : A_mod} (hx : δ_X x = a ⊗ₜ[R] y) :
    matrixCoeffMap δ_X φ x = φ y • a := by
  simp only [matrixCoeffMap, LinearMap.coe_mk, AddHom.coe_mk, LinearMap.comp_apply, hx,
    LinearMap.lTensor_tmul]
  exact TensorProduct.rid_tmul a (φ y)

/-- **Tannakian Coend Wedge / Dinaturality Identity (`matrixCoeffMap_dinatural`):**
Whenever `T : M_X →ₗ[R] M_Y` intertwines `δ_X` and `δ_Y`,
`matrixCoeffMap δ_Y ψ (T x) = matrixCoeffMap δ_X (ψ.comp T) x`. -/
theorem matrixCoeffMap_dinatural {R : Type*} [CommRing R]
    {A_mod M_X M_Y : Type*} [AddCommGroup A_mod] [Module R A_mod]
    [AddCommGroup M_X] [Module R M_X] [AddCommGroup M_Y] [Module R M_Y]
    (δ_X : M_X →ₗ[R] A_mod ⊗[R] M_X) (δ_Y : M_Y →ₗ[R] A_mod ⊗[R] M_Y)
    (T : M_X →ₗ[R] M_Y)
    (hcoact : (LinearMap.lTensor A_mod T).comp δ_X = δ_Y.comp T)
    (ψ : Module.Dual R M_Y) (x : M_X) :
    matrixCoeffMap δ_Y ψ (T x) = matrixCoeffMap δ_X (ψ.comp T) x := by
  simp only [matrixCoeffMap, LinearMap.coe_mk, AddHom.coe_mk, LinearMap.comp_apply]
  have hx := LinearMap.congr_fun hcoact x
  simp only [LinearMap.comp_apply] at hx
  rw [← hx, ← LinearMap.comp_apply (LinearMap.lTensor A_mod ψ) (LinearMap.lTensor A_mod T),
    ← LinearMap.lTensor_comp]

end TannakianEndAndMatrixCoefficients

section GaugeVolumeAndBaseChange

/-- Every monoidal natural endomorphism `η : G ⟶ G` of a strong monoidal functor `G` acts as the
identity on `G.obj (𝟙_ C)`. -/
theorem monoidalNatEnd_app_unit_eq_id {C : Type u} [Category.{v} C] [MonoidalCategory C]
    {D : Type u'} [Category.{v'} D] [MonoidalCategory D]
    (G : C ⥤ D) [G.Monoidal] (η : G ⟶ G) [NatTrans.IsMonoidal η] :
    η.app (𝟙_ C) = 𝟙 (G.obj (𝟙_ C)) := by
  have hu : Functor.LaxMonoidal.ε G ≫ η.app (𝟙_ C) = Functor.LaxMonoidal.ε G :=
    NatTrans.IsMonoidal.unit
  calc η.app (𝟙_ C)
      = 𝟙 (G.obj (𝟙_ C)) ≫ η.app (𝟙_ C) := (Category.id_comp _).symm
    _ = (Functor.OplaxMonoidal.η G ≫ Functor.LaxMonoidal.ε G) ≫ η.app (𝟙_ C) := by
          rw [Functor.Monoidal.η_ε]
    _ = Functor.OplaxMonoidal.η G ≫ (Functor.LaxMonoidal.ε G ≫ η.app (𝟙_ C)) :=
          Category.assoc _ _ _
    _ = Functor.OplaxMonoidal.η G ≫ Functor.LaxMonoidal.ε G := by rw [hu]
    _ = 𝟙 (G.obj (𝟙_ C)) := Functor.Monoidal.η_ε G

/-- Every monoidal gauge automorphism `g : G ≅ G` fixes `G.obj (𝟙_ C)` via both `hom` and `inv`. -/
theorem monoidalAut_app_unit_eq_id {C : Type u} [Category.{v} C] [MonoidalCategory C]
    {D : Type u'} [Category.{v'} D] [MonoidalCategory D]
    (G : C ⥤ D) [G.Monoidal] (g : G ≅ G) [NatTrans.IsMonoidal g.hom] :
    g.hom.app (𝟙_ C) = 𝟙 (G.obj (𝟙_ C)) ∧ g.inv.app (𝟙_ C) = 𝟙 (G.obj (𝟙_ C)) := by
  have hhom := monoidalNatEnd_app_unit_eq_id G g.hom
  refine ⟨hhom, ?_⟩
  have hinv_hom : g.inv.app (𝟙_ C) ≫ g.hom.app (𝟙_ C) = 𝟙 (G.obj (𝟙_ C)) :=
    g.inv_hom_id_app (𝟙_ C)
  rwa [hhom, Category.comp_id] at hinv_hom

/-- Monoidal gauge automorphisms act trivially by conjugation on `End(G.obj (𝟙_ C))`. -/
theorem monoidalAut_conj_unitEnd_eq_self {C : Type u} [Category.{v} C] [MonoidalCategory C]
    {D : Type u'} [Category.{v'} D] [MonoidalCategory D]
    (G : C ⥤ D) [G.Monoidal] (g : G ≅ G) [NatTrans.IsMonoidal g.hom]
    (φ : End (G.obj (𝟙_ C))) :
    g.inv.app (𝟙_ C) ≫ φ ≫ g.hom.app (𝟙_ C) = φ := by
  obtain ⟨hhom, hinv⟩ := monoidalAut_app_unit_eq_id G g
  rw [hhom, hinv, Category.comp_id, Category.id_comp]

/-- Standard alternating volume form `ω₂(u, v) = u₀ v₁ - u₁ v₀` on `R²` over `[CommRing R]`. -/
def altVolume2 {R : Type*} [CommRing R] (u v : Fin 2 → R) : R :=
  u 0 * v 1 - u 1 * v 0

/-- Polynomial identity `ω₂(M u, M v) = det(M) · ω₂(u, v)` over every `[CommRing R]`. -/
theorem altVolume2_mulVec {R : Type*} [CommRing R]
    (M : Matrix (Fin 2) (Fin 2) R) (u v : Fin 2 → R) :
    altVolume2 (M.mulVec u) (M.mulVec v) = M.det * altVolume2 u v := by
  simp only [altVolume2, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.det_fin_two]
  ring

/-- **Exact `[CommRing R]` Volume-Determinant Theorem (`preserves_altVolume2_iff_det_eq_one`):**
Over **every** `[CommRing R]`, `M : Matrix (Fin 2) (Fin 2) R` preserves `altVolume2` iff `M.det = 1`. -/
theorem preserves_altVolume2_iff_det_eq_one {R : Type*} [CommRing R]
    (M : Matrix (Fin 2) (Fin 2) R) :
    (∀ u v : Fin 2 → R, altVolume2 (M.mulVec u) (M.mulVec v) = altVolume2 u v) ↔ M.det = 1 := by
  constructor
  · intro h
    have hbasis := h (fun i => if i = 0 then 1 else 0) (fun i => if i = 1 then 1 else 0)
    rw [altVolume2_mulVec] at hbasis
    have h1 : altVolume2 (fun i : Fin 2 => if i = 0 then (1 : R) else 0)
        (fun i : Fin 2 => if i = 1 then (1 : R) else 0) = 1 := by
      simp [altVolume2]
    rw [h1, mul_one] at hbasis
    exact hbasis
  · intro hdet u v
    rw [altVolume2_mulVec, hdet, one_mul]

/-- Subgroup characterization cutting `GL₂(R)` down to `SL₂(R)`. -/
theorem gl2_preserves_altVolume2_iff_det_eq_one {R : Type*} [CommRing R]
    (g : Matrix.GeneralLinearGroup (Fin 2) R) :
    (∀ u v : Fin 2 → R, altVolume2 (g.1.mulVec u) (g.1.mulVec v) = altVolume2 u v) ↔
      g.1.det = 1 :=
  preserves_altVolume2_iff_det_eq_one g.1

/-- Canonical vacuum readout `End(𝟙_ M.D) →+* S` pushed forward along `φ : R →+* S`. -/
def baseChangeVacuumReadout {R : Type w} {S : Type w'} [CommRing R] [CommRing S]
    (M : QUModel.{u, v, u', v', w} R) (φ : R →+* S) : End (𝟙_ M.D) →+* S :=
  φ.comp M.unitEndEquiv.symm.toRingHom

/-- Functorial composition of `baseChangeVacuumReadout` along `R →[φ] S →[ψ] T`. -/
theorem baseChangeVacuumReadout_comp {R : Type w} {S : Type w'} {T : Type*}
    [CommRing R] [CommRing S] [CommRing T]
    (M : QUModel.{u, v, u', v', w} R) (φ : R →+* S) (ψ : S →+* T) :
    baseChangeVacuumReadout M (ψ.comp φ) = ψ.comp (baseChangeVacuumReadout M φ) :=
  rfl

/-- Base-change naturality of `SL₂` volume-preserving matrices along `φ : R →+* S`. -/
theorem baseChange_preserves_altVolume2 {R S : Type*} [CommRing R] [CommRing S]
    (φ : R →+* S) {M : Matrix (Fin 2) (Fin 2) R}
    (hvol : ∀ u v : Fin 2 → R, altVolume2 (M.mulVec u) (M.mulVec v) = altVolume2 u v) :
    ∀ u v : Fin 2 → S, altVolume2 ((M.map φ).mulVec u) ((M.map φ).mulVec v) = altVolume2 u v := by
  rw [preserves_altVolume2_iff_det_eq_one] at hvol ⊢
  simp only [Matrix.det_fin_two, Matrix.map_apply, ← map_mul, ← map_sub]
  have hdet : M 0 0 * M 1 1 - M 0 1 * M 1 0 = 1 := by
    simpa [Matrix.det_fin_two] using hvol
  rw [hdet, map_one]

/-- **Combined Functorial-Semantics Master Naturality Theorem (`tannakian_gauge_and_baseChange_naturality`):**
Packages observable-quotient factorization, monoidal gauge invariance of vacuum scalars,
exact `[CommRing R]` `SL₂(R)` volume-determinant equivalence, and counting-ring base-change
naturality of vacuum readouts and universal QOU polynomial observables. -/
theorem tannakian_gauge_and_baseChange_naturality
    {R : Type w} {S : Type w'} [CommRing R] [CommRing S]
    (M : QUModel.{u, v, u', v', w} R) (φ : R →+* S)
    (I : QouUniversalInput R) :
    (ObservableQuotient.observableProj M.compositeFibre ⋙
        ObservableQuotient.observableBarFibre M.compositeFibre = M.compositeFibre) ∧
      (∀ (g : M.compositeFibre ≅ M.compositeFibre) [NatTrans.IsMonoidal g.hom],
        g.hom.app (𝟙_ M.base.C) = 𝟙 (M.compositeFibre.obj (𝟙_ M.base.C))) ∧
      (∀ A₂ : Matrix (Fin 2) (Fin 2) R,
        ((∀ u v : Fin 2 → R, altVolume2 (A₂.mulVec u) (A₂.mulVec v) = altVolume2 u v) ↔
          A₂.det = 1)) ∧
      (∀ e : End (𝟙_ M.D),
        baseChangeVacuumReadout M φ e = φ (M.unitEndEquiv.symm e)) ∧
      (φ I.hbarQ = (I.map φ).hbarQ ∧
        φ I.barSymmU = (I.map φ).barSymmU ∧
        φ I.convDWeightZ = (I.map φ).convDWeightZ ∧
        φ I.e0OverMe = (I.map φ).e0OverMe ∧
        φ I.eOscOverMe = (I.map φ).eOscOverMe ∧
        φ I.borromeanFactor = (I.map φ).borromeanFactor) := by
  refine ⟨rfl, ?_, preserves_altVolume2_iff_det_eq_one, fun _ => rfl, ?_⟩
  · intro g _
    exact (monoidalAut_app_unit_eq_id M.compositeFibre g).1
  · have hobs := qouUniversalObservables_transcription_naturality I (RingHom.id R) φ φ
      (RingHom.ext fun _ => rfl)
    have hid_map : I.map (RingHom.id R) = I := by
      cases I; rfl
    rwa [hid_map] at hobs

end GaugeVolumeAndBaseChange

/-! ## §5 Purely Algebraic Rank $2$ & Rational Emergent Unitarity (`0 sorry`, `0` Square Roots) -/

section AlgebraicRankTwoAndRationalUnitarity

/-- **Classical Specialization Forces Fibre Rank Two (`classical_limit_forces_rank_two`):**
At the `q ↦ 1` classical specialization where `τ₁(β_{V₀,V₀}) = swap_{S^n, S^n}`, the antisymmetric
quotient `Λ²_S(S^n)` has rank `n.choose 2 = n * (n - 1) / 2` while `τ₁(Λ²_q V₀) ≅ S` has rank `1`.
Both `n * (n - 1) = 2` and `n.choose 2 = 1` hold if and only if `n = 2`, excluding `n = 0, 1` and
every higher-rank non-unitary Bichon fibre functor (`n ≥ 3`) **without assuming unitarity**! -/
theorem classical_limit_forces_rank_two (n : ℕ) :
    (n * (n - 1) = 2 ↔ n = 2) ∧ (n.choose 2 = 1 ↔ n = 2) := by
  constructor
  · constructor
    · rcases n with _ | _ | _ | m
      · simp
      · simp
      · intro _; rfl
      · intro h
        have hm : (m + 3) * (m + 3 - 1) = (m + 3) * (m + 2) := rfl
        have hge : 6 ≤ (m + 3) * (m + 2) := by nlinarith
        linarith
    · rintro rfl; rfl
  · constructor
    · rcases n with _ | _ | _ | m
      · simp
      · simp
      · intro _; rfl
      · intro h
        have hc : (m + 3).choose 2 = (m + 3) * (m + 2) / 2 := Nat.choose_two_right (m + 3)
        have h' : (m + 3).choose 2 = 1 := h
        rw [hc] at h'
        have hge : 6 ≤ (m + 3) * (m + 2) := by nlinarith
        have hdiv : 3 ≤ (m + 3) * (m + 2) / 2 :=
          (Nat.le_div_iff_mul_le (by norm_num)).2 (by omega)
        linarith
    · rintro rfl; decide

/-- Explicit exclusion of every higher-rank (`n ≥ 3`, e.g. `E3_fibre`) classical exterior square. -/
theorem classical_exterior_excludes_higher_rank {n : ℕ} (hn : 3 ≤ n) :
    n.choose 2 ≠ 1 := by
  intro h
  have h2 := ((classical_limit_forces_rank_two n).2).mp h
  omega

/-- Standard rational `SU_q(2)` duality matrix `E_std(q) = [[0, 1], [-q⁻¹, 0]]` (`0` square roots!). -/
def E_std {K : Type*} [Field K] (q : K) : Matrix (Fin 2) (Fin 2) K :=
  !![0, 1; -q⁻¹, 0]

/-- Bichon's rank-2 Temperley–Lieb / `SU_q(2)` cup-cap loop equation in polynomial form:
`det(E) ≠ 0` and `2 a d - b² - c² = -(q + q⁻¹) (a d - b c)`. -/
def IsBichonRank2Matrix {K : Type*} [Field K] (q : K) (E : Matrix (Fin 2) (Fin 2) K) : Prop :=
  E.det ≠ 0 ∧
    2 * E 0 0 * E 1 1 - (E 0 1) ^ 2 - (E 1 0) ^ 2 = -(q + q⁻¹) * E.det

/-- Explicit `2 × 2` adjugate matrix `adj2x2 E = [[d, -b], [-c, a]]`. -/
def adj2x2 {K : Type*} [CommRing K] (E : Matrix (Fin 2) (Fin 2) K) : Matrix (Fin 2) (Fin 2) K :=
  !![E 1 1, -E 0 1; -E 1 0, E 0 0]

theorem mul_adj2x2 {K : Type*} [CommRing K] (E : Matrix (Fin 2) (Fin 2) K) :
    E * adj2x2 E = E.det • (1 : Matrix (Fin 2) (Fin 2) K) ∧
      adj2x2 E * E = E.det • (1 : Matrix (Fin 2) (Fin 2) K) := by
  constructor <;>
  · ext i j
    fin_cases i <;> fin_cases j <;>
      simp [adj2x2, Matrix.det_fin_two, Matrix.mul_apply, Fin.sum_univ_two] <;> ring

/-- Explicit `2 × 2` adjugate inverse `inv2x2 E = (det E)⁻¹ • adj2x2 E` (`0` `Classical.dec`!). -/
def inv2x2 {K : Type*} [Field K] (E : Matrix (Fin 2) (Fin 2) K) : Matrix (Fin 2) (Fin 2) K :=
  (E.det)⁻¹ • adj2x2 E

theorem mul_inv2x2 {K : Type*} [Field K] {E : Matrix (Fin 2) (Fin 2) K} (hdet : E.det ≠ 0) :
    E * inv2x2 E = 1 ∧ inv2x2 E * E = 1 := by
  obtain ⟨hR, hL⟩ := mul_adj2x2 E
  refine ⟨?_, ?_⟩
  · unfold inv2x2
    rw [Matrix.mul_smul, hR, smul_smul, inv_mul_cancel₀ hdet, one_smul]
  · unfold inv2x2
    rw [Matrix.smul_mul, hL, smul_smul, inv_mul_cancel₀ hdet, one_smul]

theorem trace_adj2x2_mul_transpose {K : Type*} [CommRing K] (E : Matrix (Fin 2) (Fin 2) K) :
    (adj2x2 E * E.transpose).trace = 2 * E 0 0 * E 1 1 - (E 0 1) ^ 2 - (E 1 0) ^ 2 := by
  simp only [adj2x2, Matrix.trace, Matrix.diag_apply, Matrix.mul_apply, Matrix.transpose_apply,
    Fin.sum_univ_two, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one]
  ring

/-- Equivalence between `Tr(E⁻¹ Eᵀ) = -(q + q⁻¹)` and `IsBichonRank2Matrix q E` for `det E ≠ 0`. -/
theorem trace_inv2x2_mul_transpose_eq_iff {K : Type*} [Field K]
    (q : K) {E : Matrix (Fin 2) (Fin 2) K} (hdet : E.det ≠ 0) :
    (inv2x2 E * E.transpose).trace = -(q + q⁻¹) ↔ IsBichonRank2Matrix q E := by
  unfold IsBichonRank2Matrix inv2x2
  rw [Matrix.smul_mul, Matrix.trace_smul, smul_eq_mul, trace_adj2x2_mul_transpose]
  refine ⟨fun h => ⟨hdet, ?_⟩, fun ⟨_, h⟩ => ?_⟩
  · calc 2 * E 0 0 * E 1 1 - E 0 1 ^ 2 - E 1 0 ^ 2
        = E.det * (E.det⁻¹ * (2 * E 0 0 * E 1 1 - E 0 1 ^ 2 - E 1 0 ^ 2)) := by
            rw [← mul_assoc, mul_inv_cancel₀ hdet, one_mul]
      _ = E.det * -(q + q⁻¹) := by rw [h]
      _ = -(q + q⁻¹) * E.det := mul_comm _ _
  · rw [h, ← mul_assoc, mul_comm E.det⁻¹, mul_assoc, inv_mul_cancel₀ hdet, mul_one]

/-- **Exact Rational Discriminant & Sign Identities (`bichon_rank_two_discriminant_identities`):**
Over **any** ordered field `K` (`0 < q`, `q ≠ 1`), every `E ∈ GL₂(K)` satisfying
`IsBichonRank2Matrix q E` obeys:
1. `(b - c)² = (q + 1)² / q · det(E)`,
2. `det(E) = q · ((b - c) / (q + 1))² > 0` and `b ≠ c`,
3. `det(E + Eᵀ) = 4 det(E) - (b - c)² = -((q - 1)² / q) · det(E) = -(((q - 1)/(q + 1)) · (b - c))² < 0`,
4. `(b + c)² - 4 a d = (((q - 1) / (q + 1)) · (b - c))² > 0` (exact rational square in `K`!). -/
theorem bichon_rank_two_discriminant_identities
    {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq_pos : 0 < q) (hq_ne : q ≠ 1)
    {E : Matrix (Fin 2) (Fin 2) K} (hB : IsBichonRank2Matrix q E) :
    let a := E 0 0; let b := E 0 1; let c := E 1 0; let d := E 1 1
    let Δ := (q - 1) / (q + 1) * (b - c)
    (b - c) ^ 2 = (q + 1) ^ 2 / q * E.det ∧
      E.det = q * ((b - c) / (q + 1)) ^ 2 ∧
      0 < E.det ∧
      b ≠ c ∧
      (E + E.transpose).det = 4 * E.det - (b - c) ^ 2 ∧
      (E + E.transpose).det = -((q - 1) ^ 2 / q * E.det) ∧
      (E + E.transpose).det = -(Δ ^ 2) ∧
      (E + E.transpose).det < 0 ∧
      (b + c) ^ 2 - 4 * a * d = Δ ^ 2 := by
  rcases hB with ⟨hdet_ne, hloop⟩
  have hq0 : q ≠ 0 := ne_of_gt hq_pos
  have hqp1_pos : 0 < q + 1 := by linarith
  have hqp1_ne : q + 1 ≠ 0 := ne_of_gt hqp1_pos
  have hqm1_ne : q - 1 ≠ 0 := sub_ne_zero.mpr hq_ne
  set a := E 0 0
  set b := E 0 1
  set c := E 1 0
  set d := E 1 1
  have hqinv : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0
  have hdet_eq : E.det = a * d - b * c := by simp [Matrix.det_fin_two, a, b, c, d]
  have hloop_q : (2 * a * d - b ^ 2 - c ^ 2) * q = -(q ^ 2 + 1) * (a * d - b * c) := by
    have hl := hloop
    rw [hdet_eq] at hl
    linear_combination q * hl - (a * d - b * c) * hqinv
  have hbc_q : (b - c) ^ 2 * q = (q + 1) ^ 2 * E.det := by
    rw [hdet_eq]
    linear_combination -hloop_q
  have hbc_sq : (b - c) ^ 2 = (q + 1) ^ 2 / q * E.det := by
    rw [div_eq_mul_inv]
    linear_combination (b - c) ^ 2 * hqinv.symm + q⁻¹ * hbc_q
  have hdet_sq : E.det = q * ((b - c) / (q + 1)) ^ 2 := by
    have hu : ((b - c) / (q + 1)) * (q + 1) = b - c := div_mul_cancel₀ (b - c) hqp1_ne
    have hmul : (q + 1) ^ 2 * (E.det - q * ((b - c) / (q + 1)) ^ 2) = 0 := by
      have hsq : ((b - c) / (q + 1)) ^ 2 * (q + 1) ^ 2 = (b - c) ^ 2 := by
        calc ((b - c) / (q + 1)) ^ 2 * (q + 1) ^ 2
            = (((b - c) / (q + 1)) * (q + 1)) ^ 2 := by ring
          _ = (b - c) ^ 2 := by rw [hu]
      linear_combination -hbc_q + q * hsq.symm
    exact sub_eq_zero.mp ((mul_eq_zero.mp hmul).resolve_left (pow_ne_zero 2 hqp1_ne))
  have hbc_ne : b - c ≠ 0 := by
    intro h0
    apply hdet_ne
    rw [hdet_sq, h0, zero_div, sq, mul_zero, mul_zero]
  have hb_ne_c : b ≠ c := sub_ne_zero.mp hbc_ne
  have hdiv_ne : (b - c) / (q + 1) ≠ 0 := div_ne_zero hbc_ne hqp1_ne
  have hdet_pos : 0 < E.det := by
    rw [hdet_sq]
    exact mul_pos hq_pos (sq_pos_of_ne_zero hdiv_ne)
  have hsym_det1 : (E + E.transpose).det = 4 * E.det - (b - c) ^ 2 := by
    simp only [Matrix.det_fin_two, Matrix.add_apply, Matrix.transpose_apply]
    change (a + a) * (d + d) - (b + c) * (c + b) = 4 * (a * d - b * c) - (b - c) ^ 2
    ring
  have hsym_det2 : (E + E.transpose).det = -((q - 1) ^ 2 / q * E.det) := by
    rw [hsym_det1, hbc_sq, div_eq_mul_inv, div_eq_mul_inv]
    linear_combination 4 * E.det * hqinv.symm
  let Δ := (q - 1) / (q + 1) * (b - c)
  have hsym_det3 : (E + E.transpose).det = -(Δ ^ 2) := by
    rw [hsym_det2, hdet_sq]
    dsimp [Δ]
    simp only [div_eq_mul_inv]
    linear_combination -((q - 1) ^ 2 * ((b - c) * (q + 1)⁻¹) ^ 2) * hqinv
  have hΔ_ne : Δ ≠ 0 := mul_ne_zero (div_ne_zero hqm1_ne hqp1_ne) hbc_ne
  have hsym_neg : (E + E.transpose).det < 0 := by
    rw [hsym_det3]
    exact neg_lt_zero.mpr (sq_pos_of_ne_zero hΔ_ne)
  have hdisc : (b + c) ^ 2 - 4 * a * d = Δ ^ 2 := by
    have h4 : (E + E.transpose).det = 4 * a * d - (b + c) ^ 2 := by
      simp only [Matrix.det_fin_two, Matrix.add_apply, Matrix.transpose_apply]
      change (a + a) * (d + d) - (b + c) * (c + b) = 4 * a * d - (b + c) ^ 2
      ring
    rw [h4] at hsym_det3
    linear_combination -hsym_det3
  exact ⟨hbc_sq, hdet_sq, hdet_pos, hb_ne_c, hsym_det1, hsym_det2, hsym_det3, hsym_neg, hdisc⟩

/-- **Purely Rational Emergent Unitarity at Rank Two (`rank_two_emergent_unitarity`):**
Over **any** ordered field `K` (`0 < q`, `q ≠ 1`), every `E ∈ GL₂(K)` satisfying Bichon's loop
equation `IsBichonRank2Matrix q E` admits an **explicit rational** change-of-basis matrix
`G ∈ GL₂(K)` (`0` square roots adjoined!) such that `Gᵀ E G = E_std(q)` (`!![0, 1; -q⁻¹, 0]`), and
the induced symmetric metric `H := (G Gᵀ)⁻¹ = G⁻¹ᵀ G⁻¹` is **strictly positive-definite** on `K²`
(`∀ v ≠ 0, vᵀ H v > 0`), with `E_std(q)² = -q⁻¹ I₂` and `q · Tr(E_std(q)ᵀ E_std(q)) = q + q⁻¹`! -/
theorem rank_two_emergent_unitarity
    {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq_pos : 0 < q) (hq_ne : q ≠ 1)
    {E : Matrix (Fin 2) (Fin 2) K} (hB : IsBichonRank2Matrix q E) :
    ∃ G G_inv H : Matrix (Fin 2) (Fin 2) K,
      G * G_inv = 1 ∧
      G_inv * G = 1 ∧
      G.transpose * E * G = E_std q ∧
      H = G_inv.transpose * G_inv ∧
      H.transpose = H ∧
      (∀ v : Fin 2 → K, v ≠ 0 → 0 < dotProduct v (H.mulVec v)) ∧
      E_std q * E_std q = (-q⁻¹) • (1 : Matrix (Fin 2) (Fin 2) K) ∧
      q * ((E_std q).transpose * E_std q).trace = q + q⁻¹ := by
  have hq0 : q ≠ 0 := ne_of_gt hq_pos
  have hqp1_ne : q + 1 ≠ 0 := ne_of_gt (by linarith)
  have hqm1_ne : q - 1 ≠ 0 := sub_ne_zero.mpr hq_ne
  obtain ⟨_, _, _, hb_ne_c, _, _, _, _, hdisc⟩ :=
    bichon_rank_two_discriminant_identities hq_pos hq_ne hB
  rcases hB with ⟨hdet_ne, hloop⟩
  let a := E 0 0
  let b := E 0 1
  let c := E 1 0
  let d := E 1 1
  let Δ := (q - 1) / (q + 1) * (b - c)
  have hΔ_ne : Δ ≠ 0 := mul_ne_zero (div_ne_zero hqm1_ne hqp1_ne) (sub_ne_zero.mpr hb_ne_c)
  -- Step 1: Construct an invertible rational isotropic basis `G0` with `(G0ᵀ E G0)_{00} = (G0ᵀ E G0)_{11} = 0`!
  have hG0 : ∃ G0 : Matrix (Fin 2) (Fin 2) K,
      G0.det ≠ 0 ∧ (G0.transpose * E * G0) 0 0 = 0 ∧ (G0.transpose * E * G0) 1 1 = 0 := by
    by_cases ha : E 0 0 = 0
    · refine ⟨!![1, -d; 0, b + c], ?_, ?_, ?_⟩
      · have hbc_plus : b + c ≠ 0 := by
          intro h0
          have hd0 : (b + c) ^ 2 - 4 * E 0 0 * d = Δ ^ 2 := hdisc
          rw [ha, h0] at hd0
          simp only [zero_pow (by norm_num : 2 ≠ 0), mul_zero, zero_mul, sub_zero] at hd0
          exact hΔ_ne (sq_eq_zero_iff.mp hd0.symm)
        simpa [Matrix.det_fin_two] using hbc_plus
      · simp only [Matrix.mul_apply, Matrix.transpose_apply, Fin.sum_univ_two,
          Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one]
        rw [ha]; ring
      · dsimp only [b, c, d]
        simp only [Matrix.mul_apply, Matrix.transpose_apply, Fin.sum_univ_two,
          Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one]
        rw [ha]; ring
    · refine ⟨!![-(b + c) + Δ, -(b + c) - Δ; 2 * a, 2 * a], ?_, ?_, ?_⟩
      · have hdetG0 : (!![-(b + c) + Δ, -(b + c) - Δ; 2 * a, 2 * a] : Matrix (Fin 2) (Fin 2) K).det =
            4 * E 0 0 * Δ := by
          dsimp only [a, b, c, Δ]
          simp [Matrix.det_fin_two]; ring
        rw [hdetG0]
        exact mul_ne_zero (mul_ne_zero (by norm_num) ha) hΔ_ne
      · dsimp only [a, b, c, d] at hdisc ⊢
        simp only [Matrix.mul_apply, Matrix.transpose_apply, Fin.sum_univ_two,
          Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one]
        linear_combination -(E 0 0) * hdisc
      · dsimp only [a, b, c, d] at hdisc ⊢
        simp only [Matrix.mul_apply, Matrix.transpose_apply, Fin.sum_univ_two,
          Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one]
        linear_combination -(E 0 0) * hdisc
  rcases hG0 with ⟨G0, hdetG0, hM00, hM11⟩
  let M := G0.transpose * E * G0
  let α := M 0 1
  let β := M 1 0
  have hM_eq : M = !![0, α; β, 0] := by
    ext i j
    fin_cases i <;> fin_cases j
    · exact hM00
    · rfl
    · rfl
    · exact hM11
  have hdetM : M.det = G0.det ^ 2 * E.det := by
    dsimp [M]
    rw [Matrix.det_mul, Matrix.det_mul, Matrix.det_transpose]
    ring
  have hdetM_ne : M.det ≠ 0 := by
    rw [hdetM]
    exact mul_ne_zero (pow_ne_zero 2 hdetG0) hdet_ne
  have hαβ_det : M.det = -(α * β) := by
    rw [hM_eq]; simp [Matrix.det_fin_two]
  have hα_ne : α ≠ 0 := by
    intro h0; apply hdetM_ne; rw [hαβ_det, h0, zero_mul, neg_zero]
  have hβ_ne : β ≠ 0 := by
    intro h0; apply hdetM_ne; rw [hαβ_det, h0, mul_zero, neg_zero]
  -- Step 2: Polynomial congruence invariance of `2 M00 M11 - M01² - M10² = -(q + q⁻¹) det(M)`!
  have hM_loop : -(α ^ 2) - β ^ 2 = -(q + q⁻¹) * (-(α * β)) := by
    have hpoly : 2 * M 0 0 * M 1 1 - (M 0 1) ^ 2 - (M 1 0) ^ 2 =
        G0.det ^ 2 * (2 * E 0 0 * E 1 1 - (E 0 1) ^ 2 - (E 1 0) ^ 2) := by
      dsimp [M]
      simp only [Matrix.det_fin_two, Matrix.mul_apply, Matrix.transpose_apply, Fin.sum_univ_two]
      ring
    have hM00' : M 0 0 = 0 := hM00
    have hM11' : M 1 1 = 0 := hM11
    have hlhs : 2 * M 0 0 * M 1 1 - (M 0 1) ^ 2 - (M 1 0) ^ 2 = -(α ^ 2) - β ^ 2 := by
      rw [hM00', hM11']; dsimp [α, β]; ring
    have hdet_eq' : G0.det ^ 2 * E.det = -(α * β) := hdetM.symm.trans hαβ_det
    rw [← hlhs, hpoly, hloop]
    linear_combination -(q + q⁻¹) * hdet_eq'
  have hqinv : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0
  have hfactor : (q * β + α) * (β + q * α) = 0 := by
    linear_combination -q * hM_loop - α * β * hqinv
  -- Step 3: Normalize `G0` by scaling / swapping columns (purely rational!) to obtain `Gᵀ E G = E_std q`!
  have hG : ∃ G : Matrix (Fin 2) (Fin 2) K, G.det ≠ 0 ∧ G.transpose * E * G = E_std q := by
    rcases mul_eq_zero.mp hfactor with h1 | h2
    · have hβ_eq : β = -q⁻¹ * α := by
        linear_combination q⁻¹ * h1 + β * hqinv.symm
      let D : Matrix (Fin 2) (Fin 2) K := !![1, 0; 0, α⁻¹]
      refine ⟨G0 * D, ?_, ?_⟩
      · rw [Matrix.det_mul]
        have hdetD : D.det = α⁻¹ := by simp [D, Matrix.det_fin_two]
        rw [hdetD]
        exact mul_ne_zero hdetG0 (inv_ne_zero hα_ne)
      · calc (G0 * D).transpose * E * (G0 * D)
            = D.transpose * M * D := by
                dsimp [M]; simp only [Matrix.transpose_mul, Matrix.mul_assoc]
          _ = E_std q := by
                rw [hM_eq, hβ_eq]
                ext i j
                fin_cases i <;> fin_cases j <;>
                  simp [D, E_std, Matrix.mul_apply, Fin.sum_univ_two]
                · exact mul_inv_cancel₀ hα_ne
                · linear_combination q⁻¹ * (mul_inv_cancel₀ hα_ne)
    · have hα_eq : α = -q⁻¹ * β := by
        linear_combination q⁻¹ * h2 + α * hqinv.symm
      let D : Matrix (Fin 2) (Fin 2) K := !![0, β⁻¹; 1, 0]
      refine ⟨G0 * D, ?_, ?_⟩
      · rw [Matrix.det_mul]
        have hdetD : D.det = -β⁻¹ := by simp [D, Matrix.det_fin_two]
        rw [hdetD]
        exact mul_ne_zero hdetG0 (neg_ne_zero.mpr (inv_ne_zero hβ_ne))
      · calc (G0 * D).transpose * E * (G0 * D)
            = D.transpose * M * D := by
                dsimp [M]; simp only [Matrix.transpose_mul, Matrix.mul_assoc]
          _ = E_std q := by
                rw [hM_eq, hα_eq]
                ext i j
                fin_cases i <;> fin_cases j <;>
                  simp [D, E_std, Matrix.mul_apply, Fin.sum_univ_two]
                · exact mul_inv_cancel₀ hβ_ne
                · linear_combination q⁻¹ * (mul_inv_cancel₀ hβ_ne)
  rcases hG with ⟨G, hdetG, hGEG⟩
  let G_inv := inv2x2 G
  obtain ⟨hGGinv, hGinvG⟩ := mul_inv2x2 hdetG
  let H := G_inv.transpose * G_inv
  refine ⟨G, G_inv, H, hGGinv, hGinvG, hGEG, rfl, ?_, ?_, ?_, ?_⟩
  · dsimp [H]
    rw [Matrix.transpose_mul, Matrix.transpose_transpose]
  · intro v hv
    let w := G_inv.mulVec v
    have hw_ne : w ≠ 0 := by
      intro hw0
      apply hv
      calc v = (1 : Matrix (Fin 2) (Fin 2) K).mulVec v := (Matrix.one_mulVec v).symm
        _ = (G * G_inv).mulVec v := by rw [hGGinv]
        _ = G.mulVec w := (Matrix.mulVec_mulVec v G G_inv).symm
        _ = G.mulVec 0 := by rw [hw0]
        _ = 0 := Matrix.mulVec_zero G
    have hquad : dotProduct v (H.mulVec v) = w 0 ^ 2 + w 1 ^ 2 := by
      dsimp [H, w]
      simp only [dotProduct, Matrix.mulVec, Matrix.mul_apply, Matrix.transpose_apply,
        Fin.sum_univ_two]
      ring
    rw [hquad]
    have hw01 : w 0 ≠ 0 ∨ w 1 ≠ 0 := by
      by_contra hboth
      push_neg at hboth
      apply hw_ne
      ext i; fin_cases i
      · exact hboth.1
      · exact hboth.2
    rcases hw01 with h0 | h1
    · exact add_pos_of_pos_of_nonneg (sq_pos_of_ne_zero h0) (sq_nonneg _)
    · exact add_pos_of_nonneg_of_pos (sq_nonneg _) (sq_pos_of_ne_zero h1)
  · ext i j
    fin_cases i <;> fin_cases j <;>
      simp [E_std, Matrix.mul_apply, Fin.sum_univ_two]
  · simp only [E_std, Matrix.trace, Matrix.diag_apply, Matrix.mul_apply, Matrix.transpose_apply,
      Fin.sum_univ_two, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one]
    linear_combination q⁻¹ * hqinv

/-- **Combined Fibre Rank-Two & Rational Emergent Unitarity Theorem (`rank_two_and_emergent_unitarity`):**
Witnesses `prop:transcription-fibre-rank-two` end-to-end (`0 sorry`, `0` square roots, `0` external
BDV premise). -/
theorem rank_two_and_emergent_unitarity
    {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (n : ℕ) {q : K} (hq_pos : 0 < q) (hq_ne : q ≠ 1)
    {E : Matrix (Fin 2) (Fin 2) K} (hB : IsBichonRank2Matrix q E) :
    (n.choose 2 = 1 ↔ n = 2) ∧
      (∃ G G_inv H : Matrix (Fin 2) (Fin 2) K,
        G * G_inv = 1 ∧
        G_inv * G = 1 ∧
        G.transpose * E * G = E_std q ∧
        H = G_inv.transpose * G_inv ∧
        H.transpose = H ∧
        (∀ v : Fin 2 → K, v ≠ 0 → 0 < dotProduct v (H.mulVec v)) ∧
        E_std q * E_std q = (-q⁻¹) • (1 : Matrix (Fin 2) (Fin 2) K) ∧
        q * ((E_std q).transpose * E_std q).trace = q + q⁻¹) :=
  ⟨(classical_limit_forces_rank_two n).2, rank_two_emergent_unitarity hq_pos hq_ne hB⟩

end AlgebraicRankTwoAndRationalUnitarity

end QOU.Core.FunctorialModels
