import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Evaluation.ThEqTheta

/-!
# Evaluation of convergent series: `evl_thS`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `evl_thS`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology PowerSeries Asymptotics BringSchottkyRelation
open MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

/-- The theta constant of one variable as a convergent series. -/
def thS (ε δ : ℤ) (m : ℤ) (hm : 0 < m) : convS := ⟨theta1 ε δ m, _, ev_theta1 ε δ hm⟩

theorem evl_thS (ε δ : ℤ) {m : ℤ} (hm : 0 < m) {τ : ℂ} (hτ : 0 < τ.im) :
    evl (par 4 τ) (norm_par_lt (by norm_num) hτ) (thS ε δ m hm) = theta ε δ (m * τ) := by
  rw [thS, evl_eq _ (ev_theta1 ε δ hm), theta_eq ε δ hm τ]

end

end MathlibExt.BringSchottkyZeros
