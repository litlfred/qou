import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.CategoryTheory.Monoidal.Functor
import Mathlib.Tactic.CategoryTheory.Coherence

/-!
# Stage `T0`: Ring-Free Braided Aether, Coalgebra Transport, Costates, & Truncations

Establishes the **Stage `T0` pre-transcription boundary** (`QOU/PreTranscription/T0RingFree.lean`,
milestone `qou-5vkl` / bean `qou-pt01`) in a pure braided monoidal category `(C, ⊗, 𝟙_ C, β)`
prior to any ground ring, addition, linearity, quotient congruence, module fibre, or matrix basis:

1. `HopfHaarData C`: braided Hopf algebra `(A, μ, η, Δ, ε, S)` with bi-invariant Haar integral
   `haarIntegral : A ⟶ 𝟙_ C` and induced pairing `ev := μ ≫ haarIntegral` (carrying zero global
   coevaluation, avoiding Pareigis finite-projectivity collapse on infinite coordinate Hopf objects).
2. Pure coalgebra left-invariant shift `X_φ = Δ ≫ (A ◁ φ) ≫ ρ_A` and functional convolution
   `ψ ⋆ φ = Δ ≫ (ψ ⊗ₘ φ) ≫ ρ_𝟏`, proving `X_ε = 𝟙 A`, `X_h ≫ X_h = X_h`, and
   `X_φ ≫ X_ψ = X_{ψ ⋆ φ}`.
3. Pure ring-free costate (`adjointSection`) `ψ* = λ_A⁻¹ ≫ ((ψ ≫ S) ▷ A) ≫ μ ≫ ∫_A : A ⟶ 𝟙_ C`
   satisfying `adjointSection η = ∫_A`.
4. `FrobeniusTruncationObject C` and `PeterWeylFrobeniusTruncation H`: finite-rank self-dual
   Frobenius–Hopf truncations `A_{≤ J} ↪ A` carrying snake coevaluation on `A_{≤ J}` and symmetric
   left/right categorical traces compatible with `H.ev`.
5. `RingFreeQuantumUniverse`: ring-free pair `(C, A)` with natural frame coaction
   `δ_X : X ⟶ A ⊗ X`, derived Haar-dual convolution action `▷_X : A ⊗ X ⟶ X`
   (`convActionApp_naturality`), and monoidal gauge triviality on `𝟙_ C` (`monoidalAut_app_unit_eq_id`).
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T0RingFree

open CategoryTheory MonoidalCategory

universe u v u' v'

/-- Stage `T0` braided Hopf–Haar datum `(A, μ, η, Δ, ε, S, ∫_A)` in a braided monoidal category `C`,
carrying zero ground-ring, additive, or global coevaluation structure. -/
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
  /-- Bi-invariant Haar integral `∫_A : A ⟶ 𝟙_ C`. -/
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
  /-- Left Haar invariance `Δ ≫ (A ◁ ∫_A) ≫ ρ_A = ∫_A ≫ η`. -/
  haar_left_invariant :
    comul ≫ (obj ◁ haarIntegral) ≫ (ρ_ obj).hom = haarIntegral ≫ unit
  /-- Right Haar invariance `Δ ≫ (∫_A ▷ A) ≫ λ_A = ∫_A ≫ η`. -/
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

/-- Stage `T0` coalgebra left-invariant shift `X_φ := Δ ≫ (A ◁ φ) ≫ ρ_A : A ⟶ A`. -/
def leftInvShift (H : HopfHaarData C) (φ : H.obj ⟶ 𝟙_ C) : H.obj ⟶ H.obj :=
  H.comul ≫ (H.obj ◁ φ) ≫ (ρ_ H.obj).hom

/-- Stage `T0` functional convolution `ψ ⋆ φ := Δ ≫ (ψ ⊗ₘ φ) ≫ ρ_𝟏 : A ⟶ 𝟙_ C`. -/
def convFunctional (H : HopfHaarData C) (ψ φ : H.obj ⟶ 𝟙_ C) : H.obj ⟶ 𝟙_ C :=
  H.comul ≫ (ψ ⊗ₘ φ) ≫ (ρ_ (𝟙_ C)).hom

