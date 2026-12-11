import Mathlib.CategoryTheory.Monoidal.Category
import Mathlib.CategoryTheory.Monoidal.Preadditive
import Mathlib.CategoryTheory.Monoidal.Linear
import Mathlib.CategoryTheory.Preadditive.Basic
import Mathlib.CategoryTheory.Linear.Basic
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Module.LinearMap.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Abel

/-!
# Pre-Fibre Woronowicz 3D Zero-Drift `q`-Kostant Spinor Lift & Quillen–Bismut Superconnection Square

This module establishes **Package P5 (`qou-5p5s`)** and **Theorem B (the Quillen–Bismut
`ℤ₂`-graded superconnection square)** completely **pre-fibre** (Stages `T0` and `T2`),
using zero `Matrix`, zero `ModuleCat`, zero `[Field]` hypotheses, zero `Real` imports,
zero square roots, and zero classical choice:

1. **Stage `T0` / `T2` Monoidal Coalgebra Left-Invariant Transport & Haar–Frobenius Spinor Retract:**
   - Pure coalgebra left-invariant shift
     `X_φ = (ρ_ A).hom ∘ (𝟙 A ⊗ φ) ∘ Δ : A ⟶ A` in `HopfHaarData C`, proving counit unitality
     `X_ε = 𝟙 A`, Haar projection idempotence `X_h ≫ X_h = X_h`, coassociative convolution
     composition `X_φ ≫ X_ψ = X_{ψ ⋆ φ}`, and `R`-linearity over `[MonoidalLinear R C]`.
   - Internal tensor spinor idempotent `𝟙 A ⊗ Π_{1/2} : A ⊗ A ⟶ A ⊗ A` from two normalized
     orthogonal Haar–Frobenius state/costate pairs `(u_±, v_±)`, together with categorical
     chiral biproduct retract splittings `S = S_+ ⊕ S_-` in any `[Preadditive D]`.

2. **Radical-Free Matrix-Free Woronowicz 3D Zero-Drift `q`-Kostant & `q`-Levi-Civita Algebra:**
   - Over any `[CommRing R] [Ring E] [Algebra R E]`, the 4-parameter Woronowicz–Berger 3D
     first-order operator `bergerDirac3D` satisfies exact off-diagonal drift identities on
     `P D² (1 - P)` and `(1 - P) D² P`.
   - At the zero-drift `q`-Kostant specialization `α_+ = α_- = 1`, `β_+ = -2 q²`, `β_- = 2 q⁻²`,
     both off-diagonal drift blocks vanish identically and `(D_{q,Kostant}^{3D})²` is strictly
     block-diagonal and chiral-even.
   - The `1/2`-free doubled `q`-Levi-Civita operator `2 D_{q,LC}^{3D} = 2 D_{q,Kostant}^{3D} + 1`
     satisfies `(2 D_{q,LC}^{3D} - 1)² = 4 (D_{q,Kostant}^{3D})²`, while the corpus midpoint
     operator satisfies `(2 𝒟_{q,LC})² = 4 q⁻² D₀² + ħ_q² • 1`.
   - At `q = 1`, the doubled classical Kostant Casimir `(1 - μ)² + (n + μ)(n - μ + 2) = (n + 1)²`
     cancels all magnetic weight `μ = 2m` dependence identically in `R` (`n = 2 j_{SU(2)}` the
     polynomial spherical degree on `S³`), factoring the cleared Levi-Civita characteristic
     polynomial into `(Λ_{2LC} - (2n + 3))(Λ_{2LC} + (2n + 1))` with `(2n + 3)² = 4 n(n + 3) + 9`.

3. **Theorem B — Quillen–Bismut `ℤ₂`-Graded Superconnection Square:**
   - For the `q`-deformed Quillen–Bismut superconnection
     `𝔸_q = q⁻¹ • D + (ħ_q * m) • Γ + F_curv` associated to `𝒟_∇ = q⁻¹ ∇ + ħ_q ι_ξ ∇`,
     `𝔸_q²` decomposes exactly into horizontal Laplacian `q⁻² • D²`, vertical Reeb mass square
     `(ħ_q * m)² • 1`, curvature square `F_curv²`, and graded commutator terms `{D, F_curv}`
     and `{Γ, F_curv}`, with the cyclic `ℤ₂`-supertrace `str_τ(X) = τ(Γ X)` annihilating
     `{D, F_curv}` for every curvature operator `F_curv`.
-/

set_option autoImplicit false

namespace QOU.QuantumGroup.Woronowicz3DKostantSpinor

open CategoryTheory MonoidalCategory

/-! ## Section 1: Stage `T0` / `T2` Coalgebra Left-Invariant Transport & Haar–Frobenius Spinor Retract -/

section StageT0CoalgebraAndSpinorRetract

universe v u vD uD

/-- Pre-fibre Stage `T0` coalgebra and normalized bi-invariant Haar state datum on an object `obj`
in a monoidal category `C` (zero fibre functor, zero `ModuleCat`, zero `Matrix`). -/
structure HopfHaarData (C : Type u) [Category.{v} C] [MonoidalCategory C] where
  /-- Underlying coordinate object `A` (modelling `𝒪_q(SU(2))` prior to fibre realization). -/
  obj : C
  /-- Unit morphism `η : 𝟙_ C ⟶ A`. -/
  unit : 𝟙_ C ⟶ obj
  /-- Comultiplication morphism `Δ : A ⟶ A ⊗ A`. -/
  comul : obj ⟶ obj ⊗ obj
  /-- Counit morphism `ε : A ⟶ 𝟙_ C`. -/
  counit : obj ⟶ 𝟙_ C
  /-- Normalized bi-invariant Haar functional `h : A ⟶ 𝟙_ C`. -/
  haar : obj ⟶ 𝟙_ C
  /-- Right counitality `Δ ≫ (A ◁ ε) ≫ ρ_A = 𝟙 A`. -/
  comul_counit_right : comul ≫ (obj ◁ counit) ≫ (ρ_ obj).hom = 𝟙 obj
  /-- Left counitality `Δ ≫ (ε ▷ A) ≫ λ_A = 𝟙 A`. -/
  comul_counit_left : comul ≫ (counit ▷ obj) ≫ (λ_ obj).hom = 𝟙 obj
  /-- Coassociativity `Δ ≫ (A ◁ Δ) = Δ ≫ (Δ ▷ A) ≫ α_{A,A,A}`. -/
  comul_assoc : comul ≫ (obj ◁ comul) = comul ≫ (comul ▷ obj) ≫ (α_ obj obj obj).hom
  /-- Haar normalization `η ≫ h = 𝟙 (𝟙_ C)`. -/
  haar_norm : unit ≫ haar = 𝟙 (𝟙_ C)
  /-- Left Haar invariance `Δ ≫ (A ◁ h) ≫ ρ_A = h ≫ η`. -/
  haar_left_inv : comul ≫ (obj ◁ haar) ≫ (ρ_ obj).hom = haar ≫ unit
  /-- Right Haar invariance `Δ ≫ (h ▷ A) ≫ λ_A = h ≫ η`. -/
  haar_right_inv : comul ≫ (haar ▷ obj) ≫ (λ_ obj).hom = haar ≫ unit

/-- Pure Stage `T0` coalgebra left-invariant shift operator
`X_φ = ρ_A ∘ (id_A ⊗ φ) ∘ Δ : A ⟶ A` associated to a functional `φ : A ⟶ 𝟙_ C`. -/
def leftInvShift {C : Type u} [Category.{v} C] [MonoidalCategory C]
    (H : HopfHaarData C) (φ : H.obj ⟶ 𝟙_ C) : H.obj ⟶ H.obj :=
  H.comul ≫ (H.obj ◁ φ) ≫ (ρ_ H.obj).hom

/-- Convolution product `ψ ⋆ φ = Δ ≫ (ψ ⊗ₘ φ) ≫ ρ_𝟏 : A ⟶ 𝟙_ C` of two functionals on `A`. -/
def convFunctional {C : Type u} [Category.{v} C] [MonoidalCategory C]
    (H : HopfHaarData C) (ψ φ : H.obj ⟶ 𝟙_ C) : H.obj ⟶ 𝟙_ C :=
  H.comul ≫ (ψ ⊗ₘ φ) ≫ (ρ_ (𝟙_ C)).hom

/-- Left-invariant shift by the counit `ε` is the identity endomorphism `𝟙 A`. -/
theorem leftInvShift_counit {C : Type u} [Category.{v} C] [MonoidalCategory C]
    (H : HopfHaarData C) :
    leftInvShift H H.counit = 𝟙 H.obj :=
  H.comul_counit_right

/-- Left-invariant shift by the Haar functional `h` projects onto the invariant unit line `h ≫ η`. -/
theorem leftInvShift_haar {C : Type u} [Category.{v} C] [MonoidalCategory C]
    (H : HopfHaarData C) :
    leftInvShift H H.haar = H.haar ≫ H.unit :=
  H.haar_left_inv

/-- The Haar left-invariant shift `X_h : A ⟶ A` is an idempotent projector at Stage `T0`. -/
theorem leftInvShift_haar_idem {C : Type u} [Category.{v} C] [MonoidalCategory C]
    (H : HopfHaarData C) :
    leftInvShift H H.haar ≫ leftInvShift H H.haar = leftInvShift H H.haar := by
  rw [leftInvShift_haar, Category.assoc, ← Category.assoc H.unit H.haar H.unit,
    H.haar_norm, Category.id_comp]

/-- Stage `T0` coassociative representation law: composing two left-invariant coalgebra shifts
`X_φ ≫ X_ψ` equals the left-invariant shift `X_{ψ ⋆ φ}` by the convolved functional `ψ ⋆ φ`. -/
theorem leftInvShift_comp {C : Type u} [Category.{v} C] [MonoidalCategory C]
    (H : HopfHaarData C) (φ ψ : H.obj ⟶ 𝟙_ C) :
    leftInvShift H φ ≫ leftInvShift H ψ = leftInvShift H (convFunctional H ψ φ) := by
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

/-- Additivity of `leftInvShift` in the functional `φ` over `[MonoidalPreadditive C]`. -/
theorem leftInvShift_add {C : Type u} [Category.{v} C] [Preadditive C]
    [MonoidalCategory C] [MonoidalPreadditive C]
    (H : HopfHaarData C) (φ ψ : H.obj ⟶ 𝟙_ C) :
    leftInvShift H (φ + ψ) = leftInvShift H φ + leftInvShift H ψ := by
  unfold leftInvShift
  rw [MonoidalPreadditive.whiskerLeft_add, Preadditive.add_comp, Preadditive.comp_add]

/-- `R`-linearity of `leftInvShift` in `φ` over `[MonoidalLinear R C]`. -/
theorem leftInvShift_smul {R : Type*} [CommRing R]
    {C : Type u} [Category.{v} C] [Preadditive C] [Linear R C]
    [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear R C]
    (H : HopfHaarData C) (r : R) (φ : H.obj ⟶ 𝟙_ C) :
    leftInvShift H (r • φ) = r • leftInvShift H φ := by
  unfold leftInvShift
  rw [MonoidalLinear.whiskerLeft_smul, Linear.smul_comp, Linear.comp_smul]

/-- Stage `T0` internal spinor tensor idempotent `𝟙 A ⊗ Π_{1/2} = A ◁ πHalf : A ⊗ A ⟶ A ⊗ A`
cutting out the internal spinor object inside `A ⊗ A` without matrices or `ModuleCat`. -/
def internalSpinorIdem {C : Type u} [Category.{v} C] [MonoidalCategory C]
    (A : C) (πHalf : A ⟶ A) : (A ⊗ A) ⟶ (A ⊗ A) :=
  A ◁ πHalf

/-- If `πHalf : A ⟶ A` is idempotent, then `internalSpinorIdem A πHalf` is idempotent on `A ⊗ A`. -/
theorem internalSpinorIdem_idem {C : Type u} [Category.{v} C] [MonoidalCategory C]
    (A : C) (πHalf : A ⟶ A) (hπ : πHalf ≫ πHalf = πHalf) :
    internalSpinorIdem A πHalf ≫ internalSpinorIdem A πHalf = internalSpinorIdem A πHalf := by
  unfold internalSpinorIdem
  rw [← whiskerLeft_comp, hπ]

/-- Every left-factor coordinate endomorphism `f ▷ A` commutes with `internalSpinorIdem A πHalf`. -/
theorem internalSpinorIdem_comm_left {C : Type u} [Category.{v} C] [MonoidalCategory C]
    {A : C} (f πHalf : A ⟶ A) :
    (f ▷ A) ≫ internalSpinorIdem A πHalf = internalSpinorIdem A πHalf ≫ (f ▷ A) := by
  unfold internalSpinorIdem
  exact (whisker_exchange f πHalf).symm

