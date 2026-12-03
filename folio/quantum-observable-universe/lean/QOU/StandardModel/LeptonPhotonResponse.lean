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
import QOU.StandardModel.Photon

namespace QOU.StandardModel.LeptonPhotonResponse

open QOU.Photon

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- The response of the trace `tr` of the word `e` to the photon of colour `c`. -/
def response (tr : A →ₗ[R] R) (e σ₀ : A) (σ₁ : Aˣ) (c : Colour R) : R :=
  tr (e * photon σ₀ σ₁ c)

/-- The chiral-vertex ("magnetic") amplitude `tr (e · σ₀σ₁⁻¹)`. -/
def vertexAmplitude (tr : A →ₗ[R] R) (e σ₀ : A) (σ₁ : Aˣ) : R :=
  tr (e * vertex σ₀ σ₁)

/-- **The response is affine in the colour weights.** -/
theorem response_expand (tr : A →ₗ[R] R) (e σ₀ : A) (σ₁ : Aˣ) (c : Colour R) :
    response tr e σ₀ σ₁ c
      = tr e + c.phi0 * tr (e * σ₀) + c.phi1 * tr (e * (σ₁ : A))
        + c.phi01 * vertexAmplitude tr e σ₀ σ₁ := by
  simp [response, vertexAmplitude, photon, mul_add, map_add,
    map_smul, smul_eq_mul]

/-- **The `φ₀₁` coefficient is the vertex amplitude**: the response to the pure
chiral-vertex photon `(0, 0, φ₀₁)` minus the bare response is `φ₀₁ · tr (e σ₀σ₁⁻¹)`. -/
theorem response_vertex_only (tr : A →ₗ[R] R) (e σ₀ : A) (σ₁ : Aˣ) (t : R) :
    response tr e σ₀ σ₁ ⟨0, 0, t⟩ - response tr e σ₀ σ₁ bare
      = t * vertexAmplitude tr e σ₀ σ₁ := by
  rw [response_expand, response_expand]
  simp [bare]

/-- **The vertex amplitude sees `σ₁` only through `σ₁⁻¹`**: multiplying the
word on the right by `σ₁` turns the vertex amplitude into the `σ₀` amplitude. -/
theorem vertexAmplitude_mul_sigma1 (tr : A →ₗ[R] R) (σ₀ : A) (σ₁ : Aˣ) (w : A) :
    tr (w * vertex σ₀ σ₁ * (σ₁ : A)) = tr (w * σ₀) := by
  rw [mul_assoc, vertex_mul]

end QOU.StandardModel.LeptonPhotonResponse
