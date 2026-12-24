import QOU.PreTranscription.T1ObservableQuotient
import Mathlib.CategoryTheory.Preadditive.Basic
import Mathlib.CategoryTheory.Linear.Basic
import Mathlib.CategoryTheory.Linear.LinearFunctor
import Mathlib.CategoryTheory.Limits.Shapes.Biproducts
import Mathlib.CategoryTheory.Limits.Shapes.Kernels
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Abel

/-!
# Stage `T2`: Pre-Fibre `R`-Linear Chiral Braided / Bressler Algebroid–Gerbe Category & Categorical Dirac Uplifts

Establishes the **Stage `T2` pre-fibre `R`-linear braided boundary**
(`QOU/PreTranscription/T2BraidedPreFibre.lean`, milestone `qou-5vkl` / bean `qou-pt01`)
prior to any post-transcription module representation fibre, linear-map elements, matrix basis,
field division, or Archimedean completion:

1. `BraidedPreFibreCategory R` (`D_R`): `R`-linear braided monoidal category equipped with
   `HopfHaarData D`, unit simplicity `R ≃+* End_{D_R}(𝟙_ D)`, and universal first-order
   differential calculus `Ω¹ = ker μ` (`[bressler-gorokhovsky-nest-tsygan2007]`,
   `[bressler-gorokhovsky-nest-tsygan2008]`, `[bruguieres-natale2011]`).
2. `PreFibreTranscription R` (`C ↠ C_τ ↪ D_R`), `FactorizedTargetTranscription R E`
   (`C ↠ C_τ ↪ D_R → E`), pre-fibre closed-link scalar readout `closedEval : End(𝟙_ C) →* R`,
   and **`gerbe_braided_fibre_obstruction`**: whenever `D_R` carries a chiral object `V` with
   `β_{V,V}² ≠ 𝟙`, `D_R` faithfully retains the chiral braiding at Stage `T2`, whereas any
   faithful monoidal fibre `F : D_R ⥤ E` into a symmetric monoidal target `E` cannot intertwine
   the braidings (`[bruguieres-virelizier2008]`).
3. **Three Pre-Fibre Categorical Dirac & Differential Uplifts at Stage `T2`:**
   - **Horizontal/vertical Dirac weights in `Hom_{D_R}(X, Y)`:** `hom_dirac_split`,
     `squared_weights`, `dirac_breaks_J`, `homConeDiracH`, `homConeDiracJ`, and
     `hom_cone_extensions_diff` without underlying module elements;
   - **Categorical binary-biproduct odd Dolbeault–Dirac square on `V₀ ⊞ V₁`:**
     `biprodOddDirac` and `biprodOddDirac_sq` (`D² = (X_+ ≫ X_-) ⊞ (X_- ≫ X_+)`) in any
     `[Preadditive D] [HasBinaryBiproducts D]`;
   - **Constructive Woronowicz–Hecke `q`-antisymmetrizer on `End_{D_R}(Ω₁ ⊗ Ω₁)`:**
     `braidedWedgeProj`, `braidedWedgeProj_idem`, `braided_comp_wedgeProj`, and
     `wedgeProj_comp_braided` directly on categorical tensor morphisms.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T2BraidedPreFibre

open CategoryTheory MonoidalCategory
open QOU.PreTranscription.T0RingFree
open QOU.PreTranscription.T1ObservableQuotient

universe u v u' v' u'' v'' w

/-! ## Section 1: Stage `T2` Bressler–Bruguières Pre-Fibre `R`-Linear Braided Category `D_R` -/

