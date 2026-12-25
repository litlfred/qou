import QOU.PreTranscription.T0CentreWeights
import Mathlib.CategoryTheory.Monoidal.Linear

/-!
# Stage `T2`: the twist on scalar objects, the monodromy on a summand, weights as centre characters
(candidate, scope (a), nothing wired; no `sorry`, no axioms beyond Mathlib)

Let `C` be a braided monoidal category, linear over a commutative ring `k`, with a
twist `θ` (`T0FullTwist.Twist`).  With no basis and no Lie algebra:

* `twist_tensor_scalar` — **multiplicativity**: if `θ_X = c • 𝟙`, `θ_Y = d • 𝟙` then
  `θ_{X ⊗ Y} = (c d) • M_{X,Y}`.
* `mono_on_summand` — for a summand `ι : Z ⟶ X ⊗ Y` with `θ_Z = e • 𝟙`:
  `(c d) • (ι ≫ M_{X,Y}) = e • ι`, i.e. the monodromy acts on the summand by `e / (c d)`.
  This is the whole categorical content of "Casimir defect"
  `c(Z) − c(X) − c(Y)` in the exponent.
* `IsWeight` — `a ∈ End(𝟭)` acts on `X` by the scalar `c`; weights are multiplicative
  (`IsWeight.comp`), additive and send `𝟙` to `1`: a **weight is a character of the categorical
  centre**.  Existence and uniqueness need Schur and a field: `SchurField`.
  This is the pre-transcription form of "the strand's label is a weight".
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace QOU.PreTranscription.T2TwistScalars

open CategoryTheory CategoryTheory.Limits MonoidalCategory BraidedCategory Module
open QOU.PreTranscription.T0FullTwist QOU.PreTranscription.T0TwistJetOrders
open QOU.PreTranscription.T0CentreWeights

universe v u

variable (k : Type*) [CommRing k]
variable {C : Type u} [Category.{v} C] [Preadditive C] [Linear k C]

section Twisted

variable [MonoidalCategory C] [BraidedCategory C] [MonoidalPreadditive C] [MonoidalLinear k C]

theorem tensorHom_smul_id {X Y : C} (c d : k) :
    (c • 𝟙 X) ⊗ₘ (d • 𝟙 Y) = (c * d) • 𝟙 (X ⊗ Y) := by
  rw [tensorHom_def]
  simp [smul_comm c d, mul_smul]

/-- **Multiplicativity on scalars.** -/
theorem twist_tensor_scalar (T : Twist C) {X Y : C} (c d : k)
    (hX : T.θ.hom.app X = c • 𝟙 X) (hY : T.θ.hom.app Y = d • 𝟙 Y) :
    T.θ.hom.app (X ⊗ Y) = (c * d) • mono X Y := by
  rw [balance_swap T X Y, hX, hY, tensorHom_smul_id k]
  simp [Linear.comp_smul]

/-- **Monodromy on a summand**: `(c d) • (ι ≫ M_{X,Y}) = e • ι`. -/
theorem mono_on_summand (T : Twist C) {X Y Z : C} (c d e : k) (ι : Z ⟶ X ⊗ Y)
    (hX : T.θ.hom.app X = c • 𝟙 X) (hY : T.θ.hom.app Y = d • 𝟙 Y)
    (hZ : T.θ.hom.app Z = e • 𝟙 Z) :
    (c * d) • (ι ≫ mono X Y) = e • ι := by
  have hn := T.θ.hom.naturality ι
  simp only [Functor.id_map, Functor.id_obj] at hn
  rw [twist_tensor_scalar k T c d hX hY, hZ] at hn
  simpa [Linear.comp_smul, Linear.smul_comp] using hn

end Twisted

/-! ### Weights as characters of the categorical centre -/

/-- **Scalar-simple object** (the content of Schur's lemma): every endomorphism of `X` is a scalar.
Over an algebraically closed field this holds for every simple `X` with finite-dimensional
endomorphisms (Mathlib `CategoryTheory.endomorphism_simple_eq_smul_id`); here it is a hypothesis,
so the file stays over a commutative ring. -/
def ScalarSimple (X : C) : Prop := ∀ f : X ⟶ X, ∃ c : k, f = c • 𝟙 X

/-- **Schur form of the twist**: on a scalar-simple object the twist is a scalar. -/
theorem twist_scalar_of_scalarSimple [MonoidalCategory C] [BraidedCategory C] (T : Twist C)
    {X : C} (h : ScalarSimple k X) : ∃ c : k, T.θ.hom.app X = c • 𝟙 X :=
  h (T.θ.hom.app X)

/-- `c` is the weight of `a ∈ End(𝟭)` on `X`: `a` acts on `X` as the scalar `c`.
A relation, not a function, so no choice is needed. -/
def IsWeight (a : Centre C) (X : C) (c : k) : Prop := a.app X = c • 𝟙 X

theorem exists_weight {X : C} (h : ScalarSimple k X) (a : Centre C) : ∃ c : k, IsWeight k a X c :=
  h (a.app X)

/-- The weight is unique when scalars act faithfully on `X` (`c • 𝟙 = d • 𝟙 → c = d`; true for a
nonzero simple object over a field). -/
theorem IsWeight.unique {a : Centre C} {X : C} {c d : k}
    (hfaith : ∀ c d : k, c • 𝟙 X = d • 𝟙 X → c = d)
    (hc : IsWeight k a X c) (hd : IsWeight k a X d) : c = d :=
  hfaith c d (hc.symm.trans hd)

theorem IsWeight.comp {a b : Centre C} {X : C} {c d : k}
    (hc : IsWeight k a X c) (hd : IsWeight k b X d) : IsWeight k (a ≫ b) X (c * d) := by
  unfold IsWeight at *
  simp only [NatTrans.comp_app]
  rw [hc, hd]
  simp [Linear.comp_smul, smul_smul, mul_comm]

theorem isWeight_id (X : C) : IsWeight k (𝟙 (𝟭 C)) X 1 := by
  unfold IsWeight
  simp

theorem IsWeight.add {a b : Centre C} {X : C} {c d : k}
    (hc : IsWeight k a X c) (hd : IsWeight k b X d) : IsWeight k (a + b) X (c + d) := by
  unfold IsWeight at *
  simp only [NatTrans.app_add]
  rw [hc, hd, add_smul]

end QOU.PreTranscription.T2TwistScalars