/-- Pre-fibre Stage `T2` Haar–Frobenius rank-2 orthogonal spinor state/costate pair on `A`,
modelling Woronowicz's normalized spin-`1/2` Peter–Weyl columns `(α, γ*)` and their Haar dual
functionals without matrices or fibre evaluation. -/
structure HaarSpinorRankTwoData (C : Type u) [Category.{v} C] [MonoidalCategory C]
    [Preadditive C] (A : C) where
  /-- Positive-chirality spinor state `u_+ : 𝟙_ C ⟶ A`. -/
  uPlus : 𝟙_ C ⟶ A
  /-- Negative-chirality spinor state `u_- : 𝟙_ C ⟶ A`. -/
  uMinus : 𝟙_ C ⟶ A
  /-- Positive-chirality Haar dual functional `v_+ : A ⟶ 𝟙_ C`. -/
  vPlus : A ⟶ 𝟙_ C
  /-- Negative-chirality Haar dual functional `v_- : A ⟶ 𝟙_ C`. -/
  vMinus : A ⟶ 𝟙_ C
  /-- Normalization `u_+ ≫ v_+ = 𝟙 (𝟙_ C)`. -/
  norm_plus : uPlus ≫ vPlus = 𝟙 (𝟙_ C)
  /-- Normalization `u_- ≫ v_- = 𝟙 (𝟙_ C)`. -/
  norm_minus : uMinus ≫ vMinus = 𝟙 (𝟙_ C)
  /-- Mutual Haar orthogonality `u_+ ≫ v_- = 0`. -/
  orth_pm : uPlus ≫ vMinus = 0
  /-- Mutual Haar orthogonality `u_- ≫ v_+ = 0`. -/
  orth_mp : uMinus ≫ vPlus = 0

/-- Rank-1 positive-chirality projector `Π_+ = v_+ ≫ u_+ : A ⟶ A`. -/
def HaarSpinorRankTwoData.projPlus {C : Type u} [Category.{v} C] [MonoidalCategory C]
    [Preadditive C] {A : C} (S : HaarSpinorRankTwoData C A) : A ⟶ A :=
  S.vPlus ≫ S.uPlus

/-- Rank-1 negative-chirality projector `Π_- = v_- ≫ u_- : A ⟶ A`. -/
def HaarSpinorRankTwoData.projMinus {C : Type u} [Category.{v} C] [MonoidalCategory C]
    [Preadditive C] {A : C} (S : HaarSpinorRankTwoData C A) : A ⟶ A :=
  S.vMinus ≫ S.uMinus

/-- Rank-2 spin-`1/2` Haar–Frobenius projector `Π_{1/2} = Π_+ + Π_- : A ⟶ A`. -/
def HaarSpinorRankTwoData.piHalf {C : Type u} [Category.{v} C] [MonoidalCategory C]
    [Preadditive C] {A : C} (S : HaarSpinorRankTwoData C A) : A ⟶ A :=
  S.projPlus + S.projMinus

/-- Idempotence `Π_+ ≫ Π_+ = Π_+`. -/
theorem HaarSpinorRankTwoData.projPlus_idem {C : Type u} [Category.{v} C] [MonoidalCategory C]
    [Preadditive C] {A : C} (S : HaarSpinorRankTwoData C A) :
    S.projPlus ≫ S.projPlus = S.projPlus := by
  unfold projPlus
  rw [Category.assoc, ← Category.assoc S.uPlus S.vPlus S.uPlus, S.norm_plus, Category.id_comp]

/-- Idempotence `Π_- ≫ Π_- = Π_-`. -/
theorem HaarSpinorRankTwoData.projMinus_idem {C : Type u} [Category.{v} C] [MonoidalCategory C]
    [Preadditive C] {A : C} (S : HaarSpinorRankTwoData C A) :
    S.projMinus ≫ S.projMinus = S.projMinus := by
  unfold projMinus
  rw [Category.assoc, ← Category.assoc S.uMinus S.vMinus S.uMinus, S.norm_minus, Category.id_comp]

/-- Orthogonality `Π_+ ≫ Π_- = 0`. -/
theorem HaarSpinorRankTwoData.projPlus_projMinus {C : Type u} [Category.{v} C] [MonoidalCategory C]
    [Preadditive C] {A : C} (S : HaarSpinorRankTwoData C A) :
    S.projPlus ≫ S.projMinus = 0 := by
  unfold projPlus projMinus
  rw [Category.assoc, ← Category.assoc S.uPlus S.vMinus S.uMinus, S.orth_pm,
    Limits.zero_comp, Limits.comp_zero]

/-- Orthogonality `Π_- ≫ Π_+ = 0`. -/
theorem HaarSpinorRankTwoData.projMinus_projPlus {C : Type u} [Category.{v} C] [MonoidalCategory C]
    [Preadditive C] {A : C} (S : HaarSpinorRankTwoData C A) :
    S.projMinus ≫ S.projPlus = 0 := by
  unfold projMinus projPlus
  rw [Category.assoc, ← Category.assoc S.uMinus S.vPlus S.uPlus, S.orth_mp,
    Limits.zero_comp, Limits.comp_zero]

/-- Rank-2 Haar–Frobenius projector `Π_{1/2} = Π_+ + Π_-` is idempotent: `Π_{1/2} ≫ Π_{1/2} = Π_{1/2}`. -/
theorem HaarSpinorRankTwoData.piHalf_idem {C : Type u} [Category.{v} C] [MonoidalCategory C]
    [Preadditive C] {A : C} (S : HaarSpinorRankTwoData C A) :
    S.piHalf ≫ S.piHalf = S.piHalf := by
  unfold piHalf
  simp only [Preadditive.add_comp, Preadditive.comp_add, S.projPlus_idem, S.projMinus_idem,
    S.projPlus_projMinus, S.projMinus_projPlus, add_zero, zero_add]

/-- Consequently `internalSpinorIdem A S.piHalf = A ◁ Π_{1/2}` is an idempotent projector on `A ⊗ A`. -/
theorem HaarSpinorRankTwoData.internalSpinorIdem_piHalf {C : Type u} [Category.{v} C]
    [MonoidalCategory C] [Preadditive C] {A : C} (S : HaarSpinorRankTwoData C A) :
    internalSpinorIdem A S.piHalf ≫ internalSpinorIdem A S.piHalf =
      internalSpinorIdem A S.piHalf :=
  internalSpinorIdem_idem A S.piHalf S.piHalf_idem

/-- Pre-fibre Stage `T2` chiral biproduct retract splitting `S = S_+ ⊕ S_-` in any preadditive
category `D` (`0` `Matrix`, `0` `ModuleCat`). -/
structure SpinorBiproductSplitting (D : Type uD) [Category.{vD} D] [Preadditive D] where
  /-- Total spinor object `S`. -/
  S : D
  /-- Positive-chirality summand `S_+`. -/
  SPlus : D
  /-- Negative-chirality summand `S_-`. -/
  SMinus : D
  /-- Inclusion `i_+ : S_+ ⟶ S`. -/
  iPlus : SPlus ⟶ S
  /-- Projection `p_+ : S ⟶ S_+`. -/
  pPlus : S ⟶ SPlus
  /-- Inclusion `i_- : S_- ⟶ S`. -/
  iMinus : SMinus ⟶ S
  /-- Projection `p_- : S ⟶ S_-`. -/
  pMinus : S ⟶ SMinus
  /-- Retract law `p_+ ≫ i_+ = 𝟙 S_+`? Note: in categorical composition `i_+ ≫ p_+ : S_+ ⟶ S_+`! -/
  id_plus : iPlus ≫ pPlus = 𝟙 SPlus
  /-- Retract law `i_- ≫ p_- = 𝟙 S_-`. -/
  id_minus : iMinus ≫ pMinus = 𝟙 SMinus
  /-- Cross-orthogonality `i_+ ≫ p_- = 0`. -/
  orth_pm : iPlus ≫ pMinus = 0
  /-- Cross-orthogonality `i_- ≫ p_+ = 0`. -/
  orth_mp : iMinus ≫ pPlus = 0
  /-- Completeness `p_+ ≫ i_+ + p_- ≫ i_- = 𝟙 S`. -/
  complete : pPlus ≫ iPlus + pMinus ≫ iMinus = 𝟙 S

/-- Positive-chirality idempotent endomorphism `P = p_+ ≫ i_+ : S ⟶ S` of a biproduct spinor object. -/
def SpinorBiproductSplitting.chiralProj {D : Type uD} [Category.{vD} D] [Preadditive D]
    (B : SpinorBiproductSplitting D) : B.S ⟶ B.S :=
  B.pPlus ≫ B.iPlus

/-- Negative-chirality idempotent endomorphism `Q = p_- ≫ i_- : S ⟶ S`. -/
def SpinorBiproductSplitting.chiralComp {D : Type uD} [Category.{vD} D] [Preadditive D]
    (B : SpinorBiproductSplitting D) : B.S ⟶ B.S :=
  B.pMinus ≫ B.iMinus

/-- Categorical chirality involution `Γ = P - Q : S ⟶ S` on a biproduct spinor object. -/
def SpinorBiproductSplitting.chirality {D : Type uD} [Category.{vD} D] [Preadditive D]
    (B : SpinorBiproductSplitting D) : B.S ⟶ B.S :=
  B.chiralProj - B.chiralComp

/-- Idempotence `P ≫ P = P` in `End_D(S)`. -/
theorem SpinorBiproductSplitting.chiralProj_idem {D : Type uD} [Category.{vD} D] [Preadditive D]
    (B : SpinorBiproductSplitting D) :
    B.chiralProj ≫ B.chiralProj = B.chiralProj := by
  unfold chiralProj
  rw [Category.assoc, ← Category.assoc B.iPlus B.pPlus B.iPlus, B.id_plus, Category.id_comp]

/-- Idempotence `Q ≫ Q = Q` in `End_D(S)`. -/
theorem SpinorBiproductSplitting.chiralComp_idem {D : Type uD} [Category.{vD} D] [Preadditive D]
    (B : SpinorBiproductSplitting D) :
    B.chiralComp ≫ B.chiralComp = B.chiralComp := by
  unfold chiralComp
  rw [Category.assoc, ← Category.assoc B.iMinus B.pMinus B.iMinus, B.id_minus, Category.id_comp]

/-- Categorical involution identity `Γ ≫ Γ = 𝟙 S` in `End_D(S)`. -/
theorem SpinorBiproductSplitting.chirality_sq {D : Type uD} [Category.{vD} D] [Preadditive D]
    (B : SpinorBiproductSplitting D) :
    B.chirality ≫ B.chirality = 𝟙 B.S := by
  have hPQ : B.chiralProj ≫ B.chiralComp = 0 := by
    unfold chiralProj chiralComp
    rw [Category.assoc, ← Category.assoc B.iPlus B.pMinus B.iMinus, B.orth_pm,
      Limits.zero_comp, Limits.comp_zero]
  have hQP : B.chiralComp ≫ B.chiralProj = 0 := by
    unfold chiralComp chiralProj
    rw [Category.assoc, ← Category.assoc B.iMinus B.pPlus B.iPlus, B.orth_mp,
      Limits.zero_comp, Limits.comp_zero]
  unfold chirality
  rw [Preadditive.sub_comp, Preadditive.comp_sub, Preadditive.comp_sub,
    B.chiralProj_idem, B.chiralComp_idem, hPQ, hQP, sub_zero, zero_sub, sub_neg_eq_add]
  exact B.complete

end StageT0CoalgebraAndSpinorRetract

/-! ## Section 2: Radical-Free Matrix-Free Woronowicz 3D Zero-Drift `q`-Kostant & `q`-Levi-Civita Algebra -/

section Woronowicz3DKostantAndLeviCivita

/-- Chirality involution `Γ(P) = P - (1 - P) = 2P - 1` associated to an idempotent `P` in a ring `E`. -/
def chiralityGamma {E : Type*} [Ring E] (P : E) : E :=
  P - (1 - P)

/-- `q`-deformed chirality operator `Γ_t(P) = P - t • (1 - P)` in an `R`-algebra `E`
(pre-fibre matrix-free generalization of `qChirality`). -/
def qChirality {R E : Type*} [CommRing R] [Ring E] [Algebra R E] (P : E) (t : R) : E :=
  P - t • (1 - P)

