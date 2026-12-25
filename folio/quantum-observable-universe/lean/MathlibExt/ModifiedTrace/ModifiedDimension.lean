import MathlibExt.ModifiedTrace.Presentation
import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.Tactic.LinearCombination

/-!
# Modified quantum dimensions

For simple objects, `S'(V, V')` is the scalar of a circle coloured `V` around a strand coloured `V'`
(`sPrime`). For a simple ambidextrous object `J` the class `A(J)` consists of the simple `V` for which
`S'(J, V)` is not a zero divisor, and `d_J(V) = d₀ S'(V, J) / S'(J, V)` in the ring of fractions of the
ground ring (`modDim`). Over a domain this is the definition of the paper, which asks that
`S'(J, V) ≠ 0`.

Reference: N. Geer, B. Patureau-Mirand, V. Turaev, *Modified quantum dimensions and re-normalized link
invariants*, Compos. Math. 145 (2009) (arXiv:0711.4229).
-/

set_option autoImplicit false

namespace MathlibExt

open CategoryTheory MonoidalCategory BraidedCategory BalancedCategory

namespace RibbonTrace

/-- Closing the strand that is left gives the full trace, on the left as well. -/
theorem trR_ptrL {C : Type*} [Category C] [MonoidalCategory C] [BraidedCategory C]
    [RightRigidCategory C] [RibbonCategory C] {X Y : C} (f : Y ⊗ X ⟶ Y ⊗ X) :
    trR (ptrL f) = trR f := by
  rw [ptrL_eq_ptrR, trR_ptrR, trR_conj]

variable {C : Type*} [Category C] [MonoidalCategory C] [BraidedCategory C] [RightRigidCategory C]
  [RibbonCategory C]

/-- If the braiding of `J` with itself commutes with every endomorphism of `J ⊗ J`, then `J` is
ambidextrous. -/
theorem isAmbidextrous_of_braiding_comm {J : C}
    (h : ∀ f : J ⊗ J ⟶ J ⊗ J, f ≫ (β_ J J).hom = (β_ J J).hom ≫ f) : IsAmbidextrous J := by
  intro f
  rw [ptrL_eq_ptrR, ← reassoc_of% (h f), Iso.hom_inv_id, Category.comp_id]

variable [Preadditive C] [MonoidalPreadditive C] {R : Type*} [CommRing R] [Linear R C]
  [MonoidalLinear R C]

theorem trR_eq_bracket_smul {V : C} (hV : IsSimpleObj R V) (f : V ⟶ V) :
    trR f = hV.bracket f • dimR V := by
  conv_lhs => rw [← hV.bracket_smul f, trR_smul]
  rfl

/-- A simple object is ambidextrous if a multiple of its dimension determines the scalar. Over a
domain this says that the dimension is not zero. -/
theorem isAmbidextrous_of_dimR {J : C} (hJ : IsSimpleObj R J)
    (hd : Function.Injective fun r : R => r • dimR J) : IsAmbidextrous J := by
  intro f
  rw [← hJ.bracket_smul (ptrL f), ← hJ.bracket_smul (ptrR f)]
  congr 1
  apply hd
  show hJ.bracket (ptrL f) • dimR J = hJ.bracket (ptrR f) • dimR J
  rw [← trR_eq_bracket_smul, ← trR_eq_bracket_smul, trR_ptrL, trR_ptrR]

