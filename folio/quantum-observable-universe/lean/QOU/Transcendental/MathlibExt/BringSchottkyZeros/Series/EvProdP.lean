import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Series.ConvergesToThetaPTheta

/-!
# Convergence of the theta constants: `ev_prodP`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `ev_prodP`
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

/-- The product of eight theta constants of genus 4 in the Schottky relation. -/
def prodP (e : Fin 4 → ℤ) (l : ℤ) (τ : ℂ) : ℂ :=
  ∏ i ∈ ({0, 1} : Finset ℤ), ∏ j ∈ ({0, 1} : Finset ℤ), ∏ k ∈ ({0, 1} : Finset ℤ),
    thetaP e ![i, j, k, l] τ

theorem ev_prodP (e : Fin 4 → ℤ) (l : ℤ) : ∃ F : ℂ → ℂ,
    Ev (∏ i ∈ ({0, 1} : Finset ℤ), ∏ j ∈ ({0, 1} : Finset ℤ), ∏ k ∈ ({0, 1} : Finset ℤ),
      theta4 e ![i, j, k, l]) F ∧ ∀ τ, prodP e l τ = F (par 4 τ) :=
  ⟨_, Ev.prod fun i _ => Ev.prod fun j _ => Ev.prod fun k _ => ev_theta4 e ![i, j, k, l],
    fun τ => by simp only [prodP, thetaP_eq]⟩

end

end MathlibExt.BringSchottkyZeros