/-- Pre-fibre Stage `T2` `R`-linear braided monoidal target category `D_R` carrying a `HopfHaarData`
object `A_R`, unit endomorphism ring isomorphism `R ≃+* End_{D_R}(𝟙_ D)`, and universal first-order
differential calculus `Ω¹(A_R) = ker(μ)` (`[bressler-gorokhovsky-nest-tsygan2007]`,
`[bruguieres-natale2011]`). Retains non-symmetric chiral braiding `β` prior to any representation fibre. -/
structure BraidedPreFibreCategory (R : Type w) [CommRing R] where
  /-- Underlying `R`-linear braided monoidal category `D_R`. -/
  D : Type u'
  [catInst : Category.{v'} D]
  [monInst : MonoidalCategory D]
  [preInst : @Preadditive D catInst]
  [linInst : @CategoryTheory.Linear R _ D catInst preInst]
  [braidedInst : @BraidedCategory D catInst monInst]
  /-- Transcribed Hopf–Haar coordinate object `A_R ∈ Ob(D_R)`. -/
  hopfHaar : @HopfHaarData D catInst monInst braidedInst
  /-- Simplicity of the monoidal unit: `R ≃+* End_{D_R}(𝟙_ D)`. -/
  unitEndEquiv : R ≃+* End (𝟙_ D)
  /-- Universal first-order differential forms `Ω¹(A_R) = ker(μ)` in `D_R`. -/
  differentialForms : Limits.KernelFork hopfHaar.mul
  /-- Universal limit witness for `Ω¹(A_R) = ker(μ)`. -/
  differentialForms_isLimit : Limits.IsLimit differentialForms

attribute [instance] BraidedPreFibreCategory.catInst BraidedPreFibreCategory.monInst
  BraidedPreFibreCategory.preInst BraidedPreFibreCategory.linInst
  BraidedPreFibreCategory.braidedInst

/-- Stage `T0 → T1 → T2` pre-fibre transcription `C ↠ C_τ ↪ D_R` from a `RingFreeQuantumUniverse`
`base = (C, A)` into a `BraidedPreFibreCategory R` `target = D_R`, prior to any Stage `T3` fibre. -/
structure PreFibreTranscription (R : Type w) [CommRing R] where
  /-- Stage `T0` ring-free quantum universe `(C, A)`. -/
  base : RingFreeQuantumUniverse.{u, v}
  /-- Stage `T2` pre-fibre `R`-linear braided target category `D_R`. -/
  target : BraidedPreFibreCategory.{u', v', w} R
  /-- Strong monoidal pre-fibre transcription functor `τ_D : C ⥤ D_R`. -/
  transcribe : base.C ⥤ target.D
  [transcribeMonoidal : transcribe.Monoidal]
  /-- Identification `target.hopfHaar.obj ≅ τ_D(A)`. -/
  transcribedObjIso : target.hopfHaar.obj ≅ transcribe.obj base.hopfHaar.obj

attribute [instance] PreFibreTranscription.transcribeMonoidal

namespace PreFibreTranscription

variable {R : Type w} [CommRing R] (P : PreFibreTranscription.{u, v, u', v', w} R)

/-- Canonical Stage `T1` observable quotient factorization `C ↠ ObservableQuotient τ_D ↪ D_R`. -/
theorem quotient_factorization :
    ObservableQuotient.observableProj P.transcribe ⋙
      ObservableQuotient.observableBarFibre P.transcribe = P.transcribe :=
  rfl

/-- Pre-fibre Stage `T2` closed-link scalar evaluation `End_{C}(𝟙_ C) →* R`, defined completely
inside `D_R` via `εIso P.transcribe` and `P.target.unitEndEquiv.symm` (requiring zero Stage `T3` fibre). -/
def closedEval : End (𝟙_ P.base.C) →* R where
  toFun e :=
    P.target.unitEndEquiv.symm
      ((Functor.Monoidal.εIso P.transcribe).hom ≫
        P.transcribe.map e ≫
        (Functor.Monoidal.εIso P.transcribe).inv)
  map_one' := by
    change P.target.unitEndEquiv.symm (_ ≫ P.transcribe.map (𝟙 (𝟙_ P.base.C)) ≫ _) = 1
    rw [P.transcribe.map_id, Category.id_comp, Iso.hom_inv_id]
    exact P.target.unitEndEquiv.symm.map_one
  map_mul' e₁ e₂ := by
    change P.target.unitEndEquiv.symm (_ ≫ P.transcribe.map (e₂ ≫ e₁) ≫ _) =
      P.target.unitEndEquiv.symm _ * P.target.unitEndEquiv.symm _
    rw [← P.target.unitEndEquiv.symm.map_mul]
    congr 1
    change _ ≫ P.transcribe.map (e₂ ≫ e₁) ≫ _ =
      (_ ≫ P.transcribe.map e₂ ≫ _) ≫ (_ ≫ P.transcribe.map e₁ ≫ _)
    rw [P.transcribe.map_comp]
    simp only [Category.assoc, Iso.inv_hom_id_assoc]

end PreFibreTranscription

/-- Composite factorized transcription spine `C ↠ C_τ → D_R → E` extending a `PreFibreTranscription R`
by a faithful `R`-linear strong monoidal Stage `T3` fibre functor `fibre : D_R ⥤ E` into a symmetric
monoidal `R`-linear target category `E` (`[bruguieres-virelizier2008]`, `[bruguieres-natale2011]`). -/
structure FactorizedTargetTranscription (R : Type w) [CommRing R]
    (E : Type u'') [Category.{v''} E] [MonoidalCategory E] [SymmetricCategory E]
    [Preadditive E] [Linear R E] extends PreFibreTranscription.{u, v, u', v', w} R where
  /-- Faithful `R`-linear strong monoidal Stage `T3` fibre functor `F : D_R ⥤ E`. -/
  fibre : target.D ⥤ E
  [fibreMonoidal : fibre.Monoidal]
  [fibreFaithful : fibre.Faithful]
  [fibreAdditive : fibre.Additive]
  [fibreLinear : Functor.Linear R fibre]

attribute [instance] FactorizedTargetTranscription.fibreMonoidal
  FactorizedTargetTranscription.fibreFaithful
  FactorizedTargetTranscription.fibreAdditive
  FactorizedTargetTranscription.fibreLinear

/-- **Bressler–Bruguières Gerbe / Chiral-Braiding Obstruction Theorem (`gerbe_braided_fibre_obstruction`):**
In any `FactorizedTargetTranscription R E` (`C ↠ C_τ → D_R → E` with `E` symmetric monoidal):
1. The composite functor `transcribe ⋙ fibre : C ⥤ E` factors canonically through its Stage `T1`
   observable quotient `ObservableQuotient (transcribe ⋙ fibre)`;
2. Whenever `D_R` carries a chiral object `V ∈ Ob(D_R)` with non-involutive self-braiding
   `(β_ V V).hom ≫ (β_ V V).hom ≠ 𝟙 (V ⊗ V)`, **no** family of tensor coherence isomorphisms
   `μ X Y : F(X) ⊗ F(Y) ≅ F(X ⊗ Y)` on the faithful Stage `T3` fibre `F : D_R ⥤ E` can intertwine
   the chiral braiding of `D_R` with the symmetric swap of `E`. Consequently, chiral braiding lives
   genuinely at the pre-fibre Stage `T2` category `D_R` and is forgotten (rather than braided-preserved)
   at Stage `T3`. -/
theorem gerbe_braided_fibre_obstruction
    {R : Type w} [CommRing R]
    {E : Type u''} [Category.{v''} E] [MonoidalCategory E] [SymmetricCategory E]
    [Preadditive E] [Linear R E]
    (FT : FactorizedTargetTranscription.{u, v, u', v', u'', v'', w} R E)
    {V : FT.target.D} (hChiral : (β_ V V).hom ≫ (β_ V V).hom ≠ 𝟙 (V ⊗ V)) :
    (ObservableQuotient.observableProj (FT.transcribe ⋙ FT.fibre) ⋙
        ObservableQuotient.observableBarFibre (FT.transcribe ⋙ FT.fibre) =
      FT.transcribe ⋙ FT.fibre) ∧
    (∀ μ : ∀ X Y : FT.target.D, FT.fibre.obj X ⊗ FT.fibre.obj Y ≅ FT.fibre.obj (X ⊗ Y),
      ¬ (∀ X Y : FT.target.D,
          (μ X Y).hom ≫ FT.fibre.map (β_ X Y).hom =
            (β_ (FT.fibre.obj X) (FT.fibre.obj Y)).hom ≫ (μ Y X).hom)) :=
  ⟨rfl, fun μ hbraid => no_faithful_symmetric_braided_fibre_of_chiral FT.fibre μ hbraid hChiral⟩

/-! ## Section 2: Pre-Fibre Categorical Uplift 1 — Horizontal/Vertical Dirac Weights in `Hom_{D_R}(X, Y)` -/

section PreFibreDiracWeights

variable {R : Type w} [CommRing R] {D : Type u'} [Category.{v'} D] [Preadditive D] [Linear R D]

/-- Pre-fibre quantum Planck scalar `ħ_q = 1 - q⁻¹` in `R`. -/
def hbarQ (qi : R) : R := 1 - qi

/-- Convex weight partition `q⁻¹ + ħ_q = 1` in `R`. -/
theorem convex_pair (qi : R) : qi + hbarQ qi = 1 := by
  unfold hbarQ; ring

/-- **Pre-Fibre Categorical Dirac Weight Split (`hom_dirac_split`):**
for any horizontal and vertical morphisms `gH, gV : X ⟶ Y` in an `R`-linear preadditive category `D`,
`q⁻¹ • (gH + gV) + ħ_q • gV = q⁻¹ • gH + gV`. -/
theorem hom_dirac_split {X Y : D} (qi : R) (gH gV : X ⟶ Y) :
    qi • (gH + gV) + hbarQ qi • gV = qi • gH + gV := by
  have h1 : qi + hbarQ qi = 1 := convex_pair qi
  rw [smul_add, add_assoc, ← add_smul, h1, one_smul]

/-- Squared vertical Dirac weight `(q⁻¹ + ħ_q)² = 1` in `R`. -/
theorem squared_weights (qi : R) : (qi + hbarQ qi) ^ 2 = 1 := by
  rw [convex_pair]; ring

/-- Complex-structure weight asymmetry `(q⁻¹ + ħ_q) - q⁻¹ = ħ_q` on the fibre line. -/
theorem dirac_breaks_J (qi : R) : (qi + hbarQ qi) - qi = hbarQ qi := by
  ring

/-- Horizontal-grouped cone Dirac extension on `Hom_D(X, Y)` (radial weight `q⁻¹`). -/
def homConeDiracH {X Y : D} (qi : R) (gH gV gR : X ⟶ Y) : X ⟶ Y :=
  qi • (gH + gV + gR) + hbarQ qi • gV

/-- `J`-symmetric cone Dirac extension on `Hom_D(X, Y)` (radial weight `1`). -/
def homConeDiracJ {X Y : D} (qi : R) (gH gV gR : X ⟶ Y) : X ⟶ Y :=
  qi • (gH + gV + gR) + hbarQ qi • (gV + gR)

/-- Both categorical cone extensions restrict to `q⁻¹ • (gH + gV) + ħ_q • gV` when `gR = 0`. -/
theorem hom_cone_extensions_restrict {X Y : D} (qi : R) (gH gV : X ⟶ Y) :
    homConeDiracH qi gH gV 0 = qi • (gH + gV) + hbarQ qi • gV ∧
      homConeDiracJ qi gH gV 0 = qi • (gH + gV) + hbarQ qi • gV := by
  unfold homConeDiracH homConeDiracJ
  simp

/-- Categorical `J`-symmetric cone split `homConeDiracJ qi gH gV gR = q⁻¹ • gH + gV + gR`. -/
theorem homConeDiracJ_split {X Y : D} (qi : R) (gH gV gR : X ⟶ Y) :
    homConeDiracJ qi gH gV gR = qi • gH + gV + gR := by
  unfold homConeDiracJ
  have h1 : qi + hbarQ qi = 1 := convex_pair qi
  calc
    qi • (gH + gV + gR) + hbarQ qi • (gV + gR)
      = qi • gH + (qi • (gV + gR) + hbarQ qi • (gV + gR)) := by
          simp only [smul_add]; abel
    _ = qi • gH + (qi + hbarQ qi) • (gV + gR) := by rw [← add_smul]
    _ = qi • gH + gV + gR := by rw [h1, one_smul, add_assoc]

/-- Categorical horizontal-grouped cone split `homConeDiracH qi gH gV gR = q⁻¹ • gH + gV + q⁻¹ • gR`. -/
theorem homConeDiracH_split {X Y : D} (qi : R) (gH gV gR : X ⟶ Y) :
    homConeDiracH qi gH gV gR = qi • gH + gV + qi • gR := by
  unfold homConeDiracH
  have h1 : qi + hbarQ qi = 1 := convex_pair qi
  calc
    qi • (gH + gV + gR) + hbarQ qi • gV
      = qi • gH + (qi • gV + hbarQ qi • gV) + qi • gR := by
          simp only [smul_add]; abel
    _ = qi • gH + (qi + hbarQ qi) • gV + qi • gR := by rw [← add_smul]
    _ = qi • gH + gV + qi • gR := by rw [h1, one_smul]

/-- The two categorical cone Dirac extensions differ by `ħ_q • gR` in `Hom_D(X, Y)`. -/
theorem hom_cone_extensions_diff {X Y : D} (qi : R) (gH gV gR : X ⟶ Y) :
    homConeDiracJ qi gH gV gR - homConeDiracH qi gH gV gR = hbarQ qi • gR := by
  unfold homConeDiracJ homConeDiracH
  simp only [smul_add]
  abel

end PreFibreDiracWeights

/-! ## Section 3: Pre-Fibre Categorical Uplift 2 — Binary-Biproduct Odd Dolbeault–Dirac Square -/

section PreFibreDolbeaultDirac

open CategoryTheory.Limits

/-- Odd categorical Dirac endomorphism on a binary biproduct `V₀ ⊞ V₁` in any preadditive category
`D` with binary biproducts (`xPlus : V₀ ⟶ V₁`, `xMinus : V₁ ⟶ V₀`):
`D = biprod.snd ≫ xMinus ≫ biprod.inl + biprod.fst ≫ xPlus ≫ biprod.inr`. -/
noncomputable def biprodOddDirac {D : Type u'} [Category.{v'} D] [Preadditive D]
    [HasBinaryBiproducts D] {V₀ V₁ : D} (xPlus : V₀ ⟶ V₁) (xMinus : V₁ ⟶ V₀) :
    (V₀ ⊞ V₁) ⟶ (V₀ ⊞ V₁) :=
  biprod.snd ≫ xMinus ≫ biprod.inl + biprod.fst ≫ xPlus ≫ biprod.inr

