import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Families.TendstoScale

/-!
# Families of forms: `diff_rel`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `diff_rel`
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

theorem diff_rel {s t τ : ℂ} {A B C a b c : ℂ → ℂ} (h1 : DifferentiableAt ℂ A τ)
    (h2 : DifferentiableAt ℂ B τ) (h3 : DifferentiableAt ℂ C τ) (h4 : DifferentiableAt ℂ a τ)
    (h5 : DifferentiableAt ℂ b τ) (h6 : DifferentiableAt ℂ c τ) :
    DifferentiableAt ℂ (fun τ => rel s t (A τ) (B τ) (C τ) (a τ) (b τ) (c τ)) τ := by
  unfold rel core
  fun_prop

end

end MathlibExt.BringSchottkyZeros
