/-
  Lepton response to the photon: the linear coefficients of a trace functional
  on `e · γ(φ)`, with `γ(φ) = 𝟙 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹` (`QOU.Photon.photon`).

  This file only DEFINES the response coefficients and proves that the response
  is affine in the colour weights, with the coefficient of `φ₀₁` (the chiral
  vertex) equal to `tr (e · σ₀σ₁⁻¹)`. It does NOT identify any coefficient with
  a lepton `g` factor: that identification needs a choice of normalising
  ("charge") channel, which is open and is not made here.

  Generic commutative ring `R`, any `R`-algebra `A`, any `R`-linear functional
  `tr` (§7c: no ordering, no Real construct). The electron word `σ₀σ₁σ₀` is the
  intended `e`, but nothing below depends on it.

  -- Ref: [leitner2026] def:photon; magnetic-moment follow-up (PR #10951)
-/
import Mathlib.Algebra.Group.Hom.Defs
import Mathlib.Data.FunLike.Basic
import QOU.StandardModel.Photon

namespace QOU.StandardModel.LeptonPhotonResponse

open QOU.Photon

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- Pre-fibre `R`-linear trace functional `A →+ R` on an `R`-algebra `A`. -/
structure RLinearTrace (R A : Type*) [CommRing R] [Ring A] [Algebra R A] extends A →+ R where
  map_smul' : ∀ (r : R) (x : A), toFun (r • x) = r * toFun x

instance : FunLike (RLinearTrace R A) A R where
  coe f := f.toFun
  coe_injective' f g h := by
    cases f
    cases g
    congr
    exact DFunLike.coe_injective h

instance : AddMonoidHomClass (RLinearTrace R A) A R where
  map_add f := f.map_add'
  map_zero f := f.map_zero'

@[simp]
theorem RLinearTrace.map_smul (tr : RLinearTrace R A) (r : R) (x : A) :
    tr (r • x) = r * tr x :=
  tr.map_smul' r x

/-- The response of the trace `tr` of the word `e` to the photon of colour `c`. -/
def response (tr : RLinearTrace R A) (e σ₀ : A) (σ₁ : Aˣ) (c : Colour R) : R :=
  tr (e * photon σ₀ σ₁ c)

/-- The chiral-vertex ("magnetic") amplitude `tr (e · σ₀σ₁⁻¹)`. -/
def vertexAmplitude (tr : RLinearTrace R A) (e σ₀ : A) (σ₁ : Aˣ) : R :=
  tr (e * vertex σ₀ σ₁)

/-- **The response is affine in the colour weights.** -/
theorem response_expand (tr : RLinearTrace R A) (e σ₀ : A) (σ₁ : Aˣ) (c : Colour R) :
    response tr e σ₀ σ₁ c
      = tr e + c.phi0 * tr (e * σ₀) + c.phi1 * tr (e * (σ₁ : A))
        + c.phi01 * vertexAmplitude tr e σ₀ σ₁ := by
  simp [response, vertexAmplitude, photon, mul_add, map_add, RLinearTrace.map_smul]

/-- **The `φ₀₁` coefficient is the vertex amplitude**: the response to the pure
chiral-vertex photon `(0, 0, φ₀₁)` minus the bare response is `φ₀₁ · tr (e σ₀σ₁⁻¹)`. -/
theorem response_vertex_only (tr : RLinearTrace R A) (e σ₀ : A) (σ₁ : Aˣ) (t : R) :
    response tr e σ₀ σ₁ ⟨0, 0, t⟩ - response tr e σ₀ σ₁ bare
      = t * vertexAmplitude tr e σ₀ σ₁ := by
  rw [response_expand, response_expand]
  simp [bare]

/-- **The vertex amplitude sees `σ₁` only through `σ₁⁻¹`**: multiplying the
word on the right by `σ₁` turns the vertex amplitude into the `σ₀` amplitude. -/
theorem vertexAmplitude_mul_sigma1 (tr : RLinearTrace R A) (σ₀ : A) (σ₁ : Aˣ) (w : A) :
    tr (w * vertex σ₀ σ₁ * (σ₁ : A)) = tr (w * σ₀) := by
  rw [mul_assoc, vertex_mul]

end QOU.StandardModel.LeptonPhotonResponse