/-- **Pre-Fibre Categorical Biproduct Odd Dirac Square (`biprodOddDirac_sq`):**
`(biprodOddDirac xPlus xMinus)² = biprod.map (xPlus ≫ xMinus) (xMinus ≫ xPlus)` — strictly
block-diagonal on `V₀ ⊞ V₁` with zero off-diagonal cross terms and zero elementwise maps. -/
theorem biprodOddDirac_sq {D : Type u'} [Category.{v'} D] [Preadditive D]
    [HasBinaryBiproducts D] {V₀ V₁ : D} (xPlus : V₀ ⟶ V₁) (xMinus : V₁ ⟶ V₀) :
    biprodOddDirac xPlus xMinus ≫ biprodOddDirac xPlus xMinus =
      biprod.map (xPlus ≫ xMinus) (xMinus ≫ xPlus) := by
  apply biprod.hom_ext'
  · apply biprod.hom_ext
    · simp [biprodOddDirac]
    · simp [biprodOddDirac]
  · apply biprod.hom_ext
    · simp [biprodOddDirac]
    · simp [biprodOddDirac]

/-- Degree-0 restriction of `biprodOddDirac²` on `V₀`:
`inl ≫ D² ≫ fst = xPlus ≫ xMinus` and `inl ≫ D² ≫ snd = 0`. -/
theorem biprodOddDirac_sq_degree_zero {D : Type u'} [Category.{v'} D] [Preadditive D]
    [HasBinaryBiproducts D] {V₀ V₁ : D} (xPlus : V₀ ⟶ V₁) (xMinus : V₁ ⟶ V₀) :
    biprod.inl ≫ (biprodOddDirac xPlus xMinus ≫ biprodOddDirac xPlus xMinus) ≫ biprod.fst =
        xPlus ≫ xMinus ∧
      biprod.inl ≫ (biprodOddDirac xPlus xMinus ≫ biprodOddDirac xPlus xMinus) ≫ biprod.snd =
        0 := by
  rw [biprodOddDirac_sq]
  constructor <;> simp

