import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Families.IsFamSmul

/-!
# Families of forms: `IsFam.add`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `IsFam.add`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology Asymptotics Equiv
open MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits MathlibExt.BringSchottkyPolynomial
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

variable {k l : ℕ} {c d e c' d' e' : ℂ} {G H : Fin 3 → ℂ → ℂ}

theorem IsFam.add (hG : IsFam k c d e G) (hH : IsFam k c d e H) :
    IsFam k c d e fun i τ => G i τ + H i τ := by
  simpa using hG.sub (hH.smul (-1))

end

end MathlibExt.BringSchottkyZeros
