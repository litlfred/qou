import QOU.Transcendental.FluidDynamics.KhesinHelicityR3.HasCompactSupportPushVF

/-!
# QOU.FluidDynamics.KhesinHelicityR3 — helicity is invariant under volume-preserving maps (ℝ³)

-- Ref: [helicity03mmj] Khesin, *Geometry of higher helicities*, Def. 2.1 and Thm. 2.2 (§2,
-- p. 991); attributed there to Arnold, *The asymptotic Hopf invariant and its applications* (1974).

**Scope modelled.** Khesin states Thm. 2.2 on a 3-manifold `M` with volume form `μ`, for a
null-homologous divergence-free field `ξ` and a diffeomorphism `φ` with `φ^*μ = μ`. Mathlib has no
exterior derivative, wedge product or integration of forms on manifolds, so this file proves the
coordinate case `M = ℝ³` with its Lebesgue volume, where `ω_ξ = i_ξ μ`, `d⁻¹ω_ξ` is a vector
potential `A` with `curl A = ξ`, and `H(ξ) = ∫ ξ ⬝ᵥ A`. It is a special case of the source
theorem, not the theorem on a general `M`.

**Proved here, sorry-free.**
* `dForm_pullCov`: naturality of `d` on 1-forms, `d(ψ^*A)(u,v) = dA(Dψ u, Dψ v)`, from the
  symmetry of `D²ψ` (Schwarz, `ContDiffAt.isSymmSndFDerivAt`).
* `curl_pullCov`: `curl(ψ^*A) = adj(Dψ) · (curl A ∘ ψ)`, via the cofactor identity
  `(Mu) × (Mv) = adj(M)ᵀ(u × v)`.
* `VolDiffeo.curl_pullPot`: for `det Dφ = 1`, `adj(Dφ⁻¹) = Dφ ∘ φ⁻¹`, so the transported potential
  `(φ⁻¹)^*A` is a potential of the push-forward `φ_*ξ = (Dφ · ξ) ∘ φ⁻¹`.
* `helicity_pushVF_pullPot`: `H(φ_*ξ, (φ⁻¹)^*A) = H(ξ, A)`, by the change-of-variables formula
  (`integral_image_eq_integral_abs_det_fderiv_smul`) with `|det Dφ| = 1`.
* `khesinTheorem22_of_gauge`: Thm. 2.2 with an arbitrary `C¹` potential of `φ_*ξ`, from the named
  hypothesis below.

**Named hypothesis.** `HelicityGaugeInvariance`: the helicity does not depend on the choice of
potential (the "independent of the primitive" clause of Def. 2.1). It needs the Poincaré lemma
on `ℝ³` and an integration by parts; see its docstring for why it is true.

**Reading chosen.** Khesin's `ξ` is divergence-free and null-homologous; on `ℝ³` this is the
existence of a potential, which is taken as the hypothesis `curl A = ξ` (so no separate
divergence condition is needed). Fields are compactly supported, so the helicity integral exists.
`curl` is defined from the exterior derivative of the 1-form `B ⬝ᵥ ·` (`dForm`), and
`curl_eq_classical` checks it is the classical curl for differentiable `B`.

§7c: the base ring is `ℝ`; the statement involves Lebesgue integration, derivatives of real
vector fields and a determinant condition, all archimedean, as in the source.

The earlier steps of this file are a chain of modules under `KhesinHelicityR3/`, one
archimedean step each (issue #12834).

Archimedean step: T1 khesinTheorem22_of_gauge
-/

open Matrix
namespace QOU.FluidDynamics.KhesinHelicityR3
open MeasureTheory

/-- **Gauge invariance of helicity** (named hypothesis). For a compactly supported field `ξ`
on `ℝ³` and any two `C¹` potentials with `curl A = curl A' = ξ`, `H(ξ, A) = H(ξ, A')`.

This is true: `A − A'` is curl-free on `ℝ³`, hence a gradient `∇f` (Poincaré lemma), and
`∫ ξ ⬝ᵥ ∇f = 0` by integration by parts against a cut-off of `f`, since `ξ = curl A` is
weakly divergence-free. Mathlib has neither the Poincaré lemma for `C¹` closed 1-forms on `ℝ³`
nor the integration by parts in this form, so it is carried as a hypothesis. It is the
"independent of the choice of primitive" clause of Khesin's Def. 2.1. -/
def HelicityGaugeInvariance : Prop :=
  ∀ ξ A A' : E3 → E3, HasCompactSupport ξ → ContDiff ℝ 1 A → ContDiff ℝ 1 A' →
    (∀ y, curl A y = ξ y) → (∀ y, curl A' y = ξ y) → helicity ξ A = helicity ξ A'

/-- **Khesin Thm. 2.2 on `ℝ³`**: for a volume-preserving `C²` diffeomorphism `φ` and a compactly
supported field `ξ = curl A`, the helicity of `φ_* ξ`, computed with *any* `C¹` potential, equals
the helicity of `ξ`.

Cited result: helicity03mmj#theorem:2.2 -/
def KhesinTheorem22 (φ : VolDiffeo) : Prop :=
  ∀ ξ A A' : E3 → E3, HasCompactSupport ξ → ContDiff ℝ 1 A → ContDiff ℝ 1 A' →
    (∀ y, curl A y = ξ y) → (∀ y, curl A' y = φ.pushVF ξ y) →
    helicity (φ.pushVF ξ) A' = helicity ξ A

/-- Thm. 2.2 on `ℝ³` follows from gauge invariance: the transported potential `(φ⁻¹)^* A` is a
`C¹` potential of `φ_* ξ` (`curl_pullPot`), with the same helicity (`helicity_pushVF_pullPot`). -/
theorem khesinTheorem22_of_gauge (hG : HelicityGaugeInvariance) (φ : VolDiffeo) :
    KhesinTheorem22 φ := by
  intro ξ A A' hξ hA hA' hcurl hcurl'
  rw [hG (φ.pushVF ξ) A' (φ.pullPot A) (φ.hasCompactSupport_pushVF hξ) hA'
      (φ.contDiff_pullPot hA) hcurl' (φ.curl_pullPot (hA.differentiable (by norm_num)) hcurl),
    helicity_pushVF_pullPot]

end QOU.FluidDynamics.KhesinHelicityR3
