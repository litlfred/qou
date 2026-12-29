import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Evaluation.EvlThS
import MathlibExt.BringSchottkyCoefficients.RelationA
import MathlibExt.BringSchottkyCoefficients.RelationB
import MathlibExt.BringSchottkyCoefficients.RelationC

/-!
# Identities between forms: `par_isBigO_thD`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `par_isBigO_thD`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology PowerSeries Asymptotics Equiv BringSchottkyRelation
open MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits
  MathlibExt.BringSchottkyPolynomial MathlibExt.BringSchottkyCoefficients
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

variable {k : ℕ} {c d e : ℂ} {G : Fin 3 → ℂ → ℂ}

theorem par_isBigO_thD : (fun τ => par 4 τ ^ 8) =O[comap Complex.im atTop] thD := by
  refine (decay_isBigO.congr_left (f₂ := fun τ => ‖par 4 τ ^ 8‖) fun τ => ?_).of_norm_left
  show _ = ‖par 4 τ ^ 8‖
  rw [norm_pow, norm_par, ← Real.exp_nat_mul]
  congr 1; push_cast; ring

end

end MathlibExt.BringSchottkyZeros
