import Mathlib.Geometry.Manifold.MFDeriv.SpecificFunctions
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Asymptotics.Lemmas
import Mathlib.LinearAlgebra.Dimension.Finrank
import QOU.BringsSurface.ReyesCaroccaWeierstrass

/-!
# Reyes-Carocca, Theorem 2, with `ℓ(nP)`, the genus and the curves defined

Nothing is left free. Compared with `ReyesCaroccaThm2`:
* `polesAt P n` is the space of holomorphic functions on `X ∖ {P}` with a pole of order at most `n`
  at `P`, and `ell P n` its dimension;
* `genus X` is the dimension of the space of holomorphic `1`-forms;
* `IsCurve X I` says that `X` is mapped bijectively onto the zero set of `I` in projective space by
  an immersion with holomorphic homogeneous coordinates.

The file states the theorem. The proof is `CompactSurface.reyesCaroccaThm2` in
`QOU/Transcendental/MathlibExt/CompactSurface/ReyesCaroccaTheorem.lean`.

Archimedean step: T2 statements about holomorphic functions on a compact Riemann surface
-/

set_option autoImplicit false

namespace QOU.BringsSurface.ReyesCaroccaCorrected

open scoped Manifold Topology
open Filter Asymptotics MvPolynomial
open QOU.BringsSurface.ReyesCaroccaWeierstrass

variable (X : CompactRiemannSurface)

/-- Holomorphic functions on `X ∖ {P}` with a pole of order at most `n` at `P`. The value at `P`
is set to `0`, so that a function on `X ∖ {P}` is counted once. -/
def polesAt (P : X.X) (n : ℕ) : Submodule ℂ (X.X → ℂ) where
  carrier := {f | f P = 0 ∧ (∀ x, x ≠ P → MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ) f x) ∧
    (fun x => (chartAt ℂ P x - chartAt ℂ P P) ^ n * f x) =O[𝓝[≠] P] fun _ => (1 : ℂ)}
  zero_mem' := ⟨rfl, fun _ _ => mdifferentiableAt_const, by
    
    have h : (fun _ : X.X => (0 : ℂ)) =O[𝓝[≠] P] fun _ => (1 : ℂ) := isBigO_zero _ _
    simpa using h⟩
  add_mem' := fun {f g} hf hg => ⟨by simp [hf.1, hg.1],
    fun x hx => (hf.2.1 x hx).add (hg.2.1 x hx), by
      simpa [mul_add] using hf.2.2.add hg.2.2⟩
  smul_mem' := fun c f hf => ⟨by simp [hf.1], fun x hx => (hf.2.1 x hx).const_smul c, by
    simpa [mul_left_comm] using hf.2.2.const_mul_left c⟩

/-- `ℓ(nP)`. -/
noncomputable def ell (P : X.X) (n : ℕ) : ℕ := Module.finrank ℂ (polesAt X P n)

/-- The coefficient of a form in the chart at `x₀`. -/
noncomputable def coeff (ω : ∀ x : X.X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ) (x₀ : X.X) (u : ℂ) : ℂ :=
  ω ((chartAt ℂ x₀).symm u) (mfderiv 𝓘(ℂ) 𝓘(ℂ) (chartAt ℂ x₀).symm u (1 : ℂ))

/-- Holomorphic `1`-forms: the coefficient is holomorphic in every chart. -/
def holomorphicForms : Submodule ℂ (∀ x : X.X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ) where
  carrier := {ω | ∀ x₀, DifferentiableOn ℂ (coeff X ω x₀) (chartAt ℂ x₀).target}
  zero_mem' := fun _ => differentiableOn_const (0 : ℂ)
  add_mem' := fun hf hg x₀ => (hf x₀).add (hg x₀)
  smul_mem' := fun c _ hf x₀ => (hf x₀).const_smul c

/-- The genus. -/
noncomputable def genus : ℕ := Module.finrank ℂ (holomorphicForms X)

/-- The Weierstrass weight of `P`. -/
noncomputable def weight (P : X.X) : ℕ := weightOf (genus X) (ell X P)

/-- `X` is the smooth projective curve with the equations `I`. The map `X → ℙⁿ` is given near each
point by a holomorphic lift `F` to `ℂⁿ⁺¹ ∖ {0}`, for which `F` and `F'` are independent. -/
def IsCurve {n : ℕ} (I : Set (MvPolynomial (Fin (n + 1)) ℂ)) : Prop :=
  ∃ F : X.X → X.X → Fin (n + 1) → ℂ,
    (∀ x₀, ∀ᶠ x in 𝓝 x₀, MDifferentiableAt 𝓘(ℂ) 𝓘(ℂ, Fin (n + 1) → ℂ) (F x₀) x ∧
      ∃ c : ℂ, c ≠ 0 ∧ F x₀ x = c • F x x) ∧
    (∀ x, LinearIndependent ℂ
      ![F x x, (mfderiv 𝓘(ℂ) 𝓘(ℂ, Fin (n + 1) → ℂ) (F x) x (1 : ℂ) : Fin (n + 1) → ℂ)]) ∧
    (∀ x y, (∃ c : ℂ, F x x = c • F y y) → x = y) ∧
    ∀ v : Fin (n + 1) → ℂ, v ≠ 0 →
      ((∀ p ∈ I, eval v p = 0) ↔ ∃ x, ∃ c : ℂ, c ≠ 0 ∧ v = c • F x x)

/-- **Reyes-Carocca 2022, Theorem 2**, with every quantity defined. -/
def ReyesCaroccaThm2 : Prop :=
  ∀ X : CompactRiemannSurface, 2 < genus X →
    (((∀ P Q, weight X P ≠ 0 → weight X Q ≠ 0 →
        ∃ φ : X.X ≃ₜ X.X, IsBiholomorphism φ ∧ φ P = Q) ∧
      ∀ P, weight X P ≠ 0 → weight X P = 1) ↔
    ((genus X = 4 ∧ IsCurve X bringEqs) ∨
      (genus X = 3 ∧ ∃ t : ℂ, KKAdmissible t ∧ t ≠ 0 ∧ t ≠ 3 ∧ IsCurve X {kkQuartic t})))

end QOU.BringsSurface.ReyesCaroccaCorrected