/-- `S'(V, V')`: the scalar of a circle coloured `V` around a strand coloured `V'`. -/
noncomputable def sPrime (V : C) {V' : C} (h : IsSimpleObj R V') : R := h.bracket (openHopf V' V)

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
/-- `S'(V, V')` acts on `V'` as the circle coloured `V`. -/
theorem sPrime_smul (V : C) {V' : C} (h : IsSimpleObj R V') :
    sPrime V h • 𝟙 V' = openHopf V' V := h.bracket_smul _

/-- **The exchange identity**: for simple `U`, `V`, `W` with `W` ambidextrous,
`S'(U,W) S'(W,V) ⟨tr_V T⟩ = S'(V,W) S'(W,U) ⟨tr_U T⟩`. No scalar has to be invertible. -/
theorem key_lemma {U V W : C} (hU : IsSimpleObj R U) (hV : IsSimpleObj R V)
    (hW : IsSimpleObj R W) (hA : IsAmbidextrous W) (T : U ⊗ V ⟶ U ⊗ V) :
    sPrime U hW * sPrime W hV * hU.bracket (ptrR T) =
      sPrime V hW * sPrime W hU * hV.bracket (ptrL T) := by
  have hu := (sPrime_smul W hU).symm
  have hv := (sPrime_smul W hV).symm
  have h := Presentation.tr_ptrR_ptrL hW hA (Presentation.circle hu) (Presentation.circle hv) T
  rw [← hU.bracket_smul (ptrR T), ← hV.bracket_smul (ptrL T), Presentation.tr_circle,
    Presentation.tr_circle] at h
  change sPrime W hV * (_ * sPrime U hW) = sPrime W hU * (_ * sPrime V hW) at h
  linear_combination h

/-- If `W` is ambidextrous and `S'(U,W) S'(W,U)` can be cancelled, then `U` is ambidextrous. -/
theorem isAmbidextrous_of_sPrime {U W : C} (hU : IsSimpleObj R U) (hW : IsSimpleObj R W)
    (hA : IsAmbidextrous W) (h : IsLeftRegular (sPrime U hW * sPrime W hU)) :
    IsAmbidextrous U := by
  intro f
  rw [← hU.bracket_smul (ptrL f), ← hU.bracket_smul (ptrR f)]
  exact congrArg (· • 𝟙 U) (h (key_lemma hU hU hW hA f).symm)

/-! ### Modified dimension -/

/-- **The class `A(J)`**: simple objects `V` for which `S'(J, V)` is not a zero divisor. -/
structure InClass {J : C} (hJ : IsSimpleObj R J) (V : C) : Prop where
  simple : IsSimpleObj R V
  regular : sPrime J simple ∈ nonZeroDivisors R

variable {K : Type*} [CommRing K] [Algebra R K] [IsFractionRing R K]

/-- **The modified dimension** `d_J(V) = d₀ S'(V, J) / S'(J, V)`. -/
noncomputable def modDim (d₀ : K) {J : C} (hJ : IsSimpleObj R J) {V : C} (hV : InClass hJ V) : K :=
  d₀ * IsLocalization.mk' K (sPrime V hJ) ⟨sPrime J hV.simple, hV.regular⟩

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
theorem modDim_mul (d₀ : K) {J : C} (hJ : IsSimpleObj R J) {V : C} (hV : InClass hJ V) :
    modDim d₀ hJ hV * algebraMap R K (sPrime J hV.simple) = d₀ * algebraMap R K (sPrime V hJ) := by
  rw [modDim, mul_assoc]
  exact congrArg (d₀ * ·) (IsLocalization.mk'_spec K _ _)

/-- Cutting either of two strands with colours in `A(J)` gives the same value:
`d_J(U) ⟨tr_V T⟩ = d_J(V) ⟨tr_U T⟩`. -/
theorem modDim_mul_bracket (d₀ : K) {J : C} (hJ : IsSimpleObj R J) (hA : IsAmbidextrous J)
    {U V : C} (hU : InClass hJ U) (hV : InClass hJ V) (T : U ⊗ V ⟶ U ⊗ V) :
    modDim d₀ hJ hU * algebraMap R K (hU.simple.bracket (ptrR T)) =
      modDim d₀ hJ hV * algebraMap R K (hV.simple.bracket (ptrL T)) := by
  have h := congrArg (algebraMap R K) (key_lemma hU.simple hV.simple hJ hA T)
  simp only [map_mul] at h
  have hu := IsLocalization.map_units K ⟨sPrime J hU.simple, hU.regular⟩
  have hv := IsLocalization.map_units K ⟨sPrime J hV.simple, hV.regular⟩
  refine (hu.mul hv).mul_right_cancel ?_
  linear_combination d₀ * h +
    algebraMap R K (hU.simple.bracket (ptrR T)) * algebraMap R K (sPrime J hV.simple) *
      modDim_mul d₀ hJ hU -
    algebraMap R K (hV.simple.bracket (ptrL T)) * algebraMap R K (sPrime J hU.simple) *
      modDim_mul d₀ hJ hV

/-- The Hopf link, two ways: `S'(V,J) dim J = S'(J,V) dim V`. -/
theorem sPrime_smul_dimR {J V : C} (hJ : IsSimpleObj R J) (hV : IsSimpleObj R V) :
    sPrime V hJ • dimR J = sPrime J hV • dimR V := by
  rw [sPrime, sPrime, ← trR_eq_bracket_smul, ← trR_eq_bracket_smul, openHopf, openHopf, trR_ptrR,
    trR_ptrR, trR_comp_comm]

/-- The dimension of `V` as an element of the ground ring, when the unit object is simple. -/
noncomputable def dimScalar (h1 : IsSimpleObj R (𝟙_ C)) (V : C) : R := h1.bracket (dimR V)

/-- `d₀ dim V = dim J · d_J(V)` for `V ∈ A(J)`: evaluate the Hopf link coloured `J`, `V`. -/
theorem dim_eq_modDim (h1 : IsSimpleObj R (𝟙_ C)) (d₀ : K) {J : C} (hJ : IsSimpleObj R J) {V : C}
    (hV : InClass hJ V) : d₀ * algebraMap R K (dimScalar h1 V) =
      algebraMap R K (dimScalar h1 J) * modDim d₀ hJ hV := by
  have h := congrArg (fun x => algebraMap R K (h1.bracket x)) (sPrime_smul_dimR hJ hV.simple)
  simp only [h1.bracket_smul', map_mul] at h
  refine (IsLocalization.map_units K ⟨sPrime J hV.simple, hV.regular⟩).mul_right_cancel ?_
  simp only [dimScalar]
  linear_combination -d₀ * h - algebraMap R K (h1.bracket (dimR J)) * modDim_mul d₀ hJ hV

end RibbonTrace
end MathlibExt
