import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Eisenstein.IsFormSubSmul

/-!
# `G₄` and `G₆` in theta nullvalues: `IsForm.pow`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `IsForm.pow`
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

theorem IsForm.pow (hf : IsForm k f) (n : ℕ) : IsForm (k * n) fun τ => f τ ^ n where
  diff τ h := (hf.diff τ h).pow n
  add_one τ := by rw [hf.add_one]
  inv τ h := by rw [hf.inv τ h, mul_pow, pow_mul]
  bdd := by simpa using hf.bdd.pow n

end

end MathlibExt.ModularInvariantOrbits
