import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Families.IsFamAdd

/-!
# Families of forms: `IsFam.pow`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `IsFam.pow`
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

theorem IsFam.pow (hG : IsFam k c d e G) (n : ℕ) :
    IsFam (k * n) (c ^ n) (d ^ n) (e ^ n) fun i τ => G i τ ^ n where
  diff i τ h := (hG.diff i τ h).pow n
  add_one i τ h := by rw [hG.add_one i τ h, mul_pow]
  low i τ h := by rw [hG.low i τ h, mul_pow, mul_pow, pow_mul]
  ell i τ h := by rw [hG.ell i τ h, mul_pow, mul_pow, pow_mul]
  bdd i := by simpa using (hG.bdd i).pow n
  bdd_zero i := by simpa [pow_mul, div_pow] using (hG.bdd_zero i).pow n

end

end MathlibExt.BringSchottkyZeros
