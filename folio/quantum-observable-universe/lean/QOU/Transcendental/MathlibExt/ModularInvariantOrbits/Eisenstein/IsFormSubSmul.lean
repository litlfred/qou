import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Eisenstein.TendstoThENe

/-!
# `G₄` and `G₆` in theta nullvalues: `IsForm.sub_smul`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `IsForm.sub_smul`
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

theorem IsForm.sub_smul (hf : IsForm k f) (hg : IsForm k g) (c : ℂ) :
    IsForm k fun τ => f τ - c * g τ where
  diff τ h := (hf.diff τ h).sub ((hg.diff τ h).const_mul c)
  add_one τ := by rw [hf.add_one, hg.add_one]
  inv τ h := by rw [hf.inv τ h, hg.inv τ h]; ring
  bdd := hf.bdd.sub (hg.bdd.const_mul_left c)

end

end MathlibExt.ModularInvariantOrbits