/-- For any idempotent `P` (`P * P = P`), `chiralityGamma P` squares to `1`. -/
theorem chiralityGamma_sq {E : Type*} [Ring E] {P : E} (hP : P * P = P) :
    chiralityGamma P * chiralityGamma P = 1 := by
  unfold chiralityGamma
  calc
    (P - (1 - P)) * (P - (1 - P))
      = 4 * (P * P) - 4 * P + 1 := by noncomm_ring
    _ = 4 * P - 4 * P + 1 := by rw [hP]
    _ = 1 := by noncomm_ring

/-- Any chiral-off-diagonal operator `D₀` satisfying `P * D₀ + D₀ * P = D₀` anticommutes with
`chiralityGamma P`: `chiralityGamma P * D₀ + D₀ * chiralityGamma P = 0`. -/
theorem chiralityGamma_anticomm {E : Type*} [Ring E] {P D₀ : E}
    (hOff : P * D₀ + D₀ * P = D₀) :
    chiralityGamma P * D₀ + D₀ * chiralityGamma P = 0 := by
  unfold chiralityGamma
  calc
    (P - (1 - P)) * D₀ + D₀ * (P - (1 - P))
      = 2 * (P * D₀ + D₀ * P) - 2 * D₀ := by noncomm_ring
    _ = 2 * D₀ - 2 * D₀ := by rw [hOff]
    _ = 0 := by noncomm_ring

