import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Families.IsFamPow

/-!
# Families of forms: `IsFam.prod`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `IsFam.prod`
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

/-- The product of the three functions is a form. -/
theorem IsFam.prod (hG : IsFam k 1 1 1 G) : IsForm5 (k * 3) fun τ => ∏ i, G i τ where
  diff τ h := DifferentiableAt.fun_finset_prod fun i _ => hG.diff i τ h
  add_one τ h := by
    simp only [hG.add_one _ τ h, one_mul]
    exact Equiv.prod_comp (swap 1 2) fun i => G i τ
  low τ h := by
    simp only [hG.low _ τ h, one_mul, Finset.prod_mul_distrib, Finset.prod_const, pow_mul]
    rw [Equiv.prod_comp (swap 0 2) fun i => G i τ]; simp
  ell τ h := by
    simp only [hG.ell _ τ h, one_mul, Finset.prod_mul_distrib, Finset.prod_const, pow_mul]
    rw [Equiv.prod_comp (swap 0 1) fun i => G i τ]; simp
  bdd := by simpa using IsBigO.finsetProd (s := Finset.univ) fun i _ => hG.bdd i
  bdd_zero := by
    simpa [Finset.prod_div_distrib, pow_mul] using
      IsBigO.finsetProd (s := Finset.univ) fun i _ => hG.bdd_zero i

end

end MathlibExt.BringSchottkyZeros
