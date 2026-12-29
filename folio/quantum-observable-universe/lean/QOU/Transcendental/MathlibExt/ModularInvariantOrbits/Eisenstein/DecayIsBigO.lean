import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Eisenstein.ThDNe

/-!
# `G₄` and `G₆` in theta nullvalues: `decay_isBigO`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `decay_isBigO`
-/

set_option autoImplicit false
open MathlibExt.SingularModuli
open Complex hiding I
open Complex (I)
open Filter Topology Set Asymptotics EisensteinSeries
open scoped Real

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

/-- The decay of a function which vanishes at the cusp, against `(θ₂ θ₃ θ₄)⁸`. -/
theorem decay_isBigO :
    (fun τ : ℂ => Real.exp (-2 * π * τ.im / 1)) =O[comap Complex.im atTop] thD := by
  have h1 : Tendsto (fun τ => serD (nome τ)) (comap Complex.im atTop) (𝓝 1) := by
    have h2 := (isSer_serD (A := ⊤)).continuousAt.tendsto.comp tendsto_nome
    rwa [show serD 0 = 1 by simp [serD, serU_zero, ser3, serX_zero]] at h2
  refine IsBigO.of_bound 2 ?_
  filter_upwards [eventually_im_pos, h1.norm.eventually (lt_mem_nhds (a := 1 / 2) (by norm_num))]
    with τ h h3
  have e : Real.exp (-2 * π * τ.im / 1) = ‖nome τ‖ ^ 2 := by
    rw [nome, Complex.norm_exp, ← Real.exp_nat_mul]; congr 1; simp; ring
  rw [thD, serD_nome h, e, norm_mul, norm_mul, norm_pow]
  simp only [norm_norm, norm_pow]
  have : 0 ≤ ‖nome τ‖ ^ 2 := by positivity
  norm_num
  nlinarith

end

end MathlibExt.ModularInvariantOrbits
