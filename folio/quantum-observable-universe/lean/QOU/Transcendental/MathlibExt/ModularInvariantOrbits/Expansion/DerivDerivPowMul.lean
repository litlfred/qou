import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Expansion.IsLatticeExistsExpansion

/-!
# The expansion of the Weierstrass function at `0`: `deriv_deriv_pow_mul`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `deriv_deriv_pow_mul`
-/

set_option autoImplicit false
open Filter Topology Set

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

variable {G : Type*} [AddCommGroup G] {ω : G →+ ℂ}

/-- The second derivative of `z ^ (n + 2) u(z)` near `0`. -/
theorem deriv_deriv_pow_mul {u : ℂ → ℂ} (hu : AnalyticAt ℂ u 0) (n : ℕ) :
    ∀ᶠ z in 𝓝 (0 : ℂ), deriv (deriv fun z => z ^ (n + 2) * u z) z =
      z ^ n * (((n : ℂ) + 2) * (n + 1) * u z + 2 * (n + 2) * z * deriv u z +
        z ^ 2 * deriv (deriv u) z) := by
  have h1 : ∀ᶠ z in 𝓝 (0 : ℂ), HasDerivAt (fun z => z ^ (n + 2) * u z)
      (((n : ℂ) + 2) * z ^ (n + 1) * u z + z ^ (n + 2) * deriv u z) z :=
    hu.eventually_analyticAt.mono fun z hz => by
      refine ((hasDerivAt_pow (n + 2) z).mul hz.differentiableAt.hasDerivAt).congr_deriv ?_
      push_cast; rfl
  filter_upwards [h1.eventually_nhds, hu.eventually_analyticAt] with z hz hzu
  have h2 : deriv (fun z => z ^ (n + 2) * u z) =ᶠ[𝓝 z] fun z =>
      ((n : ℂ) + 2) * z ^ (n + 1) * u z + z ^ (n + 2) * deriv u z := hz.mono fun w hw => hw.deriv
  rw [h2.deriv_eq]
  have h3 := ((((hasDerivAt_pow (n + 1) z).const_mul ((n : ℂ) + 2)).mul
    hzu.differentiableAt.hasDerivAt).add
    ((hasDerivAt_pow (n + 2) z).mul hzu.deriv.differentiableAt.hasDerivAt)).deriv
  refine Eq.trans h3 ?_
  simp only [Nat.add_sub_cancel, show n + 2 - 1 = n + 1 by omega]
  push_cast
  ring

end

end MathlibExt.ModularInvariantOrbits
