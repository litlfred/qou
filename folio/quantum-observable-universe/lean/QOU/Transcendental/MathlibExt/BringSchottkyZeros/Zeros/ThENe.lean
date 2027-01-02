import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Zeros.ThTPow

/-!
# The zeros of the relation: `thE_ne`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `thE_ne`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology Asymptotics BringSchottkyRelation
open MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits MathlibExt.IntegralMobius
  MathlibExt.BringSchottkyPolynomial MathlibExt.BringSchottkyCoefficients
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

theorem thE_ne : ¬ ∀ τ : ℂ, 0 < τ.im → thE τ = 0 := fun h => by
  obtain ⟨x, hx, h3, h4, h2⟩ := tendsto_th
  have h1 : Tendsto thE (comap Complex.im atTop) (𝓝 (0 ^ 8 + x ^ 8 + x ^ 8)) :=
    ((h2.pow 8).add (h3.pow 8)).add (h4.pow 8)
  have h0 : Tendsto thE (comap Complex.im atTop) (𝓝 0) := by
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_im_pos] with τ hτ using (h τ hτ).symm
  have hne : (comap Complex.im atTop).NeBot := comap_neBot fun s hs => by
    obtain ⟨x, hx⟩ := Filter.nonempty_of_mem hs
    exact ⟨x * I, by simpa using hx⟩
  have e := tendsto_nhds_unique h1 h0
  exact pow_ne_zero 8 hx (by linear_combination e / 2)

end

end MathlibExt.BringSchottkyZeros
