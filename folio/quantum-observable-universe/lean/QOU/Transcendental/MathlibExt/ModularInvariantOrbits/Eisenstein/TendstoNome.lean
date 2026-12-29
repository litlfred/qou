import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Eisenstein.IsFormEis

/-!
# `G₄` and `G₆` in theta nullvalues: `tendsto_nome`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `tendsto_nome`
-/

set_option autoImplicit false
open MathlibExt.SingularModuli
open Complex hiding I
open Complex (I)
open Filter Topology Set Asymptotics EisensteinSeries
open scoped Real

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

/-- `θ₂⁸ + θ₃⁸ + θ₄⁸`. -/
def thE (τ : ℂ) : ℂ := th2 τ ^ 8 + th3 τ ^ 8 + th4 τ ^ 8
/-- `(θ₂ θ₃ θ₄)⁸`. -/
def thD (τ : ℂ) : ℂ := (th2 τ * th3 τ * th4 τ) ^ 8

theorem tendsto_nome : Tendsto nome (comap Complex.im atTop) (𝓝 0) := by
  rw [tendsto_zero_iff_norm_tendsto_zero]
  have h : (fun τ => ‖nome τ‖) = fun τ : ℂ => Real.exp (-(π * τ.im)) := by
    funext τ; rw [nome, Complex.norm_exp]; simp
  rw [h]
  exact Real.tendsto_exp_neg_atTop_nhds_zero.comp
    ((tendsto_comap (f := Complex.im)).const_mul_atTop Real.pi_pos)

end

end MathlibExt.ModularInvariantOrbits
