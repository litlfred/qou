import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Families.IsFamProd

/-!
# Families of forms: `IsFam.isForm5`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `IsFam.isForm5`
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

theorem IsFam.isForm5 {g : ℂ → ℂ} (hG : IsFam k 1 1 1 fun _ => g) : IsForm5 k g where
  diff := hG.diff 0
  add_one τ h := by rw [hG.add_one 0 τ h, one_mul]
  low τ h := by rw [hG.low 0 τ h, one_mul]
  ell τ h := by rw [hG.ell 0 τ h, one_mul]
  bdd := hG.bdd 0
  bdd_zero := hG.bdd_zero 0

end

end MathlibExt.BringSchottkyZeros
