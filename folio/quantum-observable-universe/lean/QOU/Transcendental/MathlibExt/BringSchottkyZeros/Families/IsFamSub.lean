import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Families.IsFamMul

/-!
# Families of forms: `IsFam.sub`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `IsFam.sub`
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

theorem IsFam.sub (hG : IsFam k c d e G) (hH : IsFam k c d e H) :
    IsFam k c d e fun i τ => G i τ - H i τ where
  diff i τ h := (hG.diff i τ h).sub (hH.diff i τ h)
  add_one i τ h := by rw [hG.add_one i τ h, hH.add_one i τ h]; ring
  low i τ h := by rw [hG.low i τ h, hH.low i τ h]; ring
  ell i τ h := by rw [hG.ell i τ h, hH.ell i τ h]; ring
  bdd i := (hG.bdd i).sub (hH.bdd i)
  bdd_zero i := by simpa [sub_div] using (hG.bdd_zero i).sub (hH.bdd_zero i)

end

end MathlibExt.BringSchottkyZeros
