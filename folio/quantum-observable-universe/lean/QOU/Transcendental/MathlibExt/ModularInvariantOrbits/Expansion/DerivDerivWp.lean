import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Expansion.DerivDerivPowMul

/-!
# The expansion of the Weierstrass function at `0`: `deriv_deriv_wp`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `deriv_deriv_wp`
-/

set_option autoImplicit false
open Filter Topology Set

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

variable {G : Type*} [AddCommGroup G] {ω : G →+ ℂ}

/-- The second derivative of the Weierstrass function near `0`. -/
theorem deriv_deriv_wp {u : ℂ → ℂ} (hu : AnalyticAt ℂ u 0)
    (h : ∀ᶠ z in 𝓝 (0 : ℂ), wp ω z = (z ^ 2)⁻¹ + z ^ 2 * u z) :
    ∀ᶠ z in 𝓝[≠] (0 : ℂ), deriv (deriv (wp ω)) z =
      6 * (z ^ 4)⁻¹ + deriv (deriv fun z => z ^ 2 * u z) z := by
  have hd : ∀ z : ℂ, z ≠ 0 → HasDerivAt (fun z : ℂ => (z ^ 2)⁻¹) (-2 * (z ^ 3)⁻¹) z :=
    fun z hz => ((hasDerivAt_pow 2 z).inv (pow_ne_zero 2 hz)).congr_deriv (by
      field_simp; norm_num; ring)
  have hd' : ∀ z : ℂ, z ≠ 0 → HasDerivAt (fun z : ℂ => -2 * (z ^ 3)⁻¹) (6 * (z ^ 4)⁻¹) z :=
    fun z hz => (((hasDerivAt_pow 3 z).inv (pow_ne_zero 3 hz)).const_mul (-2)).congr_deriv (by
      field_simp; norm_num; ring)
  have ha : ∀ᶠ z in 𝓝 (0 : ℂ), AnalyticAt ℂ (fun z => z ^ 2 * u z) z :=
    hu.eventually_analyticAt.mono fun z hz => (analyticAt_id.pow 2).mul hz
  have h1 : ∀ᶠ z in 𝓝 (0 : ℂ), z ≠ 0 → deriv (wp ω) z =
      -2 * (z ^ 3)⁻¹ + deriv (fun z => z ^ 2 * u z) z := by
    filter_upwards [h.eventually_nhds, ha] with z h1 h2 h3
    rw [(show wp ω =ᶠ[𝓝 z] _ from h1).deriv_eq]
    exact ((hd z h3).add h2.differentiableAt.hasDerivAt).deriv
  rw [eventually_nhdsWithin_iff]
  filter_upwards [h1.eventually_nhds, ha] with z h2 h3 h4
  have h5 : deriv (wp ω) =ᶠ[𝓝 z] fun z => -2 * (z ^ 3)⁻¹ + deriv (fun z => z ^ 2 * u z) z := by
    filter_upwards [h2, isOpen_ne.mem_nhds h4] with w hw hw' using hw hw'
  rw [h5.deriv_eq]
  exact ((hd' z h4).add h3.deriv.differentiableAt.hasDerivAt).deriv

end

end MathlibExt.ModularInvariantOrbits
