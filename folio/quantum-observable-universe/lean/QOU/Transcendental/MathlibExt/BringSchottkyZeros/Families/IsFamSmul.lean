import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Families.IsFamSub

/-!
# Families of forms: `IsFam.smul`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `IsFam.smul`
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

theorem IsFam.smul (hG : IsFam k c d e G) (a : ℂ) : IsFam k c d e fun i τ => a * G i τ where
  diff i τ h := (hG.diff i τ h).const_mul a
  add_one i τ h := by rw [hG.add_one i τ h]; ring
  low i τ h := by rw [hG.low i τ h]; ring
  ell i τ h := by rw [hG.ell i τ h]; ring
  bdd i := (hG.bdd i).const_mul_left a
  bdd_zero i := by simpa [mul_div_assoc] using (hG.bdd_zero i).const_mul_left a

end

end MathlibExt.BringSchottkyZeros
