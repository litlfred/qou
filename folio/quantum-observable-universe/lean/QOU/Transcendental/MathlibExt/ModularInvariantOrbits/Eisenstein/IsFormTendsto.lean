import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Eisenstein.IsFormThD

/-!
# `G₄` and `G₆` in theta nullvalues: `IsForm.tendsto`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `IsForm.tendsto`
-/

set_option autoImplicit false
open MathlibExt.SingularModuli
open Complex hiding I
open Complex (I)
open Filter Topology Set Asymptotics EisensteinSeries
open scoped Real

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

variable {k : ℕ} {f g : ℂ → ℂ}

theorem IsForm.tendsto (hf : IsForm k f) : ∃ c, Tendsto f (comap Complex.im atTop) (𝓝 c) :=
  ⟨_, Function.Periodic.tendsto_at_I_inf one_pos (by simpa using hf.add_one)
    (eventually_im_pos.mono hf.diff) (hf.bdd.trans (isBigO_refl _ _))⟩

end

end MathlibExt.ModularInvariantOrbits