/-- Scaled `R`-linear biproduct Dirac square: when `c * c = 2`, the degree-0 block of `(c • D)²`
equals `(2 : R) • (xPlus ≫ xMinus)`. -/
theorem scaled_biprodOddDirac_sq_degree_zero {R : Type w} [CommRing R]
    {D : Type u'} [Category.{v'} D] [Preadditive D] [Linear R D] [HasBinaryBiproducts D]
    {V₀ V₁ : D} (xPlus : V₀ ⟶ V₁) (xMinus : V₁ ⟶ V₀) (c : R) (hc : c * c = 2) :
    biprod.inl ≫
        ((c • biprodOddDirac xPlus xMinus) ≫ (c • biprodOddDirac xPlus xMinus)) ≫
          biprod.fst =
      (2 : R) • (xPlus ≫ xMinus) := by
  rw [Linear.smul_comp, Linear.comp_smul, smul_smul, hc, biprodOddDirac_sq]
  simp [Linear.smul_comp, Linear.comp_smul]

end PreFibreDolbeaultDirac

/-! ## Section 4: Pre-Fibre Categorical Uplift 3 — Woronowicz–Hecke `q`-Antisymmetrizer on `Ω₁ ⊗ Ω₁` -/

section PreFibreWoronowiczHeckeWedge

