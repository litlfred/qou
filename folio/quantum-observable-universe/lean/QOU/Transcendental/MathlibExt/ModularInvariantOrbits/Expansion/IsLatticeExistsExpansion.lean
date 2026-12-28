import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Expansion.ExistsEqPowMul

/-!
# The expansion of the Weierstrass function at `0`: `IsLattice.exists_expansion`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `IsLattice.exists_expansion`
-/

set_option autoImplicit false
open Filter Topology Set

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

variable {G : Type*} [AddCommGroup G] {ω : G →+ ℂ}

/-- **The regular part at `0`**: `℘ = z⁻² + 3 G₄ z² + 5 G₆ z⁴ + z⁵ k(z)` with `k` analytic. -/
theorem IsLattice.exists_expansion (h : IsLattice ω) :
    ∃ k : ℂ → ℂ, AnalyticAt ℂ k 0 ∧ ∀ᶠ z in 𝓝 (0 : ℂ),
      wp ω z = (z ^ 2)⁻¹ + z ^ 2 * (3 * eis ω 4 + 5 * eis ω 6 * z ^ 2 + z ^ 3 * k z) := by
  obtain ⟨f, hf, e⟩ := h.exists_reg 0
  rw [map_zero] at hf
  simp only [map_zero, sub_zero] at e
  have h1 : (fun z => wp ω z - (z ^ 2)⁻¹ - (3 * eis ω 4 * z ^ 2 + 5 * eis ω 6 * z ^ 4)) =
      fun z => f z - (3 * eis ω 4 * z ^ 2 + 5 * eis ω 6 * z ^ 4) := by
    funext z; rw [e]; ring
  have h2 := h.wp_expansion
  rw [h1] at h2
  obtain ⟨k, hk, hk'⟩ := exists_eq_pow_mul (hf.sub (by fun_prop)) h2
  refine ⟨k, hk, hk'.mono fun z hz => ?_⟩
  rw [Pi.sub_apply] at hz
  rw [e]; linear_combination hz

end

end MathlibExt.ModularInvariantOrbits
