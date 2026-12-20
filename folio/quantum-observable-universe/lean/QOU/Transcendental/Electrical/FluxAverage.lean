import Mathlib.Analysis.SpecialFunctions.Integrals.Basic

/-!
# The flux-weighted direction average behind the Drude 4/3

In the Landauer reading of Drude transport the mean free path `λ` and the
relaxation length `v_F τ` differ by the factor `2⟨cos θ⟩_flux`, where the average
of `cos θ` over the forward hemisphere is weighted by the flux through a plane,
which is itself `cos θ`. Writing `μ = cos θ`, the solid-angle element of an
isotropic distribution is `dμ dφ`, so

  `⟨cos θ⟩_flux = (∫₀¹ μ² dμ) / (∫₀¹ μ dμ) = (1/3)/(1/2) = 2/3`,

and `2⟨cos θ⟩_flux = 4/3`.

This file proves that number. It proves nothing about metals: the premise that
the carriers are isotropic over the hemisphere is the physics, and it is not
derived here (`docs/audits/2026-12-13-metallic-conductance-draft-review.md`, row 12).
-/

namespace QOU.Transcendental.Electrical.FluxAverage

open intervalIntegral

/-- The Drude-to-Landauer factor. For an isotropic forward hemisphere, with
`μ = cos θ`, the flux-weighted mean `(∫₀¹ μ² dμ)/(∫₀¹ μ dμ) = (1/3)/(1/2)` is `2/3`,
so `2⟨cos θ⟩_flux = 4/3`. This is the module's one archimedean statement. -/
theorem drude_landauer_factor :
    2 * ((∫ μ in (0 : ℝ)..1, μ ^ 2) / (∫ μ in (0 : ℝ)..1, μ)) = 4 / 3 := by
  rw [integral_pow, integral_id]; norm_num

end QOU.Transcendental.Electrical.FluxAverage