variable {R : Type w} [CommRing R]
variable {D : Type u'} [Category.{v'} D] [MonoidalCategory D] [BraidedCategory D]
  [Preadditive D] [Linear R D]

/-- Categorical Hecke quadratic relation `β² = (q - q⁻¹) • β + 𝟙 (Ω₁ ⊗ Ω₁)` on the self-braiding
`(β_ Ω₁ Ω₁).hom ∈ End_{D_R}(Ω₁ ⊗ Ω₁)`. -/
def IsCategoricalHeckeBraiding (Ω₁ : D) (q qi : R) : Prop :=
  (β_ Ω₁ Ω₁).hom ≫ (β_ Ω₁ Ω₁).hom = (q - qi) • (β_ Ω₁ Ω₁).hom + 𝟙 (Ω₁ ⊗ Ω₁)

/-- Constructive Stage `T2` Woronowicz–Hecke `q`-antisymmetrizer
`P_{∧_q} = [2]_q⁻¹ • (q • 𝟙 (Ω₁ ⊗ Ω₁) - β_{Ω₁,Ω₁})` directly in `End_{D_R}(Ω₁ ⊗ Ω₁)`. -/
def braidedWedgeProj (Ω₁ : D) (q twoQInv : R) : (Ω₁ ⊗ Ω₁) ⟶ (Ω₁ ⊗ Ω₁) :=
  twoQInv • (q • 𝟙 (Ω₁ ⊗ Ω₁) - (β_ Ω₁ Ω₁).hom)

