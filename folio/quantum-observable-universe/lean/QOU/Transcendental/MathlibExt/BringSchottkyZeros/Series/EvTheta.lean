import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Series.SqrtRelationNe

/-!
# Convergence of the theta constants: `ev_theta`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `ev_theta`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology PowerSeries BringSiegelFixedLine BringSchottkyRelation
  MathlibExt.BringSchottkyCoefficients
open MathlibExt.SingularModuli
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

variable {f g : PowerSeries ℤ} {F G : ℂ → ℂ}

theorem ev_theta (ε δ : ℤ) {m : ℤ} (hm : 0 < m) : ∃ F : ℂ → ℂ, Ev (theta1 ε δ m) F ∧
    ∀ τ, theta ε δ (m * τ) = F (par 4 τ) :=
  ⟨_, ev_theta1 ε δ hm, fun τ => theta_eq ε δ hm τ⟩

end

end MathlibExt.BringSchottkyZeros
