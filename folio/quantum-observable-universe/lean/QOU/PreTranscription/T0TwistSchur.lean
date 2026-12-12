import QOU.PreTranscription.T0CentreWeights
import Mathlib.CategoryTheory.Preadditive.Schur
import Mathlib.CategoryTheory.Monoidal.Linear

/-!
# Stage `T0`: Schur for the twist, the monodromy on a summand, weights as centre characters
(candidate, scope (a), nothing wired; no `sorry`, no axioms beyond Mathlib)

Let `C` be a braided monoidal category, linear over an algebraically closed field `k`, with a
twist `θ` (`T0FullTwist.Twist`).  With no basis and no Lie algebra:

* `twist_simple_scalar` — **Schur**: on a simple `X` (finite-dimensional endomorphisms) the twist
  is a scalar, `θ_X = c • 𝟙_X`.  Same for any element of the categorical centre.
* `twist_tensor_scalar` — **multiplicativity**: if `θ_X = c • 𝟙`, `θ_Y = d • 𝟙` then
  `θ_{X ⊗ Y} = (c d) • M_{X,Y}`.
* `mono_on_summand` — for a summand `ι : Z ⟶ X ⊗ Y` with `θ_Z = e • 𝟙`:
  `(c d) • (ι ≫ M_{X,Y}) = e • ι`, i.e. the monodromy acts on the summand by `e / (c d)`.
  This is the whole categorical content of "Casimir defect"
  `c(Z) − c(X) − c(Y)` in the exponent.
* `centreWeight` — the scalar by which a centre element acts on a simple `X`; it is multiplicative
  (`centreWeight_comp`) and sends `𝟙` to `1`: a **weight is a character of the categorical centre**.
  This is the pre-transcription form of "the strand's label is a weight".
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace QOU.PreTranscription.T0TwistSchur

open CategoryTheory CategoryTheory.Limits MonoidalCategory BraidedCategory Module
open QOU.PreTranscription.T0FullTwist QOU.PreTranscription.T0TwistJetOrders
open QOU.PreTranscription.T0CentreWeights

universe v u

variable (k : Type*) [Field k] [IsAlgClosed k]
variable {C : Type u} [Category.{v} C] [Preadditive C] [Linear k C] [HasKernels C]

/-- **Schur for the centre**: any natural endomorphism of the identity acts on a simple object
by a scalar. -/
theorem centre_simple_scalar (a : Centre C) (X : C) [Simple X]
    [FiniteDimensional k (X ⟶ X)] : ∃ c : k, a.app X = c • 𝟙 X := by
  obtain ⟨c, hc⟩ := endomorphism_simple_eq_smul_id k (show X ⟶ X from a.app X)
  exact ⟨c, hc.symm⟩

section Twisted

variable [MonoidalCategory C] [BraidedCategory C] [MonoidalPreadditive C] [MonoidalLinear k C]

/-- **Schur for the twist.** -/
theorem twist_simple_scalar (T : Twist C) (X : C) [Simple X]
    [FiniteDimensional k (X ⟶ X)] : ∃ c : k, T.θ.hom.app X = c • 𝟙 X :=
  centre_simple_scalar k T.θ.hom X

omit [IsAlgClosed k] [HasKernels C] in
theorem tensorHom_smul_id {X Y : C} (c d : k) :
    (c • 𝟙 X) ⊗ₘ (d • 𝟙 Y) = (c * d) • 𝟙 (X ⊗ Y) := by
  rw [tensorHom_def]
  simp [smul_comm c d, mul_smul]

omit [IsAlgClosed k] [HasKernels C] in
/-- **Multiplicativity on scalars.** -/
theorem twist_tensor_scalar (T : Twist C) {X Y : C} (c d : k)
    (hX : T.θ.hom.app X = c • 𝟙 X) (hY : T.θ.hom.app Y = d • 𝟙 Y) :
    T.θ.hom.app (X ⊗ Y) = (c * d) • mono X Y := by
  rw [balance_swap T X Y, hX, hY, tensorHom_smul_id k]
  simp [Linear.comp_smul]

omit [IsAlgClosed k] [HasKernels C] in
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

theorem smul_id_inj {X : C} [Simple X] {c d : k} (h : c • 𝟙 X = d • 𝟙 X) : c = d := by
  by_contra hne
  have h0 : (c - d) • 𝟙 X = 0 := by rw [sub_smul, h, sub_self]
  have : 𝟙 X = 0 := by
    have := congrArg (fun f => (c - d)⁻¹ • f) h0
    simpa [smul_smul, inv_mul_cancel₀ (sub_ne_zero.mpr hne)] using this
  exact id_nonzero X this

/-- The weight: the scalar by which `a ∈ End(𝟭)` acts on the simple object `X`. -/
noncomputable def centreWeight (a : Centre C) (X : C) [Simple X]
    [FiniteDimensional k (X ⟶ X)] : k :=
  Classical.choose (endomorphism_simple_eq_smul_id k (show X ⟶ X from a.app X))

theorem centreWeight_spec (a : Centre C) (X : C) [Simple X] [FiniteDimensional k (X ⟶ X)] :
    a.app X = centreWeight k a X • 𝟙 X :=
  (Classical.choose_spec (endomorphism_simple_eq_smul_id k (show X ⟶ X from a.app X))).symm

theorem centreWeight_unique (a : Centre C) (X : C) [Simple X] [FiniteDimensional k (X ⟶ X)]
    (c : k) (h : a.app X = c • 𝟙 X) : c = centreWeight k a X :=
  smul_id_inj k (h.symm.trans (centreWeight_spec k a X))

/-- **A weight is a ring character of the centre**: multiplicative (centre product = composition). -/
theorem centreWeight_comp (a b : Centre C) (X : C) [Simple X] [FiniteDimensional k (X ⟶ X)] :
    centreWeight k (a ≫ b) X = centreWeight k a X * centreWeight k b X := by
  symm
  apply centreWeight_unique
  simp only [NatTrans.comp_app]
  rw [centreWeight_spec k a X, centreWeight_spec k b X]
  simp [Linear.comp_smul, smul_smul, mul_comm]

theorem centreWeight_id (X : C) [Simple X] [FiniteDimensional k (X ⟶ X)] :
    centreWeight k (𝟙 (𝟭 C)) X = 1 := by
  symm
  apply centreWeight_unique
  simp

/-- Additivity: a weight is also additive on the centre (it is a ring homomorphism). -/
theorem centreWeight_add (a b : Centre C) (X : C) [Simple X] [FiniteDimensional k (X ⟶ X)] :
    centreWeight k (a + b) X = centreWeight k a X + centreWeight k b X := by
  symm
  apply centreWeight_unique
  simp only [NatTrans.app_add]
  rw [centreWeight_spec k a X, centreWeight_spec k b X, add_smul]

end QOU.PreTranscription.T0TwistSchur