private theorem unscaled_wedge_sq (Ω₁ : D) {q qi : R} (hq : q * qi = 1)
    (hHecke : IsCategoricalHeckeBraiding Ω₁ q qi) :
    (q • 𝟙 (Ω₁ ⊗ Ω₁) - (β_ Ω₁ Ω₁).hom) ≫ (q • 𝟙 (Ω₁ ⊗ Ω₁) - (β_ Ω₁ Ω₁).hom) =
      (q + qi) • (q • 𝟙 (Ω₁ ⊗ Ω₁) - (β_ Ω₁ Ω₁).hom) := by
  have hHecke' : (β_ Ω₁ Ω₁).hom ≫ (β_ Ω₁ Ω₁).hom =
      (q - qi) • (β_ Ω₁ Ω₁).hom + 𝟙 (Ω₁ ⊗ Ω₁) := hHecke
  simp only [Preadditive.sub_comp, Preadditive.comp_sub, Linear.smul_comp, Linear.comp_smul,
    smul_sub, smul_smul, Category.id_comp, Category.comp_id, hHecke']
  have hq2 : (q + qi) * q = q * q + 1 := by linear_combination hq
  calc
    ((q * q) • 𝟙 (Ω₁ ⊗ Ω₁) - q • (β_ Ω₁ Ω₁).hom) -
        (q • (β_ Ω₁ Ω₁).hom - ((q - qi) • (β_ Ω₁ Ω₁).hom + 𝟙 (Ω₁ ⊗ Ω₁)))
      = ((q * q) • 𝟙 (Ω₁ ⊗ Ω₁) + (1 : R) • 𝟙 (Ω₁ ⊗ Ω₁)) -
          (q • (β_ Ω₁ Ω₁).hom + qi • (β_ Ω₁ Ω₁).hom) := by
          rw [sub_smul, one_smul]; abel
    _ = ((q + qi) * q) • 𝟙 (Ω₁ ⊗ Ω₁) - (q + qi) • (β_ Ω₁ Ω₁).hom := by
          rw [← add_smul, ← add_smul, hq2]

/-- **Pre-Fibre Categorical `q`-Antisymmetrizer Idempotence (`braidedWedgeProj_idem`):**
whenever `q * qi = 1`, `(q + qi) * twoQInv = 1`, and `β_{Ω₁,Ω₁}` satisfies the Hecke quadratic
relation, `P_{∧_q} ≫ P_{∧_q} = P_{∧_q}` in `End_{D_R}(Ω₁ ⊗ Ω₁)`. -/
theorem braidedWedgeProj_idem (Ω₁ : D) {q qi twoQInv : R}
    (hq : q * qi = 1) (h2 : (q + qi) * twoQInv = 1)
    (hHecke : IsCategoricalHeckeBraiding Ω₁ q qi) :
    braidedWedgeProj Ω₁ q twoQInv ≫ braidedWedgeProj Ω₁ q twoQInv =
      braidedWedgeProj Ω₁ q twoQInv := by
  unfold braidedWedgeProj
  rw [Linear.smul_comp, Linear.comp_smul, unscaled_wedge_sq Ω₁ hq hHecke, smul_smul, smul_smul]
  have hCoeff : twoQInv * twoQInv * (q + qi) = twoQInv := by
    linear_combination twoQInv * h2
  rw [hCoeff]

/-- Left Hecke braiding eigenvalue on `P_{∧_q}`: `β_{Ω₁,Ω₁} ≫ P_{∧_q} = (-q⁻¹) • P_{∧_q}`. -/
theorem braided_comp_wedgeProj (Ω₁ : D) {q qi : R} (twoQInv : R)
    (hq : q * qi = 1) (hHecke : IsCategoricalHeckeBraiding Ω₁ q qi) :
    (β_ Ω₁ Ω₁).hom ≫ braidedWedgeProj Ω₁ q twoQInv = (-qi) • braidedWedgeProj Ω₁ q twoQInv := by
  let σ := (β_ Ω₁ Ω₁).hom
  let I := 𝟙 (Ω₁ ⊗ Ω₁)
  have hHecke' : σ ≫ σ = (q - qi) • σ + I := hHecke
  unfold braidedWedgeProj
  change σ ≫ (twoQInv • (q • I - σ)) = (-qi) • (twoQInv • (q • I - σ))
  rw [Linear.comp_smul, Preadditive.comp_sub, Linear.comp_smul, Category.comp_id, hHecke']
  have hUnscaled : q • σ - ((q - qi) • σ + I) = (-qi) • (q • I - σ) := by
    calc
      q • σ - ((q - qi) • σ + I) = (q - (q - qi)) • σ - (1 : R) • I := by
        rw [sub_smul, one_smul]; abel
      _ = qi • σ - (qi * q) • I := by
        have hs : q - (q - qi) = qi := by ring
        have hm : qi * q = 1 := by rw [mul_comm, hq]
        rw [hs, hm]
      _ = (-qi) • (q • I - σ) := by
        rw [smul_sub, smul_smul, neg_mul, neg_smul, neg_smul]
        abel
  rw [hUnscaled, smul_smul, smul_smul, mul_comm twoQInv (-qi)]

/-- Right Hecke braiding eigenvalue on `P_{∧_q}`: `P_{∧_q} ≫ β_{Ω₁,Ω₁} = (-q⁻¹) • P_{∧_q}`. -/
theorem wedgeProj_comp_braided (Ω₁ : D) {q qi : R} (twoQInv : R)
    (hq : q * qi = 1) (hHecke : IsCategoricalHeckeBraiding Ω₁ q qi) :
    braidedWedgeProj Ω₁ q twoQInv ≫ (β_ Ω₁ Ω₁).hom = (-qi) • braidedWedgeProj Ω₁ q twoQInv := by
  let σ := (β_ Ω₁ Ω₁).hom
  let I := 𝟙 (Ω₁ ⊗ Ω₁)
  have hHecke' : σ ≫ σ = (q - qi) • σ + I := hHecke
  unfold braidedWedgeProj
  change (twoQInv • (q • I - σ)) ≫ σ = (-qi) • (twoQInv • (q • I - σ))
  rw [Linear.smul_comp, Preadditive.sub_comp, Linear.smul_comp, Category.id_comp, hHecke']
  have hUnscaled : q • σ - ((q - qi) • σ + I) = (-qi) • (q • I - σ) := by
    calc
      q • σ - ((q - qi) • σ + I) = (q - (q - qi)) • σ - (1 : R) • I := by
        rw [sub_smul, one_smul]; abel
      _ = qi • σ - (qi * q) • I := by
        have hs : q - (q - qi) = qi := by ring
        have hm : qi * q = 1 := by rw [mul_comm, hq]
        rw [hs, hm]
      _ = (-qi) • (q • I - σ) := by
        rw [smul_sub, smul_smul, neg_mul, neg_smul, neg_smul]
        abel
  rw [hUnscaled, smul_smul, smul_smul, mul_comm twoQInv (-qi)]

/-- Classical `q = 1` specialization of `braidedWedgeProj`. -/
theorem braidedWedgeProj_at_one (Ω₁ : D) (twoInv : R) :
    braidedWedgeProj Ω₁ (1 : R) twoInv = twoInv • (𝟙 (Ω₁ ⊗ Ω₁) - (β_ Ω₁ Ω₁).hom) := by
  unfold braidedWedgeProj
  rw [one_smul]

end PreFibreWoronowiczHeckeWedge

/-! ## Section 5: Master Pre-Transcription Functor-Boundary Spine Theorem (`T0 → T1 → T2`) -/

/-- **Master Pre-Transcription Functor-Boundary Spine Theorem (`pre_transcription_functor_boundary_spine`):**
Packages in one pre-fibre theorem (`0` `Matrix`, `0` `Real`, `0` `[Field]`, `0` module elements):
1. **Stage `T0` Ring-Free Aether `(C, A)`:** coalgebra shift counit unitality `X_ε = 𝟙 A`,
   coassociative convolution representation `X_φ ≫ X_ψ = X_{ψ ⋆ φ}`, costate normalization
   `adjointSection η = ∫_A`, and derived Haar-dual convolution naturality `(A ◁ f) ≫ ▷_Y = ▷_X ≫ f`;
2. **Stage `T1` Observable Quotient & Bruguières Modularization `C ↠ C_τ`:** canonical full-onto-faithful
   factorization `observableProj τ ⋙ observableBarFibre τ = τ` and Bruguières transparent
   double-braiding trivialization;
3. **Stage `T2` Pre-Fibre `R`-Linear Braided / Gerbe Category `D_R`:** Bressler–Bruguières chiral
   braiding obstruction `gerbe_braided_fibre_obstruction` against any symmetric monoidal fibre `E`,
   categorical `Hom`-level Dirac horizontal/vertical weight split `hom_dirac_split`, categorical
   biproduct odd Dolbeault–Dirac square `biprodOddDirac_sq`, and categorical Woronowicz–Hecke
   `q`-antisymmetrizer idempotence & `(-q⁻¹)` braiding eigenvalue on `Ω₁ ⊗ Ω₁`. -/
theorem pre_transcription_functor_boundary_spine
    {R : Type w} [CommRing R]
    {E : Type u''} [Category.{v''} E] [MonoidalCategory E] [SymmetricCategory E]
    [Preadditive E] [Linear R E]
    (FT : FactorizedTargetTranscription.{u, v, u', v', u'', v'', w} R E)
    [Limits.HasBinaryBiproducts FT.target.D]
    (φ ψ : FT.base.hopfHaar.obj ⟶ 𝟙_ FT.base.C)
    {X₀ Y₀ : FT.base.C} (f₀ : X₀ ⟶ Y₀)
    (K : BruguieresTensorCongruence FT.base.C) (T : FT.base.C)
    (hTrans : (K.homSetoid (T ⊗ X₀) (T ⊗ X₀)).r
      ((β_ T X₀).hom ≫ (β_ X₀ T).hom) (𝟙 (T ⊗ X₀)))
    {V V₀ V₁ Ω₁ : FT.target.D}
    (hChiral : (β_ V V).hom ≫ (β_ V V).hom ≠ 𝟙 (V ⊗ V))
    (qi q twoQInv : R) (hq : q * qi = 1) (h2 : (q + qi) * twoQInv = 1)
    (gH gV : V₀ ⟶ V₁) (xMinus : V₁ ⟶ V₀)
    (hHecke : IsCategoricalHeckeBraiding Ω₁ q qi) :
    (FT.base.hopfHaar.leftInvShift FT.base.hopfHaar.counit = 𝟙 FT.base.hopfHaar.obj ∧
      FT.base.hopfHaar.leftInvShift φ ≫ FT.base.hopfHaar.leftInvShift ψ =
        FT.base.hopfHaar.leftInvShift (FT.base.hopfHaar.convFunctional ψ φ) ∧
      FT.base.hopfHaar.adjointSection FT.base.hopfHaar.unit = FT.base.hopfHaar.haarIntegral ∧
      (FT.base.hopfHaar.obj ◁ f₀) ≫ FT.base.convActionApp Y₀ = FT.base.convActionApp X₀ ≫ f₀) ∧
    (ObservableQuotient.observableProj FT.transcribe ⋙
        ObservableQuotient.observableBarFibre FT.transcribe = FT.transcribe ∧
      K.projFunctor.map ((β_ T X₀).hom ≫ (β_ X₀ T).hom) = 𝟙 (K.projFunctor.obj (T ⊗ X₀))) ∧
    ((∀ μ : ∀ X Y : FT.target.D, FT.fibre.obj X ⊗ FT.fibre.obj Y ≅ FT.fibre.obj (X ⊗ Y),
        ¬ (∀ X Y : FT.target.D,
            (μ X Y).hom ≫ FT.fibre.map (β_ X Y).hom =
              (β_ (FT.fibre.obj X) (FT.fibre.obj Y)).hom ≫ (μ Y X).hom)) ∧
      qi • (gH + gV) + hbarQ qi • gV = qi • gH + gV ∧
      biprodOddDirac gH xMinus ≫ biprodOddDirac gH xMinus =
        Limits.biprod.map (gH ≫ xMinus) (xMinus ≫ gH) ∧
      braidedWedgeProj Ω₁ q twoQInv ≫ braidedWedgeProj Ω₁ q twoQInv =
        braidedWedgeProj Ω₁ q twoQInv ∧
      (β_ Ω₁ Ω₁).hom ≫ braidedWedgeProj Ω₁ q twoQInv =
        (-qi) • braidedWedgeProj Ω₁ q twoQInv) :=
  ⟨⟨FT.base.hopfHaar.leftInvShift_counit,
    FT.base.hopfHaar.leftInvShift_comp φ ψ,
    FT.base.hopfHaar.adjointSection_unit,
    FT.base.convActionApp_naturality f₀⟩,
   ⟨FT.toPreFibreTranscription.quotient_factorization,
    BruguieresTensorCongruence.transparent_double_braiding_trivialized K T X₀ hTrans⟩,
   ⟨(gerbe_braided_fibre_obstruction FT hChiral).2,
    hom_dirac_split qi gH gV,
    biprodOddDirac_sq gH xMinus,
    braidedWedgeProj_idem Ω₁ hq h2 hHecke,
    braided_comp_wedgeProj Ω₁ twoQInv hq hHecke⟩⟩

end QOU.PreTranscription.T2BraidedPreFibre
