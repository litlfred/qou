import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Eisenstein.TendstoNome

/-!
# `G₄` and `G₆` in theta nullvalues: `eventually_im_pos`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `eventually_im_pos`
-/

set_option autoImplicit false
open MathlibExt.SingularModuli
open Complex hiding I
open Complex (I)
open Filter Topology Set Asymptotics EisensteinSeries
open scoped Real

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

theorem eventually_im_pos : ∀ᶠ τ : ℂ in (comap Complex.im atTop), 0 < τ.im :=
  (tendsto_comap (f := Complex.im)).eventually (eventually_gt_atTop 0)

end

end MathlibExt.ModularInvariantOrbits