/-- Counit unitality `X_ε = 𝟙 A` at Stage `T0`. -/
theorem leftInvShift_counit (H : HopfHaarData C) :
    H.leftInvShift H.counit = 𝟙 H.obj := by
  unfold leftInvShift
  rw [← Category.assoc, H.comul_counit, Iso.inv_hom_id]

/-- Left-invariant shift by `∫_A` equals `∫_A ≫ η`. -/
theorem leftInvShift_haar (H : HopfHaarData C) :
    H.leftInvShift H.haarIntegral = H.haarIntegral ≫ H.unit :=
  H.haar_left_invariant

/-- Normalized Haar shift idempotence: when `η ≫ ∫_A = 𝟙 (𝟙_ C)`, `X_h ≫ X_h = X_h`. -/
theorem leftInvShift_haar_idem (H : HopfHaarData C)
    (hNorm : H.unit ≫ H.haarIntegral = 𝟙 (𝟙_ C)) :
    H.leftInvShift H.haarIntegral ≫ H.leftInvShift H.haarIntegral =
      H.leftInvShift H.haarIntegral := by
  rw [H.leftInvShift_haar, Category.assoc,
    ← Category.assoc H.unit H.haarIntegral H.unit, hNorm, Category.id_comp]

/-- Coassociative representation identity `X_φ ≫ X_ψ = X_{ψ ⋆ φ}` at Stage `T0`. -/
theorem leftInvShift_comp (H : HopfHaarData C) (φ ψ : H.obj ⟶ 𝟙_ C) :
    H.leftInvShift φ ≫ H.leftInvShift ψ = H.leftInvShift (H.convFunctional ψ φ) := by
  unfold leftInvShift convFunctional
  have h1 : (ρ_ H.obj).hom ≫ H.comul = (H.comul ▷ (𝟙_ C)) ≫ (ρ_ (H.obj ⊗ H.obj)).hom :=
    (rightUnitor_naturality H.comul).symm
  have h2 : (H.obj ◁ φ) ≫ (H.comul ▷ (𝟙_ C)) = (H.comul ▷ H.obj) ≫ ((H.obj ⊗ H.obj) ◁ φ) :=
    whisker_exchange H.comul φ
  have hCoassoc : H.comul ≫ (H.comul ▷ H.obj) =
      H.comul ≫ (H.obj ◁ H.comul) ≫ (α_ H.obj H.obj H.obj).inv := by
    rw [← Category.assoc, H.comul_assoc]
    simp only [Category.assoc, Iso.hom_inv_id, Category.comp_id]
  have h3 : (α_ H.obj H.obj H.obj).inv ≫ ((H.obj ⊗ H.obj) ◁ φ) =
      (H.obj ◁ (H.obj ◁ φ)) ≫ (α_ H.obj H.obj (𝟙_ C)).inv := by
    have hnat := (associator_inv_naturality (𝟙 H.obj) (𝟙 H.obj) φ).symm
    have hid1 : (𝟙 H.obj ⊗ₘ 𝟙 H.obj) ⊗ₘ φ = (H.obj ⊗ H.obj) ◁ φ := by
      rw [id_tensorHom, whiskerLeft_id, id_tensorHom]
    have hid2 : 𝟙 H.obj ⊗ₘ (𝟙 H.obj ⊗ₘ φ) = H.obj ◁ (H.obj ◁ φ) := by
      rw [id_tensorHom, id_tensorHom]
    rw [← hid1, ← hid2]
    exact hnat
  have h4 : (α_ H.obj H.obj (𝟙_ C)).inv ≫ (ρ_ (H.obj ⊗ H.obj)).hom =
      H.obj ◁ (ρ_ H.obj).hom := by
    rw [rightUnitor_tensor_hom, ← Category.assoc, Iso.inv_hom_id, Category.id_comp]
  have h5 : (ρ_ H.obj).hom ≫ ψ = (ψ ▷ (𝟙_ C)) ≫ (ρ_ (𝟙_ C)).hom :=
    (rightUnitor_naturality ψ).symm
  have h6 : (H.obj ◁ φ) ≫ (ψ ▷ (𝟙_ C)) = ψ ⊗ₘ φ := by
    rw [tensorHom_def', whisker_exchange]
  have hWhisk :
      (H.obj ◁ H.comul) ≫ (H.obj ◁ (H.obj ◁ φ)) ≫ (H.obj ◁ (ρ_ H.obj).hom) ≫
          (H.obj ◁ ψ) ≫ (ρ_ H.obj).hom =
        (H.obj ◁ (H.comul ≫ (H.obj ◁ φ) ≫ ((ρ_ H.obj).hom ≫ ψ))) ≫ (ρ_ H.obj).hom := by
    simp only [whiskerLeft_comp, Category.assoc]
  calc
    (H.comul ≫ (H.obj ◁ φ) ≫ (ρ_ H.obj).hom) ≫ H.comul ≫ (H.obj ◁ ψ) ≫ (ρ_ H.obj).hom
      = H.comul ≫ (H.obj ◁ φ) ≫ ((ρ_ H.obj).hom ≫ H.comul) ≫ (H.obj ◁ ψ) ≫ (ρ_ H.obj).hom := by
          simp only [Category.assoc]
    _ = H.comul ≫ ((H.obj ◁ φ) ≫ (H.comul ▷ (𝟙_ C))) ≫
          (ρ_ (H.obj ⊗ H.obj)).hom ≫ (H.obj ◁ ψ) ≫ (ρ_ H.obj).hom := by
          rw [h1]; simp only [Category.assoc]
    _ = (H.comul ≫ (H.comul ▷ H.obj)) ≫ ((H.obj ⊗ H.obj) ◁ φ) ≫
          (ρ_ (H.obj ⊗ H.obj)).hom ≫ (H.obj ◁ ψ) ≫ (ρ_ H.obj).hom := by
          rw [h2]; simp only [Category.assoc]
    _ = H.comul ≫ (H.obj ◁ H.comul) ≫ ((α_ H.obj H.obj H.obj).inv ≫ ((H.obj ⊗ H.obj) ◁ φ)) ≫
          (ρ_ (H.obj ⊗ H.obj)).hom ≫ (H.obj ◁ ψ) ≫ (ρ_ H.obj).hom := by
          rw [hCoassoc]; simp only [Category.assoc]
    _ = H.comul ≫ (H.obj ◁ H.comul) ≫ (H.obj ◁ (H.obj ◁ φ)) ≫
          ((α_ H.obj H.obj (𝟙_ C)).inv ≫ (ρ_ (H.obj ⊗ H.obj)).hom) ≫
          (H.obj ◁ ψ) ≫ (ρ_ H.obj).hom := by
          rw [h3]; simp only [Category.assoc]
    _ = H.comul ≫ (H.obj ◁ H.comul) ≫ (H.obj ◁ (H.obj ◁ φ)) ≫
          (H.obj ◁ (ρ_ H.obj).hom) ≫ (H.obj ◁ ψ) ≫ (ρ_ H.obj).hom := by
          rw [h4]
    _ = H.comul ≫ (H.obj ◁ (H.comul ≫ (H.obj ◁ φ) ≫ ((ρ_ H.obj).hom ≫ ψ))) ≫ (ρ_ H.obj).hom := by
          rw [hWhisk]
    _ = H.comul ≫ (H.obj ◁ (H.comul ≫ ((H.obj ◁ φ) ≫ (ψ ▷ (𝟙_ C))) ≫ (ρ_ (𝟙_ C)).hom)) ≫
          (ρ_ H.obj).hom := by
          rw [h5]; simp only [Category.assoc]
    _ = H.comul ≫ (H.obj ◁ (H.comul ≫ (ψ ⊗ₘ φ) ≫ (ρ_ (𝟙_ C)).hom)) ≫ (ρ_ H.obj).hom := by
          rw [h6]

/-- Stage `T0` ring-free adjoint costate of a state `ψ : 𝟙_ C ⟶ A`:
`ψ* = λ_A⁻¹ ≫ ((ψ ≫ S) ▷ A) ≫ μ ≫ ∫_A : A ⟶ 𝟙_ C`. -/
def adjointSection (H : HopfHaarData C) (ψ : (𝟙_ C) ⟶ H.obj) : H.obj ⟶ (𝟙_ C) :=
  (λ_ H.obj).inv ≫ ((ψ ≫ H.antipode) ▷ H.obj) ≫ H.mul ≫ H.haarIntegral

/-- The adjoint costate of the unit state `η : 𝟙_ C ⟶ A` is the Haar integral `∫_A`. -/
theorem adjointSection_unit (H : HopfHaarData C) :
    H.adjointSection H.unit = H.haarIntegral := by
  unfold adjointSection
  rw [H.antipode_unit, ← Category.assoc (H.unit ▷ H.obj), H.one_mul,
    ← Category.assoc (λ_ H.obj).inv, Iso.inv_hom_id, Category.id_comp]

end HopfHaarData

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
  antipode_anti_mul := by rw [hβ]; coherence
  antipode_anti_comul := by rw [hβ]; coherence
  antipode_unit := Category.id_comp _
  antipode_counit := Category.id_comp _
  antipode_haarIntegral := Category.id_comp _
  haar_left_invariant := by coherence
  haar_right_invariant := by coherence
  haar_normalisable := by infer_instance

/-- Stage `T0` finite-rank self-dual Frobenius object datum `(A_J, μ_J, λ_J, coev_J)` with left and
right snake identities, requiring zero ground-ring or module structure. -/
structure FrobeniusTruncationObject (C : Type u) [Category.{v} C] [MonoidalCategory C] where
  /-- Truncated object `A_{≤ J}`. -/
  obj : C
  /-- Multiplication `μ_J : A_{≤ J} ⊗ A_{≤ J} ⟶ A_{≤ J}`. -/
  mul : (obj ⊗ obj) ⟶ obj
  /-- Frobenius functional `λ_J : A_{≤ J} ⟶ 𝟙_ C`. -/
  frobeniusForm : obj ⟶ (𝟙_ C)
  /-- Self-duality coevaluation `η̃_J : 𝟙_ C ⟶ A_{≤ J} ⊗ A_{≤ J}`. -/
  coev : (𝟙_ C) ⟶ (obj ⊗ obj)
  /-- Left snake identity `(obj ◁ coev) ≫ α⁻¹ ≫ ((mul ≫ λ_J) ▷ obj) ≫ λ_obj = ρ_obj`. -/
  snake_left :
    (obj ◁ coev) ≫ (α_ obj obj obj).inv ≫ ((mul ≫ frobeniusForm) ▷ obj) ≫ (λ_ obj).hom =
      (ρ_ obj).hom
  /-- Right snake identity `(coev ▷ obj) ≫ α ≫ (obj ◁ (mul ≫ λ_J)) ≫ ρ_obj = λ_obj`. -/
  snake_right :
    (coev ▷ obj) ≫ (α_ obj obj obj).hom ≫ (obj ◁ (mul ≫ frobeniusForm)) ≫ (ρ_ obj).hom =
      (λ_ obj).hom

/-- Evaluation pairing `ev_J := μ_J ≫ λ_J` on a `FrobeniusTruncationObject`. -/
def FrobeniusTruncationObject.ev {C : Type u} [Category.{v} C] [MonoidalCategory C]
    (F : FrobeniusTruncationObject C) : (F.obj ⊗ F.obj) ⟶ (𝟙_ C) :=
  F.mul ≫ F.frobeniusForm

/-- Left categorical trace `coev_J ≫ (f ▷ A_J) ≫ ev_J : 𝟙_ C ⟶ 𝟙_ C` on `A_{≤ J}`. -/
def FrobeniusTruncationObject.leftTrace {C : Type u} [Category.{v} C] [MonoidalCategory C]
    (F : FrobeniusTruncationObject C) (f : F.obj ⟶ F.obj) : (𝟙_ C) ⟶ (𝟙_ C) :=
  F.coev ≫ (f ▷ F.obj) ≫ F.ev

/-- Right categorical trace `coev_J ≫ (A_J ◁ f) ≫ ev_J : 𝟙_ C ⟶ 𝟙_ C` on `A_{≤ J}`. -/
def FrobeniusTruncationObject.rightTrace {C : Type u} [Category.{v} C] [MonoidalCategory C]
    (F : FrobeniusTruncationObject C) (f : F.obj ⟶ F.obj) : (𝟙_ C) ⟶ (𝟙_ C) :=
  F.coev ≫ (F.obj ◁ f) ≫ F.ev

/-- Stage `T0` Peter–Weyl Frobenius truncation `A_{≤ J} ↪ A` of a `HopfHaarData C` object `H`,
exhibiting monomorphic inclusion, untwisted Frobenius trace symmetry on `A_{≤ J}`, and compatibility
with the ambient Haar pairing `H.ev`. -/
structure PeterWeylFrobeniusTruncation {C : Type u} [Category.{v} C] [MonoidalCategory C]
    [BraidedCategory C] (H : HopfHaarData C) where
  /-- Finite-rank Frobenius truncation `A_{≤ J}`. -/
  truncFrob : FrobeniusTruncationObject C
  /-- Inclusion morphism `ι_J : A_{≤ J} ⟶ A`. -/
  incl : truncFrob.obj ⟶ H.obj
  /-- Monomorphicity of `ι_J`. -/
  incl_mono : Mono incl
  /-- Untwisted Frobenius trace symmetry on `A_{≤ J}`. -/
  frobenius_symmetric : ∀ f : truncFrob.obj ⟶ truncFrob.obj,
    truncFrob.leftTrace f = truncFrob.rightTrace f
  /-- Compatibility `(ι_J ⊗ₘ ι_J) ≫ H.ev = ev_J`. -/
  ev_compat : (incl ⊗ₘ incl) ≫ H.ev = truncFrob.ev

/-- Stage `T0` ring-free quantum universe `(C, A, δ)` consisting of a braided monoidal category `C`,
a `HopfHaarData C` object `A`, and a natural frame coaction `δ : 𝟭 C ⟶ A ⊗ -`, carrying zero
ground ring, zero addition, zero module fibre, and zero matrix coordinates. -/
structure RingFreeQuantumUniverse where
  /-- Underlying category of systems and processes. -/
  C : Type u
  [catInst : Category.{v} C]
  [monInst : MonoidalCategory C]
  [braidedInst : @BraidedCategory C catInst monInst]
  /-- Pre-archimedean Hopf–Haar aether object `A ∈ Ob(C)`. -/
  hopfHaar : @HopfHaarData C catInst monInst braidedInst
  /-- Frame coaction `δ : 𝟭 C ⟶ A ⊗ -` (`δ_X : X ⟶ A ⊗ X`, natural in `X`). -/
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
  RingFreeQuantumUniverse.braidedInst

variable (U : RingFreeQuantumUniverse.{u, v})

/-- Component `δ_X : X ⟶ A ⊗ X` of the frame coaction on `X ∈ Ob(C)`. -/
def coactionApp (X : U.C) : X ⟶ (U.hopfHaar.obj ⊗ X) :=
  U.aetherCoaction.app X

/-- Naturality of the frame coaction: `f ≫ δ_Y = δ_X ≫ (A ◁ f)`. -/
theorem coactionApp_naturality {X Y : U.C} (f : X ⟶ Y) :
    f ≫ U.coactionApp Y = U.coactionApp X ≫ (U.hopfHaar.obj ◁ f) :=
  U.aetherCoaction.naturality f

/-- Component `▷_X : A ⊗ X ⟶ X` of the Haar-dual convolution action derived from `δ_X` and
`ev_A = μ ≫ ∫_A` at Stage `T0` (requiring zero coevaluation). -/
def convActionApp (X : U.C) : (U.hopfHaar.obj ⊗ X) ⟶ X :=
  (U.hopfHaar.obj ◁ U.coactionApp X) ≫
    (α_ U.hopfHaar.obj U.hopfHaar.obj X).inv ≫
    (U.hopfHaar.ev ▷ X) ≫
    (λ_ X).hom

/-- Derived naturality `(A ◁ f) ≫ ▷_Y = ▷_X ≫ f` of the Haar-dual convolution action at Stage `T0`. -/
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

/-- Bundled natural transformation `▷ : A ⊗ - ⟶ 𝟭 C` of the Stage `T0` convolution action. -/
def aetherConvAction : MonoidalCategory.tensorLeft U.hopfHaar.obj ⟶ 𝟭 U.C where
  app := U.convActionApp
  naturality _ _ f := U.convActionApp_naturality f

/-- Canonical unit coaction `δ⁰_X := λ_X⁻¹ ≫ (η_A ▷ X) : X ⟶ A ⊗ X` at Stage `T0`. -/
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

/-- Stage `T0` monoidal unit rigidity: every monoidal natural endomorphism `η : G ⟶ G` of a strong
monoidal functor `G` acts as the identity on `G.obj (𝟙_ C)`. -/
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

end QOU.PreTranscription.T0RingFree
