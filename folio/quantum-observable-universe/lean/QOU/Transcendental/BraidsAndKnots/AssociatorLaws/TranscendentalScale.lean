import QOU.BraidsAndKnots.AssociatorLaws.Scale
import QOU.Transcendental.BraidsAndKnots.AssociatorLaws.FiniteCategory

/-!
# Deforming a symmetric monoidal category at a transcendental scale

Bean `qou-tnz5`. `FiniteCategory.lean` deforms a `ℂ`-linear symmetric monoidal category `C` with
finite-dimensional spaces of morphisms along `ħ t`, for a nilpotent `ħ`. Here `ħ` is replaced by a
complex number `c`. The associator `Φ(c t₁₂, c t₂₃)` is defined when `c t` is non-resonant, and that
holds for every `c` that is transcendental over a subring `K` of `ℂ` over which `t` is algebraic.

The hypothesis is an `AlgebraicFamily K I`: additive groups of endomorphisms, containing `t` and
stable under tensoring (`TensorFamily`), each element of which is a root of a nonzero polynomial
over `K`. Endomorphisms with rational matrix entries are an example, with `K = ℚ`. Then `transcendentalFamily`
is an admissible family for `c t`, so `Deformed (transcendentalFamily C Ψ F c hc)` is a braided
monoidal category for every associator `Ψ` on finite-dimensional `ℂ`-algebras.

Archimedean step: T2 transcendentalFamily

-- Ref: [drinfeld1990] Leningrad Math. J. 1 (1990) 1419–1457, §2
-/

universe v u w

namespace QOU.KZ.AssociatorLaws

open CategoryTheory MonoidalCategory Polynomial QOU.KZ.FuchsianFormal

variable (C : Type u) [Category.{v} C] [Preadditive C] [Linear ℂ C] [MonoidalCategory C]
  [MonoidalPreadditive C] [MonoidalLinear ℂ C] [SymmetricCategory C]

variable {C} in
/-- A `TensorFamily` of endomorphisms that are algebraic over a subring `K` of `ℂ`. -/
structure AlgebraicFamily (K : Type w) [CommRing K] [Algebra K ℂ] (I : InfBraiding C) extends
    TensorFamily I where
  /-- Every member is a root of a nonzero polynomial over `K`. -/
  algebraic : ∀ {X : C} {A : End X}, A ∈ S X →
    ∃ p : K[X], p ≠ 0 ∧ aeval A (p.map (algebraMap K ℂ)) = 0

variable [∀ X Y : C, Module.Finite ℂ (X ⟶ Y)] (Ψ : Associator finiteClass.{v})

/-- **The admissible family of `c t` at a transcendental scale `c`.** -/
noncomputable def transcendentalFamily {K : Type w} [CommRing K] [Algebra K ℂ]
    {I : InfBraiding C} (F : AlgebraicFamily K I) (c : ℂ) (hc : Transcendental K c) :
    AdmFamily (ofFinite C Ψ) (I.scale c) :=
  -- `K` embeds in `ℂ`, because a constant in the kernel would be an equation for `c`
  have hinj : Function.Injective (algebraMap K ℂ) := (injective_iff_map_eq_zero _).2 fun x hx =>
    by_contra fun h0 => hc ⟨Polynomial.C x, C_ne_zero.2 h0, by simpa using hx⟩
  haveI : CharZero K := ⟨fun m n h => Nat.cast_injective (R := ℂ) (by
    simpa using congrArg (algebraMap K ℂ) h)⟩
  have hu : ∀ q : K[X], q ≠ 0 → IsUnit (aeval c q) := fun q hq =>
    isUnit_iff_ne_zero.2 fun h => hc ⟨q, hq, h⟩
  have adm : ∀ {X : C} {A : End X}, A ∈ F.S X → (ofFinite C Ψ).Adm (X := X) (c • A) := by
    intro X A hA
    obtain ⟨p, hp, h⟩ := F.algebraic hA
    exact Ψ.adm_of_nonResonant (X := endAlg C X) (nonResonant_smul hu hp h)
  have joint : ∀ {X Y : C} {A : End X} {B : End Y}, A ∈ F.S X → B ∈ F.S Y →
      (ofFinite C Ψ).Joint (c • A) (c • B) := by
    intro X Y A B hA hB
    obtain ⟨p, hp, h⟩ := F.algebraic hA
    obtain ⟨q, hq, h'⟩ := F.algebraic hB
    obtain ⟨h1, h2⟩ := nonResonant_smul_pair hu
      { blockHom X Y with commutes' := blockHom_scalar X Y } hp hq h h'
    exact ⟨Ψ.adm_of_nonResonant (X := pairAlg C X Y) h1,
      Ψ.adm_of_nonResonant (X := endAlg (Mat_ C) (blockObj X Y)) h2⟩
  AdmFamily.ofScale F.toTensorFamily c adm joint

/-- **The braided monoidal category at a transcendental scale.** -/
noncomputable example {K : Type w} [CommRing K] [Algebra K ℂ]
    {I : InfBraiding C} (F : AlgebraicFamily K I) (c : ℂ) (hc : Transcendental K c) :
    BraidedCategory (Deformed (transcendentalFamily C Ψ F c hc)) := inferInstance

end QOU.KZ.AssociatorLaws