/-- Matrix-free `q`-chirality anticommutator: if `P * D₀ + D₀ * P = D₀`, then
`qChirality P t * D₀ + D₀ * qChirality P t = (1 - t) • D₀`. -/
theorem qChirality_anticomm {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    {P D₀ : E} (t : R) (hOff : P * D₀ + D₀ * P = D₀) :
    qChirality P t * D₀ + D₀ * qChirality P t = (1 - t) • D₀ := by
  unfold qChirality
  have hSum : (D₀ - P * D₀) + (D₀ - D₀ * P) = D₀ := by
    calc
      (D₀ - P * D₀) + (D₀ - D₀ * P) = (D₀ + D₀) - (P * D₀ + D₀ * P) := by abel
      _ = (D₀ + D₀) - D₀ := by rw [hOff]
      _ = D₀ := by abel
  calc
    (P - t • (1 - P)) * D₀ + D₀ * (P - t • (1 - P))
      = (P * D₀ + D₀ * P) - (t • (D₀ - P * D₀) + t • (D₀ - D₀ * P)) := by
          simp only [sub_mul, mul_sub, one_mul, mul_one,
            Algebra.smul_mul_assoc, Algebra.mul_smul_comm]
          abel
    _ = D₀ - t • ((D₀ - P * D₀) + (D₀ - D₀ * P)) := by rw [hOff, ← smul_add]
    _ = D₀ - t • D₀ := by rw [hSum]
    _ = (1 - t) • D₀ := by rw [sub_smul, one_smul]

/-- Matrix-free `q`-chirality square: for `P * P = P`, `(qChirality P t)² = P + t² • (1 - P)`. -/
theorem qChirality_sq {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    {P : E} (t : R) (hP : P * P = P) :
    (qChirality P t) ^ 2 = P + (t ^ 2) • (1 - P) := by
  unfold qChirality
  have hQP : (1 - P) * P = 0 := by
    calc (1 - P) * P = P - P * P := by noncomm_ring
    _ = 0 := by rw [hP]; abel
  have hPQ : P * (1 - P) = 0 := by
    calc P * (1 - P) = P - P * P := by noncomm_ring
    _ = 0 := by rw [hP]; abel
  have hQ2 : (1 - P) * (1 - P) = 1 - P := by
    calc (1 - P) * (1 - P) = 1 - 2 * P + P * P := by noncomm_ring
    _ = 1 - P := by rw [hP]; noncomm_ring
  generalize hQ : (1 - P) = Q at hQP hPQ hQ2 ⊢
  rw [pow_two]
  simp only [sub_mul, mul_sub, Algebra.smul_mul_assoc, Algebra.mul_smul_comm, smul_neg, smul_smul,
    hP, hPQ, hQP, hQ2, smul_zero, sub_zero, zero_sub, sub_neg_eq_add, pow_two]

/-- Doubled corpus midpoint Dirac operator `2 𝒟_{q,LC} = (2 q⁻¹) • D₀ + ħ_q • Γ(P)` in any
`R`-algebra `E` (fraction-free, `0` `Matrix`). -/
def doubledCorpusDirac {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (P : E) (qinv hbar : R) (D₀ : E) : E :=
  (2 * qinv) • D₀ + hbar • chiralityGamma P

/-- **Corpus Midpoint Square Identity (`0` `Matrix`):** for any idempotent `P` (`P * P = P`)
and chiral-off-diagonal `D₀` (`P * D₀ + D₀ * P = D₀`),
`(2 𝒟_{q,LC})² = (4 * q⁻¹²) • D₀² + ħ_q² • 1`. -/
theorem doubledCorpusDirac_sq {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    {P D₀ : E} (qinv hbar : R) (hP : P * P = P) (hOff : P * D₀ + D₀ * P = D₀) :
    (doubledCorpusDirac P qinv hbar D₀) ^ 2 =
      (4 * qinv ^ 2) • (D₀ ^ 2) + (hbar ^ 2) • (1 : E) := by
  unfold doubledCorpusDirac
  have hG2 : chiralityGamma P * chiralityGamma P = 1 := chiralityGamma_sq hP
  have hAnti : D₀ * chiralityGamma P + chiralityGamma P * D₀ = 0 := by
    rw [add_comm]; exact chiralityGamma_anticomm hOff
  have hmul : hbar * (2 * qinv) = 2 * qinv * hbar := by ring
  have h4 : 2 * qinv * (2 * qinv) = 4 * (qinv * qinv) := by ring
  simp only [pow_two, mul_add, add_mul, Algebra.smul_mul_assoc, Algebra.mul_smul_comm,
    smul_add, smul_smul, hG2, hmul, h4]
  calc
    _ = (4 * (qinv * qinv)) • (D₀ * D₀) +
          (2 * qinv * hbar) • (D₀ * chiralityGamma P + chiralityGamma P * D₀) +
          (hbar * hbar) • (1 : E) := by
          simp only [smul_add]; abel
    _ = (4 * (qinv * qinv)) • (D₀ * D₀) + (hbar * hbar) • (1 : E) := by
          rw [hAnti, smul_zero, add_zero]

/-- Pre-fibre Stage `T2` algebraic datum for Woronowicz's 3D `4D_+`-projected spinor calculus
on `𝒪_q(SU(2))` inside an arbitrary `R`-algebra `E` (`0` `Matrix`, `0` `ModuleCat`):
- `P` is the positive-chirality spinor projector (`P² = P`), `1 - P` the negative-chirality complement;
- `q2, qi2 ∈ R` satisfy `q2 * qi2 = 1` (representing `q²` and `q⁻²`, so `q⁻⁴ = qi2²` with zero half-powers);
- `d0` is the vertical Jackson Reeb operator `∂₀` commuting with `P`;
- `dPlus : S_- → S_+` (`P * dPlus = dPlus`, `dPlus * (1 - P) = dPlus`) and
  `dMinus : S_+ → S_-` (`(1 - P) * dMinus = dMinus`, `dMinus * P = dMinus`) are the horizontal
  raising/lowering operators obeying Woronowicz's 3D `q`-commutation laws
  `∂₀ D_+ - q⁻⁴ D_+ ∂₀ = q⁻² D_+` and `D_- ∂₀ - q⁻⁴ ∂₀ D_- = q⁻² D_-`. -/
structure Woronowicz3DSpinorData (R E : Type*) [CommRing R] [Ring E] [Algebra R E] where
  /-- Positive-chirality projector `P ∈ E`. -/
  P : E
  /-- Idempotence `P * P = P`. -/
  idem_P : P * P = P
  /-- Squared deformation parameter `q² ∈ R`. -/
  q2 : R
  /-- Inverse squared deformation parameter `q⁻² ∈ R`. -/
  qi2 : R
  /-- Invertibility witness `q² * q⁻² = 1`. -/
  q2_mul_qi2 : q2 * qi2 = 1
  /-- Vertical Jackson Reeb derivation `∂₀ ∈ E`. -/
  d0 : E
  /-- Horizontal chiral raising operator `D_+ ∈ E`. -/
  dPlus : E
  /-- Horizontal chiral lowering operator `D_- ∈ E`. -/
  dMinus : E
  /-- Vertical Reeb operator preserves chiral blocks: `P * ∂₀ = ∂₀ * P`. -/
  comm_P_d0 : P * d0 = d0 * P
  /-- Left chiral target of `D_+`: `P * D_+ = D_+`. -/
  P_dPlus : P * dPlus = dPlus
  /-- Right chiral source of `D_+`: `D_+ * (1 - P) = D_+`. -/
  dPlus_Q : dPlus * (1 - P) = dPlus
  /-- Left chiral target of `D_-`: `(1 - P) * D_- = D_-`. -/
  Q_dMinus : (1 - P) * dMinus = dMinus
  /-- Right chiral source of `D_-`: `D_- * P = D_-`. -/
  dMinus_P : dMinus * P = dMinus
  /-- Woronowicz 3D raising `q`-commutation law: `∂₀ D_+ - q⁻⁴ D_+ ∂₀ = q⁻² D_+`. -/
  qcomm_d0_dPlus : d0 * dPlus - (qi2 ^ 2) • (dPlus * d0) = qi2 • dPlus
  /-- Woronowicz 3D lowering `q`-commutation law: `D_- ∂₀ - q⁻⁴ ∂₀ D_- = q⁻² D_-`. -/
  qcomm_dMinus_d0 : dMinus * d0 - (qi2 ^ 2) • (d0 * dMinus) = qi2 • dMinus

/-- Orthogonality `P * (1 - P) = 0`. -/
theorem Woronowicz3DSpinorData.projP_mul_Q {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (W : Woronowicz3DSpinorData R E) : W.P * (1 - W.P) = 0 := by
  calc W.P * (1 - W.P) = W.P - W.P * W.P := by noncomm_ring
  _ = 0 := by rw [W.idem_P]; abel

/-- Orthogonality `(1 - P) * P = 0`. -/
theorem Woronowicz3DSpinorData.projQ_mul_P {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (W : Woronowicz3DSpinorData R E) : (1 - W.P) * W.P = 0 := by
  calc (1 - W.P) * W.P = W.P - W.P * W.P := by noncomm_ring
  _ = 0 := by rw [W.idem_P]; abel

/-- Idempotence `(1 - P) * (1 - P) = 1 - P`. -/
theorem Woronowicz3DSpinorData.idem_Q {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (W : Woronowicz3DSpinorData R E) : (1 - W.P) * (1 - W.P) = 1 - W.P := by
  calc (1 - W.P) * (1 - W.P) = 1 - 2 * W.P + W.P * W.P := by noncomm_ring
  _ = 1 - W.P := by rw [W.idem_P]; noncomm_ring

/-- `1 - P` commutes with `d0`. -/
theorem Woronowicz3DSpinorData.comm_Q_d0 {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (W : Woronowicz3DSpinorData R E) : (1 - W.P) * W.d0 = W.d0 * (1 - W.P) := by
  calc (1 - W.P) * W.d0 = W.d0 - W.P * W.d0 := by noncomm_ring
  _ = W.d0 - W.d0 * W.P := by rw [W.comm_P_d0]
  _ = W.d0 * (1 - W.P) := by noncomm_ring

/-- Vanishing `(1 - P) * D_+ = 0`. -/
theorem Woronowicz3DSpinorData.projQ_dPlus {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (W : Woronowicz3DSpinorData R E) : (1 - W.P) * W.dPlus = 0 := by
  rw [← W.P_dPlus, ← mul_assoc, W.projQ_mul_P, zero_mul]

/-- Vanishing `D_+ * P = 0`. -/
theorem Woronowicz3DSpinorData.dPlus_P {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (W : Woronowicz3DSpinorData R E) : W.dPlus * W.P = 0 := by
  rw [← W.dPlus_Q, mul_assoc, W.projQ_mul_P, mul_zero]

/-- Vanishing `P * D_- = 0`. -/
theorem Woronowicz3DSpinorData.projP_dMinus {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (W : Woronowicz3DSpinorData R E) : W.P * W.dMinus = 0 := by
  rw [← W.Q_dMinus, ← mul_assoc, W.projP_mul_Q, zero_mul]

/-- Vanishing `D_- * (1 - P) = 0`. -/
theorem Woronowicz3DSpinorData.dMinus_Q {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (W : Woronowicz3DSpinorData R E) : W.dMinus * (1 - W.P) = 0 := by
  rw [← W.dMinus_P, mul_assoc, W.projP_mul_Q, mul_zero]

/-- Nilpotence `D_+ * D_+ = 0`. -/
theorem Woronowicz3DSpinorData.dPlus_sq {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (W : Woronowicz3DSpinorData R E) : W.dPlus * W.dPlus = 0 := by
  calc W.dPlus * W.dPlus = W.dPlus * (W.P * W.dPlus) := by rw [W.P_dPlus]
  _ = (W.dPlus * W.P) * W.dPlus := by rw [mul_assoc]
  _ = 0 := by rw [W.dPlus_P, zero_mul]

/-- Nilpotence `D_- * D_- = 0`. -/
theorem Woronowicz3DSpinorData.dMinus_sq {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (W : Woronowicz3DSpinorData R E) : W.dMinus * W.dMinus = 0 := by
  calc W.dMinus * W.dMinus = (W.dMinus * W.P) * W.dMinus := by rw [W.dMinus_P]
  _ = W.dMinus * (W.P * W.dMinus) := by rw [mul_assoc]
  _ = 0 := by rw [W.projP_dMinus, mul_zero]

/-- Rewritten raising `q`-commutation law `∂₀ * D_+ = q⁻² • D_+ + q⁻⁴ • (D_+ * ∂₀)`. -/
theorem Woronowicz3DSpinorData.d0_dPlus_eq {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (W : Woronowicz3DSpinorData R E) :
    W.d0 * W.dPlus = W.qi2 • W.dPlus + (W.qi2 ^ 2) • (W.dPlus * W.d0) := by
  calc
    W.d0 * W.dPlus = (W.d0 * W.dPlus - (W.qi2 ^ 2) • (W.dPlus * W.d0)) +
        (W.qi2 ^ 2) • (W.dPlus * W.d0) := by abel
    _ = W.qi2 • W.dPlus + (W.qi2 ^ 2) • (W.dPlus * W.d0) := by rw [W.qcomm_d0_dPlus]

/-- Rewritten lowering `q`-commutation law `D_- * ∂₀ = q⁻² • D_- + q⁻⁴ • (∂₀ * D_-)`. -/
theorem Woronowicz3DSpinorData.dMinus_d0_eq {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (W : Woronowicz3DSpinorData R E) :
    W.dMinus * W.d0 = W.qi2 • W.dMinus + (W.qi2 ^ 2) • (W.d0 * W.dMinus) := by
  calc
    W.dMinus * W.d0 = (W.dMinus * W.d0 - (W.qi2 ^ 2) • (W.d0 * W.dMinus)) +
        (W.qi2 ^ 2) • (W.d0 * W.dMinus) := by abel
    _ = W.qi2 • W.dMinus + (W.qi2 ^ 2) • (W.d0 * W.dMinus) := by rw [W.qcomm_dMinus_d0]

/-- 4-parameter Woronowicz–Berger 3D first-order Dirac family in `E`:
`D_q^{3D}(α_+, α_-, β_+, β_-) = (α_+ + β_+ ∂₀) P + (α_- + β_- ∂₀) (1 - P) + D_+ + D_-`. -/
def bergerDirac3D {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (W : Woronowicz3DSpinorData R E) (aPlus aMinus bPlus bMinus : R) : E :=
  (aPlus • (1 : E) + bPlus • W.d0) * W.P +
    (aMinus • (1 : E) + bMinus • W.d0) * (1 - W.P) + W.dPlus + W.dMinus

private theorem add_mul_add_four {E : Type*} [Ring E] (x y z w : E) :
    (x + y) * (z + w) = x * z + x * w + y * z + y * w := by
  noncomm_ring

private theorem bergerDirac3D_left_P {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (W : Woronowicz3DSpinorData R E) (aPlus aMinus bPlus bMinus : R) :
    W.P * bergerDirac3D W aPlus aMinus bPlus bMinus =
      (aPlus • (1 : E) + bPlus • W.d0) * W.P + W.dPlus := by
  unfold bergerDirac3D
  have hAplus : W.P * ((aPlus • (1 : E) + bPlus • W.d0) * W.P) =
      (aPlus • (1 : E) + bPlus • W.d0) * W.P := by
    simp only [mul_add, add_mul, Algebra.smul_mul_assoc, Algebra.mul_smul_comm,
      one_mul, ← mul_assoc, W.comm_P_d0]
    rw [mul_assoc W.d0 W.P W.P, W.idem_P]
  have hAminus : W.P * ((aMinus • (1 : E) + bMinus • W.d0) * (1 - W.P)) = 0 := by
    simp only [mul_add, add_mul, Algebra.smul_mul_assoc, Algebra.mul_smul_comm,
      one_mul, ← mul_assoc, W.comm_P_d0]
    rw [mul_assoc W.d0 W.P (1 - W.P), W.projP_mul_Q, mul_zero, smul_zero, smul_zero, add_zero]
  calc
    W.P * (((aPlus • (1 : E) + bPlus • W.d0) * W.P +
        (aMinus • (1 : E) + bMinus • W.d0) * (1 - W.P)) + W.dPlus + W.dMinus)
      = W.P * ((aPlus • (1 : E) + bPlus • W.d0) * W.P) +
          W.P * ((aMinus • (1 : E) + bMinus • W.d0) * (1 - W.P)) +
          W.P * W.dPlus + W.P * W.dMinus := by noncomm_ring
    _ = (aPlus • (1 : E) + bPlus • W.d0) * W.P + W.dPlus := by
          rw [hAplus, hAminus, W.P_dPlus, W.projP_dMinus, add_zero, add_zero]

private theorem bergerDirac3D_right_P {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (W : Woronowicz3DSpinorData R E) (aPlus aMinus bPlus bMinus : R) :
    bergerDirac3D W aPlus aMinus bPlus bMinus * W.P =
      (aPlus • (1 : E) + bPlus • W.d0) * W.P + W.dMinus := by
  unfold bergerDirac3D
  calc
    (((aPlus • (1 : E) + bPlus • W.d0) * W.P +
        (aMinus • (1 : E) + bMinus • W.d0) * (1 - W.P)) + W.dPlus + W.dMinus) * W.P
      = (aPlus • (1 : E) + bPlus • W.d0) * (W.P * W.P) +
          (aMinus • (1 : E) + bMinus • W.d0) * ((1 - W.P) * W.P) +
          W.dPlus * W.P + W.dMinus * W.P := by noncomm_ring
    _ = (aPlus • (1 : E) + bPlus • W.d0) * W.P + W.dMinus := by
          rw [W.idem_P, W.projQ_mul_P, W.dPlus_P, W.dMinus_P, mul_zero, add_zero, add_zero]

private theorem bergerDirac3D_left_Q {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (W : Woronowicz3DSpinorData R E) (aPlus aMinus bPlus bMinus : R) :
    (1 - W.P) * bergerDirac3D W aPlus aMinus bPlus bMinus =
      (aMinus • (1 : E) + bMinus • W.d0) * (1 - W.P) + W.dMinus := by
  unfold bergerDirac3D
  have hAplus : (1 - W.P) * ((aPlus • (1 : E) + bPlus • W.d0) * W.P) = 0 := by
    simp only [mul_add, add_mul, Algebra.smul_mul_assoc, Algebra.mul_smul_comm,
      one_mul, ← mul_assoc, W.comm_Q_d0]
    rw [mul_assoc W.d0 (1 - W.P) W.P, W.projQ_mul_P, mul_zero, smul_zero, smul_zero, add_zero]
  have hAminus : (1 - W.P) * ((aMinus • (1 : E) + bMinus • W.d0) * (1 - W.P)) =
      (aMinus • (1 : E) + bMinus • W.d0) * (1 - W.P) := by
    simp only [mul_add, add_mul, Algebra.smul_mul_assoc, Algebra.mul_smul_comm,
      one_mul, ← mul_assoc, W.comm_Q_d0]
    rw [mul_assoc W.d0 (1 - W.P) (1 - W.P), W.idem_Q]
  calc
    (1 - W.P) * (((aPlus • (1 : E) + bPlus • W.d0) * W.P +
        (aMinus • (1 : E) + bMinus • W.d0) * (1 - W.P)) + W.dPlus + W.dMinus)
      = (1 - W.P) * ((aPlus • (1 : E) + bPlus • W.d0) * W.P) +
          (1 - W.P) * ((aMinus • (1 : E) + bMinus • W.d0) * (1 - W.P)) +
          (1 - W.P) * W.dPlus + (1 - W.P) * W.dMinus := by noncomm_ring
    _ = (aMinus • (1 : E) + bMinus • W.d0) * (1 - W.P) + W.dMinus := by
          rw [hAplus, hAminus, W.projQ_dPlus, W.Q_dMinus, zero_add, add_zero]

private theorem bergerDirac3D_right_Q {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (W : Woronowicz3DSpinorData R E) (aPlus aMinus bPlus bMinus : R) :
    bergerDirac3D W aPlus aMinus bPlus bMinus * (1 - W.P) =
      (aMinus • (1 : E) + bMinus • W.d0) * (1 - W.P) + W.dPlus := by
  unfold bergerDirac3D
  calc
    (((aPlus • (1 : E) + bPlus • W.d0) * W.P +
        (aMinus • (1 : E) + bMinus • W.d0) * (1 - W.P)) + W.dPlus + W.dMinus) * (1 - W.P)
      = (aPlus • (1 : E) + bPlus • W.d0) * (W.P * (1 - W.P)) +
          (aMinus • (1 : E) + bMinus • W.d0) * ((1 - W.P) * (1 - W.P)) +
          W.dPlus * (1 - W.P) + W.dMinus * (1 - W.P) := by noncomm_ring
    _ = (aMinus • (1 : E) + bMinus • W.d0) * (1 - W.P) + W.dPlus := by
          rw [W.projP_mul_Q, W.idem_Q, W.dPlus_Q, W.dMinus_Q, mul_zero, zero_add, add_zero]

/-- **Universal Matrix-Free Off-Diagonal Drift Law (Upper Block `P D² (1 - P)`):**
For the 4-parameter Woronowicz 3D Dirac family `D = bergerDirac3D W α_+ α_- β_+ β_-`,
`P * D² * (1 - P) = (α_+ + α_- + q⁻² β_+) • D_+ + (q⁻⁴ β_+ + β_-) • (D_+ * ∂₀)`. -/
theorem bergerDirac3D_sq_offDiag_upper {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (W : Woronowicz3DSpinorData R E) (aPlus aMinus bPlus bMinus : R) :
    W.P * (bergerDirac3D W aPlus aMinus bPlus bMinus) ^ 2 * (1 - W.P) =
      (aPlus + aMinus + W.qi2 * bPlus) • W.dPlus +
        (W.qi2 ^ 2 * bPlus + bMinus) • (W.dPlus * W.d0) := by
  have hFact : W.P * (bergerDirac3D W aPlus aMinus bPlus bMinus) ^ 2 * (1 - W.P) =
      (W.P * bergerDirac3D W aPlus aMinus bPlus bMinus) *
        (bergerDirac3D W aPlus aMinus bPlus bMinus * (1 - W.P)) := by
    rw [pow_two]; noncomm_ring
  rw [hFact, bergerDirac3D_left_P, bergerDirac3D_right_Q]
  have hAA : ((aPlus • (1 : E) + bPlus • W.d0) * W.P) *
      ((aMinus • (1 : E) + bMinus • W.d0) * (1 - W.P)) = 0 := by
    have hcomm : W.P * (aMinus • (1 : E) + bMinus • W.d0) =
        (aMinus • (1 : E) + bMinus • W.d0) * W.P := by
      simp only [mul_add, add_mul, Algebra.mul_smul_comm, Algebra.smul_mul_assoc,
        mul_one, one_mul, W.comm_P_d0]
    calc
      ((aPlus • (1 : E) + bPlus • W.d0) * W.P) *
          ((aMinus • (1 : E) + bMinus • W.d0) * (1 - W.P))
        = (aPlus • (1 : E) + bPlus • W.d0) *
            ((W.P * (aMinus • (1 : E) + bMinus • W.d0)) * (1 - W.P)) := by noncomm_ring
      _ = (aPlus • (1 : E) + bPlus • W.d0) *
            ((aMinus • (1 : E) + bMinus • W.d0) * (W.P * (1 - W.P))) := by
            rw [hcomm]; noncomm_ring
      _ = 0 := by rw [W.projP_mul_Q, mul_zero, mul_zero]
  have hAD : ((aPlus • (1 : E) + bPlus • W.d0) * W.P) * W.dPlus =
      (aPlus + W.qi2 * bPlus) • W.dPlus + (W.qi2 ^ 2 * bPlus) • (W.dPlus * W.d0) := by
    calc
      ((aPlus • (1 : E) + bPlus • W.d0) * W.P) * W.dPlus
        = (aPlus • (1 : E) + bPlus • W.d0) * (W.P * W.dPlus) := by rw [mul_assoc]
      _ = aPlus • W.dPlus + bPlus • (W.d0 * W.dPlus) := by
            rw [W.P_dPlus]
            simp only [add_mul, Algebra.smul_mul_assoc, one_mul]
      _ = aPlus • W.dPlus + bPlus • (W.qi2 • W.dPlus + (W.qi2 ^ 2) • (W.dPlus * W.d0)) := by
            rw [W.d0_dPlus_eq]
      _ = (aPlus + W.qi2 * bPlus) • W.dPlus + (W.qi2 ^ 2 * bPlus) • (W.dPlus * W.d0) := by
            simp only [smul_add, smul_smul, add_smul]
            have hc1 : bPlus * W.qi2 = W.qi2 * bPlus := mul_comm _ _
            have hc2 : bPlus * W.qi2 ^ 2 = W.qi2 ^ 2 * bPlus := mul_comm _ _
            rw [hc1, hc2, add_assoc]
  have hDA : W.dPlus * ((aMinus • (1 : E) + bMinus • W.d0) * (1 - W.P)) =
      aMinus • W.dPlus + bMinus • (W.dPlus * W.d0) := by
    calc
      W.dPlus * ((aMinus • (1 : E) + bMinus • W.d0) * (1 - W.P))
        = aMinus • (W.dPlus * (1 - W.P)) + bMinus • (W.dPlus * (W.d0 * (1 - W.P))) := by
            simp only [add_mul, mul_add, Algebra.smul_mul_assoc, Algebra.mul_smul_comm, one_mul]
      _ = aMinus • W.dPlus + bMinus • (W.dPlus * W.d0) := by
            rw [← W.comm_Q_d0, ← mul_assoc, W.dPlus_Q]
  calc
    ((aPlus • (1 : E) + bPlus • W.d0) * W.P + W.dPlus) *
        ((aMinus • (1 : E) + bMinus • W.d0) * (1 - W.P) + W.dPlus)
      = ((aPlus • (1 : E) + bPlus • W.d0) * W.P) *
          ((aMinus • (1 : E) + bMinus • W.d0) * (1 - W.P)) +
        ((aPlus • (1 : E) + bPlus • W.d0) * W.P) * W.dPlus +
        W.dPlus * ((aMinus • (1 : E) + bMinus • W.d0) * (1 - W.P)) +
        W.dPlus * W.dPlus := by rw [add_mul_add_four]
    _ = ((aPlus + W.qi2 * bPlus) • W.dPlus + (W.qi2 ^ 2 * bPlus) • (W.dPlus * W.d0)) +
          (aMinus • W.dPlus + bMinus • (W.dPlus * W.d0)) := by
          rw [hAA, hAD, hDA, W.dPlus_sq, zero_add, add_zero]
    _ = (aPlus + aMinus + W.qi2 * bPlus) • W.dPlus +
          (W.qi2 ^ 2 * bPlus + bMinus) • (W.dPlus * W.d0) := by
          simp only [add_smul]
          abel

/-- **Universal Matrix-Free Off-Diagonal Drift Law (Lower Block `(1 - P) D² P`):**
`(1 - P) * D² * P = (α_+ + α_- + q⁻² β_+) • D_- + (q⁻⁴ β_+ + β_-) • (∂₀ * D_-)`. -/
theorem bergerDirac3D_sq_offDiag_lower {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (W : Woronowicz3DSpinorData R E) (aPlus aMinus bPlus bMinus : R) :
    (1 - W.P) * (bergerDirac3D W aPlus aMinus bPlus bMinus) ^ 2 * W.P =
      (aPlus + aMinus + W.qi2 * bPlus) • W.dMinus +
        (W.qi2 ^ 2 * bPlus + bMinus) • (W.d0 * W.dMinus) := by
  have hFact : (1 - W.P) * (bergerDirac3D W aPlus aMinus bPlus bMinus) ^ 2 * W.P =
      ((1 - W.P) * bergerDirac3D W aPlus aMinus bPlus bMinus) *
        (bergerDirac3D W aPlus aMinus bPlus bMinus * W.P) := by
    rw [pow_two]; noncomm_ring
  rw [hFact, bergerDirac3D_left_Q, bergerDirac3D_right_P]
  have hAA : ((aMinus • (1 : E) + bMinus • W.d0) * (1 - W.P)) *
      ((aPlus • (1 : E) + bPlus • W.d0) * W.P) = 0 := by
    have hcomm : (1 - W.P) * (aPlus • (1 : E) + bPlus • W.d0) =
        (aPlus • (1 : E) + bPlus • W.d0) * (1 - W.P) := by
      simp only [mul_add, add_mul, Algebra.mul_smul_comm, Algebra.smul_mul_assoc,
        mul_one, one_mul, W.comm_Q_d0]
    calc
      ((aMinus • (1 : E) + bMinus • W.d0) * (1 - W.P)) *
          ((aPlus • (1 : E) + bPlus • W.d0) * W.P)
        = (aMinus • (1 : E) + bMinus • W.d0) *
            (((1 - W.P) * (aPlus • (1 : E) + bPlus • W.d0)) * W.P) := by noncomm_ring
      _ = (aMinus • (1 : E) + bMinus • W.d0) *
            ((aPlus • (1 : E) + bPlus • W.d0) * ((1 - W.P) * W.P)) := by
            rw [hcomm]; noncomm_ring
      _ = 0 := by rw [W.projQ_mul_P, mul_zero, mul_zero]
  have hAD : ((aMinus • (1 : E) + bMinus • W.d0) * (1 - W.P)) * W.dMinus =
      aMinus • W.dMinus + bMinus • (W.d0 * W.dMinus) := by
    calc
      ((aMinus • (1 : E) + bMinus • W.d0) * (1 - W.P)) * W.dMinus
        = (aMinus • (1 : E) + bMinus • W.d0) * ((1 - W.P) * W.dMinus) := by rw [mul_assoc]
      _ = aMinus • W.dMinus + bMinus • (W.d0 * W.dMinus) := by
            rw [W.Q_dMinus]
            simp only [add_mul, Algebra.smul_mul_assoc, one_mul]
  have hDA : W.dMinus * ((aPlus • (1 : E) + bPlus • W.d0) * W.P) =
      (aPlus + W.qi2 * bPlus) • W.dMinus + (W.qi2 ^ 2 * bPlus) • (W.d0 * W.dMinus) := by
    calc
      W.dMinus * ((aPlus • (1 : E) + bPlus • W.d0) * W.P)
        = aPlus • (W.dMinus * W.P) + bPlus • ((W.dMinus * W.d0) * W.P) := by
            simp only [add_mul, mul_add, Algebra.smul_mul_assoc, Algebra.mul_smul_comm,
              one_mul, mul_assoc]
      _ = aPlus • W.dMinus +
            bPlus • ((W.qi2 • W.dMinus + (W.qi2 ^ 2) • (W.d0 * W.dMinus)) * W.P) := by
            rw [W.dMinus_P, W.dMinus_d0_eq]
      _ = aPlus • W.dMinus +
            bPlus • (W.qi2 • W.dMinus + (W.qi2 ^ 2) • (W.d0 * W.dMinus)) := by
            simp only [add_mul, Algebra.smul_mul_assoc, mul_assoc, W.dMinus_P]
      _ = (aPlus + W.qi2 * bPlus) • W.dMinus + (W.qi2 ^ 2 * bPlus) • (W.d0 * W.dMinus) := by
            simp only [smul_add, smul_smul, add_smul]
            have hc1 : bPlus * W.qi2 = W.qi2 * bPlus := mul_comm _ _
            have hc2 : bPlus * W.qi2 ^ 2 = W.qi2 ^ 2 * bPlus := mul_comm _ _
            rw [hc1, hc2, add_assoc]
  calc
    ((aMinus • (1 : E) + bMinus • W.d0) * (1 - W.P) + W.dMinus) *
        ((aPlus • (1 : E) + bPlus • W.d0) * W.P + W.dMinus)
      = ((aMinus • (1 : E) + bMinus • W.d0) * (1 - W.P)) *
          ((aPlus • (1 : E) + bPlus • W.d0) * W.P) +
        ((aMinus • (1 : E) + bMinus • W.d0) * (1 - W.P)) * W.dMinus +
        W.dMinus * ((aPlus • (1 : E) + bPlus • W.d0) * W.P) +
        W.dMinus * W.dMinus := by rw [add_mul_add_four]
    _ = (aMinus • W.dMinus + bMinus • (W.d0 * W.dMinus)) +
          ((aPlus + W.qi2 * bPlus) • W.dMinus + (W.qi2 ^ 2 * bPlus) • (W.d0 * W.dMinus)) := by
          rw [hAA, hAD, hDA, W.dMinus_sq, zero_add, add_zero]
    _ = (aPlus + aMinus + W.qi2 * bPlus) • W.dMinus +
          (W.qi2 ^ 2 * bPlus + bMinus) • (W.d0 * W.dMinus) := by
          simp only [add_smul]
          abel

private theorem bergerDirac3D_sq_diag_upper {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (W : Woronowicz3DSpinorData R E) (aPlus aMinus bPlus bMinus : R) :
    W.P * (bergerDirac3D W aPlus aMinus bPlus bMinus) ^ 2 * W.P =
      (aPlus • (1 : E) + bPlus • W.d0) ^ 2 * W.P + W.dPlus * W.dMinus := by
  have hFact : W.P * (bergerDirac3D W aPlus aMinus bPlus bMinus) ^ 2 * W.P =
      (W.P * bergerDirac3D W aPlus aMinus bPlus bMinus) *
        (bergerDirac3D W aPlus aMinus bPlus bMinus * W.P) := by
    rw [pow_two]; noncomm_ring
  rw [hFact, bergerDirac3D_left_P, bergerDirac3D_right_P]
  have hcomm : W.P * (aPlus • (1 : E) + bPlus • W.d0) =
      (aPlus • (1 : E) + bPlus • W.d0) * W.P := by
    simp only [mul_add, add_mul, Algebra.mul_smul_comm, Algebra.smul_mul_assoc,
      mul_one, one_mul, W.comm_P_d0]
  have hAA : ((aPlus • (1 : E) + bPlus • W.d0) * W.P) *
      ((aPlus • (1 : E) + bPlus • W.d0) * W.P) =
      (aPlus • (1 : E) + bPlus • W.d0) ^ 2 * W.P := by
    calc
      ((aPlus • (1 : E) + bPlus • W.d0) * W.P) * ((aPlus • (1 : E) + bPlus • W.d0) * W.P)
        = (aPlus • (1 : E) + bPlus • W.d0) *
            ((W.P * (aPlus • (1 : E) + bPlus • W.d0)) * W.P) := by noncomm_ring
      _ = (aPlus • (1 : E) + bPlus • W.d0) *
            ((aPlus • (1 : E) + bPlus • W.d0) * (W.P * W.P)) := by
            rw [hcomm]; noncomm_ring
      _ = (aPlus • (1 : E) + bPlus • W.d0) ^ 2 * W.P := by
            rw [W.idem_P, pow_two]; noncomm_ring
  have hAD : ((aPlus • (1 : E) + bPlus • W.d0) * W.P) * W.dMinus = 0 := by
    rw [mul_assoc, W.projP_dMinus, mul_zero]
  have hDA : W.dPlus * ((aPlus • (1 : E) + bPlus • W.d0) * W.P) = 0 := by
    calc
      W.dPlus * ((aPlus • (1 : E) + bPlus • W.d0) * W.P)
        = W.dPlus * (W.P * (aPlus • (1 : E) + bPlus • W.d0)) := by rw [hcomm]
      _ = (W.dPlus * W.P) * (aPlus • (1 : E) + bPlus • W.d0) := by rw [mul_assoc]
      _ = 0 := by rw [W.dPlus_P, zero_mul]
  calc
    ((aPlus • (1 : E) + bPlus • W.d0) * W.P + W.dPlus) *
        ((aPlus • (1 : E) + bPlus • W.d0) * W.P + W.dMinus)
      = ((aPlus • (1 : E) + bPlus • W.d0) * W.P) *
          ((aPlus • (1 : E) + bPlus • W.d0) * W.P) +
        ((aPlus • (1 : E) + bPlus • W.d0) * W.P) * W.dMinus +
        W.dPlus * ((aPlus • (1 : E) + bPlus • W.d0) * W.P) +
        W.dPlus * W.dMinus := by rw [add_mul_add_four]
    _ = (aPlus • (1 : E) + bPlus • W.d0) ^ 2 * W.P + W.dPlus * W.dMinus := by
          rw [hAA, hAD, hDA, add_zero, add_zero]

private theorem bergerDirac3D_sq_diag_lower {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (W : Woronowicz3DSpinorData R E) (aPlus aMinus bPlus bMinus : R) :
    (1 - W.P) * (bergerDirac3D W aPlus aMinus bPlus bMinus) ^ 2 * (1 - W.P) =
      (aMinus • (1 : E) + bMinus • W.d0) ^ 2 * (1 - W.P) + W.dMinus * W.dPlus := by
  have hFact : (1 - W.P) * (bergerDirac3D W aPlus aMinus bPlus bMinus) ^ 2 * (1 - W.P) =
      ((1 - W.P) * bergerDirac3D W aPlus aMinus bPlus bMinus) *
        (bergerDirac3D W aPlus aMinus bPlus bMinus * (1 - W.P)) := by
    rw [pow_two]; noncomm_ring
  rw [hFact, bergerDirac3D_left_Q, bergerDirac3D_right_Q]
  have hcomm : (1 - W.P) * (aMinus • (1 : E) + bMinus • W.d0) =
      (aMinus • (1 : E) + bMinus • W.d0) * (1 - W.P) := by
    simp only [mul_add, add_mul, Algebra.mul_smul_comm, Algebra.smul_mul_assoc,
      mul_one, one_mul, W.comm_Q_d0]
  have hAA : ((aMinus • (1 : E) + bMinus • W.d0) * (1 - W.P)) *
      ((aMinus • (1 : E) + bMinus • W.d0) * (1 - W.P)) =
      (aMinus • (1 : E) + bMinus • W.d0) ^ 2 * (1 - W.P) := by
    calc
      ((aMinus • (1 : E) + bMinus • W.d0) * (1 - W.P)) *
          ((aMinus • (1 : E) + bMinus • W.d0) * (1 - W.P))
        = (aMinus • (1 : E) + bMinus • W.d0) *
            (((1 - W.P) * (aMinus • (1 : E) + bMinus • W.d0)) * (1 - W.P)) := by noncomm_ring
      _ = (aMinus • (1 : E) + bMinus • W.d0) *
            ((aMinus • (1 : E) + bMinus • W.d0) * ((1 - W.P) * (1 - W.P))) := by
            rw [hcomm]; noncomm_ring
      _ = (aMinus • (1 : E) + bMinus • W.d0) ^ 2 * (1 - W.P) := by
            rw [W.idem_Q, pow_two]; noncomm_ring
  have hAD : ((aMinus • (1 : E) + bMinus • W.d0) * (1 - W.P)) * W.dPlus = 0 := by
    rw [mul_assoc, W.projQ_dPlus, mul_zero]
  have hDA : W.dMinus * ((aMinus • (1 : E) + bMinus • W.d0) * (1 - W.P)) = 0 := by
    calc
      W.dMinus * ((aMinus • (1 : E) + bMinus • W.d0) * (1 - W.P))
        = W.dMinus * ((1 - W.P) * (aMinus • (1 : E) + bMinus • W.d0)) := by rw [hcomm]
      _ = (W.dMinus * (1 - W.P)) * (aMinus • (1 : E) + bMinus • W.d0) := by rw [mul_assoc]
      _ = 0 := by rw [W.dMinus_Q, zero_mul]
  calc
    ((aMinus • (1 : E) + bMinus • W.d0) * (1 - W.P) + W.dMinus) *
        ((aMinus • (1 : E) + bMinus • W.d0) * (1 - W.P) + W.dPlus)
      = ((aMinus • (1 : E) + bMinus • W.d0) * (1 - W.P)) *
          ((aMinus • (1 : E) + bMinus • W.d0) * (1 - W.P)) +
        ((aMinus • (1 : E) + bMinus • W.d0) * (1 - W.P)) * W.dPlus +
        W.dMinus * ((aMinus • (1 : E) + bMinus • W.d0) * (1 - W.P)) +
        W.dMinus * W.dPlus := by rw [add_mul_add_four]
    _ = (aMinus • (1 : E) + bMinus • W.d0) ^ 2 * (1 - W.P) + W.dMinus * W.dPlus := by
          rw [hAA, hAD, hDA, add_zero, add_zero]

/-- **Woronowicz 3D Zero-Drift `q`-Kostant Cubic Dirac Operator** (`α_+ = α_- = 1`,
`β_+ = -2 q²`, `β_- = 2 q⁻²`), formulated matrix-free in any `R`-algebra `E`. -/
def qKostantDirac3D {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (W : Woronowicz3DSpinorData R E) : E :=
  bergerDirac3D W 1 1 (-2 * W.q2) (2 * W.qi2)

/-- Zero-drift vanishing of the upper chiral off-diagonal block `P * (D_{q,Kostant}^{3D})² * (1 - P) = 0`. -/
theorem qKostantDirac3D_sq_offDiag_upper {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (W : Woronowicz3DSpinorData R E) :
    W.P * (qKostantDirac3D W) ^ 2 * (1 - W.P) = 0 := by
  unfold qKostantDirac3D
  rw [bergerDirac3D_sq_offDiag_upper]
  have hc1 : (1 : R) + 1 + W.qi2 * (-2 * W.q2) = 0 := by
    linear_combination -2 * W.q2_mul_qi2
  have hc2 : W.qi2 ^ 2 * (-2 * W.q2) + 2 * W.qi2 = 0 := by
    linear_combination -2 * W.qi2 * W.q2_mul_qi2
  rw [hc1, hc2, zero_smul, zero_smul, add_zero]

/-- Zero-drift vanishing of the lower chiral off-diagonal block `(1 - P) * (D_{q,Kostant}^{3D})² * P = 0`. -/
theorem qKostantDirac3D_sq_offDiag_lower {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (W : Woronowicz3DSpinorData R E) :
    (1 - W.P) * (qKostantDirac3D W) ^ 2 * W.P = 0 := by
  unfold qKostantDirac3D
  rw [bergerDirac3D_sq_offDiag_lower]
  have hc1 : (1 : R) + 1 + W.qi2 * (-2 * W.q2) = 0 := by
    linear_combination -2 * W.q2_mul_qi2
  have hc2 : W.qi2 ^ 2 * (-2 * W.q2) + 2 * W.qi2 = 0 := by
    linear_combination -2 * W.qi2 * W.q2_mul_qi2
  rw [hc1, hc2, zero_smul, zero_smul, add_zero]

/-- **Strict Block-Diagonal Square Theorem for `D_{q,Kostant}^{3D}`:**
`(D_{q,Kostant}^{3D})² = ((1 - (2 q²) • ∂₀)² * P + D_+ D_-) + ((1 + (2 q⁻²) • ∂₀)² * (1 - P) + D_- D_+)`,
with zero first-order `D_+ ∂₀` or `∂₀ D_-` drift terms. -/
theorem qKostantDirac3D_sq_blockDiag {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (W : Woronowicz3DSpinorData R E) :
    (qKostantDirac3D W) ^ 2 =
      (((1 : E) - (2 * W.q2) • W.d0) ^ 2 * W.P + W.dPlus * W.dMinus) +
        (((1 : E) + (2 * W.qi2) • W.d0) ^ 2 * (1 - W.P) + W.dMinus * W.dPlus) := by
  have hDecomp : (qKostantDirac3D W) ^ 2 =
      W.P * (qKostantDirac3D W) ^ 2 * W.P +
        W.P * (qKostantDirac3D W) ^ 2 * (1 - W.P) +
        (1 - W.P) * (qKostantDirac3D W) ^ 2 * W.P +
        (1 - W.P) * (qKostantDirac3D W) ^ 2 * (1 - W.P) := by
    generalize (qKostantDirac3D W) ^ 2 = X
    calc
      X = (W.P + (1 - W.P)) * X * (W.P + (1 - W.P)) := by noncomm_ring
      _ = W.P * X * W.P + W.P * X * (1 - W.P) +
            (1 - W.P) * X * W.P + (1 - W.P) * X * (1 - W.P) := by noncomm_ring
  rw [hDecomp, qKostantDirac3D_sq_offDiag_upper, qKostantDirac3D_sq_offDiag_lower,
    add_zero, add_zero]
  unfold qKostantDirac3D
  rw [bergerDirac3D_sq_diag_upper, bergerDirac3D_sq_diag_lower]
  have h1 : (1 : R) • (1 : E) + (-2 * W.q2) • W.d0 = (1 : E) - (2 * W.q2) • W.d0 := by
    have hn : (-2 * W.q2) = -(2 * W.q2) := by ring
    rw [one_smul, hn, neg_smul, sub_eq_add_neg]
  have h2 : (1 : R) • (1 : E) + (2 * W.qi2) • W.d0 = (1 : E) + (2 * W.qi2) • W.d0 := by
    rw [one_smul]
  rw [h1, h2]

/-- `(D_{q,Kostant}^{3D})²` is strictly chiral-even: it commutes with the projector `P`. -/
theorem qKostantDirac3D_sq_comm_P {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (W : Woronowicz3DSpinorData R E) :
    W.P * (qKostantDirac3D W) ^ 2 = (qKostantDirac3D W) ^ 2 * W.P := by
  let X := (qKostantDirac3D W) ^ 2
  calc
    W.P * X = W.P * X * (W.P + (1 - W.P)) := by noncomm_ring
    _ = W.P * X * W.P + W.P * X * (1 - W.P) := by noncomm_ring
    _ = W.P * X * W.P + (1 - W.P) * X * W.P := by
          rw [qKostantDirac3D_sq_offDiag_upper, qKostantDirac3D_sq_offDiag_lower]
    _ = (W.P + (1 - W.P)) * X * W.P := by noncomm_ring
    _ = X * W.P := by noncomm_ring

/-- Fraction-free (`1/2`-free) doubled `q`-Levi-Civita 3D Dirac operator
`2 D_{q,LC}^{3D} = 2 • D_{q,Kostant}^{3D} + 1` in `E`. -/
def twoQLeviCivitaDirac3D {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (W : Woronowicz3DSpinorData R E) : E :=
  (2 : R) • qKostantDirac3D W + 1

/-- Radical-free shift identity `(2 D_{q,LC}^{3D} - 1)² = 4 • (D_{q,Kostant}^{3D})²`. -/
theorem twoQLeviCivitaDirac3D_sub_one_sq {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (W : Woronowicz3DSpinorData R E) :
    (twoQLeviCivitaDirac3D W - 1) ^ 2 = (4 : R) • (qKostantDirac3D W) ^ 2 := by
  unfold twoQLeviCivitaDirac3D
  have hsub : (2 : R) • qKostantDirac3D W + 1 - 1 = (2 : R) • qKostantDirac3D W := by abel
  rw [hsub, pow_two, pow_two, Algebra.smul_mul_assoc, Algebra.mul_smul_comm, smul_smul]
  norm_num

/-- Expanded square `(2 D_{q,LC}^{3D})² = 4 • (D_{q,Kostant}^{3D})² + 4 • D_{q,Kostant}^{3D} + 1`. -/
theorem twoQLeviCivitaDirac3D_sq {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (W : Woronowicz3DSpinorData R E) :
    (twoQLeviCivitaDirac3D W) ^ 2 =
      (4 : R) • (qKostantDirac3D W) ^ 2 + (4 : R) • qKostantDirac3D W + 1 := by
  unfold twoQLeviCivitaDirac3D
  simp only [pow_two, mul_add, add_mul, one_mul, mul_one, Algebra.smul_mul_assoc,
    Algebra.mul_smul_comm, smul_add, smul_smul]
  have h22 : (2 : R) * 2 = 4 := by norm_num
  have hadd : (2 : R) • qKostantDirac3D W + (2 : R) • qKostantDirac3D W =
      (4 : R) • qKostantDirac3D W := by
    rw [← add_smul]; norm_num
  rw [h22]
  calc
    (4 : R) • (qKostantDirac3D W * qKostantDirac3D W) + (2 : R) • qKostantDirac3D W +
        ((2 : R) • qKostantDirac3D W + 1)
      = (4 : R) • (qKostantDirac3D W * qKostantDirac3D W) +
          ((2 : R) • qKostantDirac3D W + (2 : R) • qKostantDirac3D W) + 1 := by abel
    _ = (4 : R) • (qKostantDirac3D W * qKostantDirac3D W) +
          (4 : R) • qKostantDirac3D W + 1 := by rw [hadd]

/-- **Radical-Free Squared Casimir Eigenvalue Bridge:** on any subalgebra or mode quotient where
`(D_{q,Kostant}^{3D})² = Λ • 1`, the doubled `q`-Levi-Civita operator satisfies the quadratic
polynomial equation `(2 D_{q,LC}^{3D} - 1)² = (4 * Λ) • 1` with zero square roots. -/
theorem twoQLeviCivitaDirac3D_casimir_sq {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (W : Woronowicz3DSpinorData R E) (Λ : R)
    (hCas : (qKostantDirac3D W) ^ 2 = Λ • (1 : E)) :
    (twoQLeviCivitaDirac3D W - 1) ^ 2 = (4 * Λ) • (1 : E) := by
  rw [twoQLeviCivitaDirac3D_sub_one_sq, hCas, smul_smul]

/-- Classical `q = 1` Kostant squared Casimir polynomial in doubled spin variables
`n = 2 j_{SU(2)}` (the integer polynomial spherical degree on `S³`) and `μ = 2 m_{SU(2)}`
over `[CommRing R]` (requiring zero `1/2` even for half-integer `SU(2)` spins):
`(1 - μ)² + (n + μ)(n - μ + 2)`. -/
def classicalKostantCasimirDoubled {R : Type*} [CommRing R] (n μ : R) : R :=
  (1 - μ) ^ 2 + (n + μ) * (n - μ + 2)

/-- **Exact Classical `q = 1` Magnetic `m`-Cancellation:**
for every spherical degree `n = 2 j_{SU(2)}` and magnetic weight `μ = 2 m_{SU(2)}` in `[CommRing R]`,
`classicalKostantCasimirDoubled n μ = (n + 1)²` — all `μ`-dependence cancels identically. -/
theorem classicalKostantCasimirDoubled_eq_sq {R : Type*} [CommRing R] (n μ : R) :
    classicalKostantCasimirDoubled n μ = (n + 1) ^ 2 := by
  unfold classicalKostantCasimirDoubled
  ring

/-- **Exact Classical Round-`S³` Dirac Offset Factorization (Zero Square Roots, Zero Fitted Parameters):**
at `q = 1`, the cleared doubled `q`-Levi-Civita characteristic polynomial
`(Λ_{2LC} - 1)² - 4 * classicalKostantCasimirDoubled n μ` factors over `[CommRing R]` into
`(Λ_{2LC} - (2n + 3)) * (Λ_{2LC} + (2n + 1))`, recovering the positive round-`S³` eigenvalue branch
`2 λ_{LC,+} = 2n + 3` (`λ_{LC,+} = n + 3/2` in Bär's spherical-degree convention `n = 2 j_{SU(2)}`)
and the negative branch `2 λ_{LC,-} = -(2n + 1)` (`λ_{LC,-} = -(n + 1/2)`). -/
theorem classicalRoundS3LeviCivita_charpoly_factor {R : Type*} [CommRing R] (Λ2LC n μ : R) :
    (Λ2LC - 1) ^ 2 - 4 * classicalKostantCasimirDoubled n μ =
      (Λ2LC - (2 * n + 3)) * (Λ2LC + (2 * n + 1)) := by
  rw [classicalKostantCasimirDoubled_eq_sq]
  ring

/-- Cleared square of the classical round-`S³` Dirac offset `(n + 3/2)²`:
`(2n + 3)² = 4 * n * (n + 3) + 9` over any `[CommRing R]`. -/
theorem classicalRoundS3Offset_cleared_sq {R : Type*} [CommRing R] (n : R) :
    (2 * n + 3) ^ 2 = 4 * n * (n + 3) + 9 := by
  ring

/-- Podleś internal spinor chiral vertical eigenvalue on `S_+` (`m = +1/2`, cleared by `q² + 1`):
if `(q² + 1) * δ_+ = 1`, then `(q² + 1) * (1 - 2 * q² * δ_+) = -(q² - 1)` (vanishing at `q = 1`). -/
theorem podles_internal_chiral_mass_plus {R : Type*} [CommRing R] {q2 d0Plus : R}
    (hPlus : (q2 + 1) * d0Plus = 1) :
    (q2 + 1) * (1 - 2 * q2 * d0Plus) = -(q2 - 1) := by
  linear_combination -2 * q2 * hPlus

/-- Podleś internal spinor chiral vertical eigenvalue on `S_-` (`m = -1/2`, cleared by `q² + 1`):
if `q² * q⁻² = 1` and `(q² + 1) * δ_- = -q²`, then `(q² + 1) * (1 + 2 * q⁻² * δ_-) = q² - 1`. -/
theorem podles_internal_chiral_mass_minus {R : Type*} [CommRing R] {q2 qi2 d0Minus : R}
    (hq : q2 * qi2 = 1) (hMinus : (q2 + 1) * d0Minus = -q2) :
    (q2 + 1) * (1 + 2 * qi2 * d0Minus) = q2 - 1 := by
  linear_combination 2 * qi2 * hMinus - 2 * hq

/-- Beggs–Majid fraction-free `q`-Levi-Civita lift quadratic form
`bmQuad q a b g m = a * g² + b * (q + 1) * g * m + q * m²` over `[CommRing R]`. -/
def bmQuad {R : Type*} [CommRing R] (q a b g m : R) : R :=
  a * g ^ 2 + b * (q + 1) * g * m + q * m ^ 2

/-- Classical `q = 1` Beggs–Majid quadratic identity `bmQuad 1 1 1 g m = (g + m)²`. -/
theorem bmQuad_one {R : Type*} [CommRing R] (g m : R) :
    bmQuad 1 1 1 g m = (g + m) ^ 2 := by
  unfold bmQuad
  ring

/-- Half-shifted Beggs–Majid quadratic identity (`1/2`-free cleared form):
`2 * bmQuad q 2 1 g m = (2g + m)(2g + q m) + q m²`. -/
theorem bmQuad_qhalf {R : Type*} [CommRing R] (q g m : R) :
    2 * bmQuad q 2 1 g m = (2 * g + m) * (2 * g + q * m) + q * m ^ 2 := by
  unfold bmQuad
  ring

end Woronowicz3DKostantAndLeviCivita

/-! ## Section 3: Theorem B — Quillen–Bismut `ℤ₂`-Graded Superconnection Square -/

section QuillenBismutSuperconnection

/-- Predicate that `Γ ∈ E` is a `ℤ₂`-grading involution (`Γ * Γ = 1`). -/
def IsZ2Grading {E : Type*} [Ring E] (Γ : E) : Prop :=
  Γ * Γ = 1

/-- Predicate that `X ∈ E` is `Γ`-odd (`Γ * X + X * Γ = 0`). -/
def IsGammaOdd {E : Type*} [Ring E] (Γ X : E) : Prop :=
  Γ * X + X * Γ = 0

/-- Predicate that `X ∈ E` is `Γ`-even (`Γ * X = X * Γ`). -/
def IsGammaEven {E : Type*} [Ring E] (Γ X : E) : Prop :=
  Γ * X = X * Γ

/-- Anticommutator `{X, Y} = X * Y + Y * X` in a ring `E`. -/
def anticomm {E : Type*} [Ring E] (X Y : E) : E :=
  X * Y + Y * X

/-- `q`-deformed Quillen–Bismut `ℤ₂`-graded superconnection
`𝔸_q = q⁻¹ • D + (ħ_q * m) • Γ + F_curv` for the categorical Dirac operator
`𝒟_∇ = q⁻¹ ∇ + ħ_q ι_ξ ∇` inside any `R`-algebra `E`. -/
def superconnectionAq {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (qinv hbar m : R) (D Γ Fcurv : E) : E :=
  qinv • D + (hbar * m) • Γ + Fcurv

/-- **Raw Superconnection Square Identity (`Γ² = 1`, prior to parity specialization):**
`𝔸_q²` decomposes into horizontal square `q⁻² • D²`, vertical Reeb mass square `(ħ_q * m)² • 1`,
curvature square `F_curv²`, and the three anticommutators `{D, Γ}`, `{D, F_curv}`, `{Γ, F_curv}`. -/
theorem quillen_bismut_superconnection_sq_raw {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (qinv hbar m : R) (D Γ Fcurv : E) (hΓ : IsZ2Grading Γ) :
    (superconnectionAq qinv hbar m D Γ Fcurv) ^ 2 =
      (qinv ^ 2) • (D ^ 2) + ((hbar * m) ^ 2) • (1 : E) + Fcurv ^ 2 +
        (qinv * (hbar * m)) • anticomm D Γ +
        qinv • anticomm D Fcurv +
        (hbar * m) • anticomm Γ Fcurv := by
  unfold superconnectionAq anticomm IsZ2Grading at *
  simp only [pow_two, mul_add, add_mul, Algebra.smul_mul_assoc, Algebra.mul_smul_comm,
    smul_add, smul_smul, hΓ]
  have hhm : (hbar * m) * qinv = qinv * (hbar * m) := mul_comm _ _
  rw [hhm]
  abel

/-- **Theorem B (General Bismut–Lichnerowicz Superconnection Square):**
for a `ℤ₂`-grading `Γ` (`Γ² = 1`) and `Γ`-odd horizontal Dirac operator `D` (`Γ D + D Γ = 0`),
the cross-anticommutator `{D, Γ}` vanishes identically and
`𝔸_q² = q⁻² • D² + (ħ_q * m)² • 1 + F_curv² + q⁻¹ • {D, F_curv} + (ħ_q * m) • {Γ, F_curv}`. -/
theorem quillen_bismut_superconnection_sq_general {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (qinv hbar m : R) (D Γ Fcurv : E)
    (hΓ : IsZ2Grading Γ) (hD : IsGammaOdd Γ D) :
    (superconnectionAq qinv hbar m D Γ Fcurv) ^ 2 =
      (qinv ^ 2) • (D ^ 2) + ((hbar * m) ^ 2) • (1 : E) + Fcurv ^ 2 +
        qinv • anticomm D Fcurv + (hbar * m) • anticomm Γ Fcurv := by
  rw [quillen_bismut_superconnection_sq_raw qinv hbar m D Γ Fcurv hΓ]
  have hDG : anticomm D Γ = 0 := by
    unfold anticomm IsGammaOdd at *
    rw [add_comm]
    exact hD
  rw [hDG, smul_zero, add_zero]

/-- **Odd-Curvature Bismut–Lichnerowicz Superconnection Square:**
when `F_curv` is also `Γ`-odd (`Γ F_curv + F_curv Γ = 0`), all cross-terms with the Reeb mass
`(ħ_q * m) • Γ` vanish identically, giving
`𝔸_q² = q⁻² • D² + (ħ_q * m)² • 1 + q⁻¹ • {D, F_curv} + F_curv²`. -/
theorem quillen_bismut_superconnection_sq_odd {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (qinv hbar m : R) (D Γ Fcurv : E)
    (hΓ : IsZ2Grading Γ) (hD : IsGammaOdd Γ D) (hF : IsGammaOdd Γ Fcurv) :
    (superconnectionAq qinv hbar m D Γ Fcurv) ^ 2 =
      (qinv ^ 2) • (D ^ 2) + ((hbar * m) ^ 2) • (1 : E) +
        qinv • anticomm D Fcurv + Fcurv ^ 2 := by
  rw [quillen_bismut_superconnection_sq_general qinv hbar m D Γ Fcurv hΓ hD]
  have hGF : anticomm Γ Fcurv = 0 := hF
  rw [hGF, smul_zero, add_zero]
  abel

/-- Product of two `Γ`-odd operators is `Γ`-even. -/
theorem isGammaEven_mul_of_odd {E : Type*} [Ring E] {Γ X Y : E}
    (hX : IsGammaOdd Γ X) (hY : IsGammaOdd Γ Y) :
    IsGammaEven Γ (X * Y) := by
  unfold IsGammaOdd IsGammaEven at *
  have hX' : Γ * X = -(X * Γ) := eq_neg_of_add_eq_zero_left hX
  have hY' : Γ * Y = -(Y * Γ) := eq_neg_of_add_eq_zero_left hY
  calc
    Γ * (X * Y) = (Γ * X) * Y := by rw [mul_assoc]
    _ = -(X * (Γ * Y)) := by rw [hX']; noncomm_ring
    _ = -(X * -(Y * Γ)) := by rw [hY']
    _ = (X * Y) * Γ := by noncomm_ring

/-- When `D` and `F_curv` are `Γ`-odd and `Γ² = 1`, the superconnection square `𝔸_q²` is strictly
`Γ`-even (`Γ * 𝔸_q² = 𝔸_q² * Γ`). -/
theorem superconnectionAq_sq_isGammaEven {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (qinv hbar m : R) (D Γ Fcurv : E)
    (hΓ : IsZ2Grading Γ) (hD : IsGammaOdd Γ D) (hF : IsGammaOdd Γ Fcurv) :
    IsGammaEven Γ ((superconnectionAq qinv hbar m D Γ Fcurv) ^ 2) := by
  rw [quillen_bismut_superconnection_sq_odd qinv hbar m D Γ Fcurv hΓ hD hF]
  unfold IsGammaEven anticomm
  have hD2 : Γ * (D ^ 2) = (D ^ 2) * Γ := by
    simpa only [pow_two, IsGammaEven] using isGammaEven_mul_of_odd hD hD
  have hF2 : Γ * (Fcurv ^ 2) = (Fcurv ^ 2) * Γ := by
    simpa only [pow_two, IsGammaEven] using isGammaEven_mul_of_odd hF hF
  have hDF : Γ * (D * Fcurv) = (D * Fcurv) * Γ := isGammaEven_mul_of_odd hD hF
  have hFD : Γ * (Fcurv * D) = (Fcurv * D) * Γ := isGammaEven_mul_of_odd hF hD
  simp only [mul_add, add_mul, Algebra.mul_smul_comm, Algebra.smul_mul_assoc,
    mul_one, one_mul, hD2, hF2, hDF, hFD]

/-- `ℤ₂`-graded supertrace `str_τ(Γ, X) = τ(Γ * X)` associated to an `R`-linear trace `τ : E →ₗ[R] R`. -/
def supertrace {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (τ : E →ₗ[R] R) (Γ X : E) : R :=
  τ (Γ * X)

/-- **Universal Supertrace Anticommutator Vanishing (`[quillen1985]`, `[bismut-zhang1992]`):**
if `τ : E →ₗ[R] R` is cyclic (`∀ a b, τ (a * b) = τ (b * a)`) and `X` is `Γ`-odd
(`Γ * X + X * Γ = 0`), then `supertrace τ Γ {X, Y} = 0` for **every** `Y ∈ E` (regardless of
`Y`'s parity and valid in arbitrary characteristic). -/
theorem supertrace_anticomm_odd_eq_zero {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (τ : E →ₗ[R] R) (hCyc : ∀ a b : E, τ (a * b) = τ (b * a))
    {Γ X : E} (hX : IsGammaOdd Γ X) (Y : E) :
    supertrace τ Γ (anticomm X Y) = 0 := by
  unfold supertrace anticomm
  have hGX : Γ * X = -(X * Γ) := eq_neg_of_add_eq_zero_left hX
  have h1 : Γ * (X * Y + Y * X) = -(X * (Γ * Y)) + Γ * Y * X := by
    calc
      Γ * (X * Y + Y * X) = (Γ * X) * Y + Γ * Y * X := by noncomm_ring
      _ = -(X * (Γ * Y)) + Γ * Y * X := by rw [hGX]; noncomm_ring
  rw [h1, map_add, map_neg, hCyc X (Γ * Y)]
  have hAssoc : (Γ * Y) * X = Γ * Y * X := rfl
  abel

/-- Consequently, in the odd-curvature Quillen–Bismut superconnection square, any cyclic supertrace
eliminates the first-order curvature anticommutator `q⁻¹ • {D, F_curv}` identically:
`str_τ(𝔸_q²) = q⁻² * str_τ(D²) + (ħ_q * m)² * τ(Γ) + str_τ(F_curv²)`. -/
theorem supertrace_superconnectionAq_sq_odd {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (τ : E →ₗ[R] R) (hCyc : ∀ a b : E, τ (a * b) = τ (b * a))
    (qinv hbar m : R) (D Γ Fcurv : E)
    (hΓ : IsZ2Grading Γ) (hD : IsGammaOdd Γ D) (hF : IsGammaOdd Γ Fcurv) :
    supertrace τ Γ ((superconnectionAq qinv hbar m D Γ Fcurv) ^ 2) =
      qinv ^ 2 * supertrace τ Γ (D ^ 2) +
        (hbar * m) ^ 2 * τ Γ +
        supertrace τ Γ (Fcurv ^ 2) := by
  have hZero := supertrace_anticomm_odd_eq_zero τ hCyc hD Fcurv
  unfold supertrace at hZero ⊢
  rw [quillen_bismut_superconnection_sq_odd qinv hbar m D Γ Fcurv hΓ hD hF]
  simp only [mul_add, Algebra.mul_smul_comm, mul_one, map_add, map_smul, smul_eq_mul, hZero,
    mul_zero, add_zero]

end QuillenBismutSuperconnection

/-! ## Section 4: Concrete Laurent Torus-Character `ℤ → R` Instantiation & Bundled Master Theorem -/

section LaurentTorusCharacterAndMaster

/-- Integer-power evaluation `u^m` on `m ∈ ℤ` for an invertible pair `(u, u_inv)` in a commutative
ring `R` (modelling Laurent torus character modes `z^m ∈ R[z, z⁻¹]` with `0` `[Field]` and `0` `Matrix`). -/
def intPowUnit {R : Type*} [CommRing R] (u uInv : R) : ℤ → R
  | Int.ofNat k => u ^ k
  | Int.negSucc k => uInv ^ (k + 1)

/-- Pointwise invertibility `intPowUnit u uInv m * intPowUnit uInv u m = 1` whenever `u * uInv = 1`. -/
theorem intPowUnit_mul_inv {R : Type*} [CommRing R] {u uInv : R} (hu : u * uInv = 1) (m : ℤ) :
    intPowUnit u uInv m * intPowUnit uInv u m = 1 := by
  cases m with
  | ofNat k =>
      simp only [intPowUnit, ← mul_pow, hu, one_pow]
  | negSucc k =>
      simp only [intPowUnit, ← mul_pow, mul_comm uInv u, hu, one_pow]

/-- At `u = 1`, `intPowUnit 1 1 m = 1` for all `m ∈ ℤ`. -/
theorem intPowUnit_one {R : Type*} [CommRing R] (m : ℤ) :
    intPowUnit (1 : R) 1 m = 1 := by
  cases m <;> simp [intPowUnit]

/-- Concrete Laurent torus-character Jackson Reeb shift `(1 - R_{q⁻²})(f)(m) = (1 - q⁻²ᵐ) * f(m)`
acting on `ℤ`-graded character modes `f : ℤ → R` (representing `R[z, z⁻¹]`). -/
def laurentTorusReebDiff {R : Type*} [CommRing R] (q2 qi2 : R) (f : ℤ → R) : ℤ → R :=
  fun m => (1 - intPowUnit qi2 q2 m) * f m

/-- The Laurent torus Reeb operator annihilates the Podleś base (`m = 0`) character mode identically,
and vanishes across all `m ∈ ℤ` in the classical `q² = 1` limit. -/
theorem laurentTorusReebDiff_base_and_classical {R : Type*} [CommRing R]
    (q2 qi2 : R) (f : ℤ → R) :
    laurentTorusReebDiff q2 qi2 f 0 = 0 ∧
      (∀ m : ℤ, laurentTorusReebDiff 1 1 f m = 0) := by
  refine ⟨?_, ?_⟩
  · simp [laurentTorusReebDiff, intPowUnit]
  · intro m
    simp [laurentTorusReebDiff, intPowUnit_one]

/-- **Master Theorem (`qou-5p5s` — Pre-Fibre Woronowicz 3D `q`-Kostant Spinor Lift & Quillen–Bismut
Superconnection Square):**
Bundles in one pre-fibre statement (`0` `Matrix`, `0` `ModuleCat`, `0` `[Field]`, `0` `ℝ`):
1. Stage `T0` coalgebra left-invariant shift unitality `X_ε = 𝟙 A`, Haar projection idempotence
   `X_h ≫ X_h = X_h`, coassociative convolution representation `X_φ ≫ X_ψ = X_{ψ ⋆ φ}`, and
   internal spinor tensor idempotence `(A ◁ Π_{1/2}) ≫ (A ◁ Π_{1/2}) = A ◁ Π_{1/2}`;
2. Stage `T2` matrix-free Woronowicz 3D zero-drift `q`-Kostant strict block-diagonal square,
   doubled `q`-Levi-Civita quadratic shift `(2 D_{q,LC}^{3D} - 1)² = 4 • (D_{q,Kostant}^{3D})²`,
   and exact classical `q = 1` round-`S³` magnetic `μ`-cancellation & Bär offset factorization
   `(Λ_{2LC} - 1)² - 4 * classicalKostantCasimirDoubled n μ = (Λ_{2LC} - (2n + 3))(Λ_{2LC} + (2n + 1))`
   with `(2n + 3)² = 4 n(n + 3) + 9`;
3. Theorem B — exact Quillen–Bismut `ℤ₂`-graded superconnection square decomposition
   `𝔸_q² = q⁻² • D² + (ħ_q * m)² • 1 + q⁻¹ • {D, F_curv} + F_curv²` for `Γ`-odd `D, F_curv`,
   together with cyclic `ℤ₂`-supertrace vanishing `str_τ({D, Y}) = 0` for every `Y ∈ E`. -/
theorem woronowicz_3d_kostant_and_quillen_bismut_superconnection
    {C : Type*} [Category C] [MonoidalCategory C] [Preadditive C]
    (H : HopfHaarData C) (φ ψ : H.obj ⟶ 𝟙_ C)
    (S : HaarSpinorRankTwoData C H.obj)
    {R E : Type*} [CommRing R] [Ring E] [Algebra R E]
    (W : Woronowicz3DSpinorData R E)
    (Λ2LC n μ qinv hbar m : R) (D Γ Fcurv Y : E)
    (τ : E →ₗ[R] R) (hCyc : ∀ a b : E, τ (a * b) = τ (b * a))
    (hΓ : IsZ2Grading Γ) (hD : IsGammaOdd Γ D) (hF : IsGammaOdd Γ Fcurv) :
    (leftInvShift H H.counit = 𝟙 H.obj ∧
      leftInvShift H H.haar ≫ leftInvShift H H.haar = leftInvShift H H.haar ∧
      leftInvShift H φ ≫ leftInvShift H ψ = leftInvShift H (convFunctional H ψ φ) ∧
      internalSpinorIdem H.obj S.piHalf ≫ internalSpinorIdem H.obj S.piHalf =
        internalSpinorIdem H.obj S.piHalf) ∧
    (W.P * (qKostantDirac3D W) ^ 2 * (1 - W.P) = 0 ∧
      (1 - W.P) * (qKostantDirac3D W) ^ 2 * W.P = 0 ∧
      (twoQLeviCivitaDirac3D W - 1) ^ 2 = (4 : R) • (qKostantDirac3D W) ^ 2 ∧
      (Λ2LC - 1) ^ 2 - 4 * classicalKostantCasimirDoubled n μ =
        (Λ2LC - (2 * n + 3)) * (Λ2LC + (2 * n + 1)) ∧
      (2 * n + 3) ^ 2 = 4 * n * (n + 3) + 9) ∧
    ((superconnectionAq qinv hbar m D Γ Fcurv) ^ 2 =
        (qinv ^ 2) • (D ^ 2) + ((hbar * m) ^ 2) • (1 : E) +
          qinv • anticomm D Fcurv + Fcurv ^ 2 ∧
      supertrace τ Γ (anticomm D Y) = 0) :=
  ⟨⟨leftInvShift_counit H,
    leftInvShift_haar_idem H,
    leftInvShift_comp H φ ψ,
    S.internalSpinorIdem_piHalf⟩,
   ⟨qKostantDirac3D_sq_offDiag_upper W,
    qKostantDirac3D_sq_offDiag_lower W,
    twoQLeviCivitaDirac3D_sub_one_sq W,
    classicalRoundS3LeviCivita_charpoly_factor Λ2LC n μ,
    classicalRoundS3Offset_cleared_sq n⟩,
   ⟨quillen_bismut_superconnection_sq_odd qinv hbar m D Γ Fcurv hΓ hD hF,
    supertrace_anticomm_odd_eq_zero τ hCyc hD Y⟩⟩

end LaurentTorusCharacterAndMaster

end QOU.QuantumGroup.Woronowicz3DKostantSpinor
