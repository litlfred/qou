import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Eisenstein.DecayIsBigO

/-!
# `G₄` and `G₆` in theta nullvalues: `isForm_thD`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `isForm_thD`
-/

set_option autoImplicit false
open MathlibExt.SingularModuli
open Complex hiding I
open Complex (I)
open Filter Topology Set Asymptotics EisensteinSeries
open scoped Real

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

theorem isForm_thD : IsForm 12 thD where
  diff τ h := (((diff_th2 h).mul (diff_th3 h)).mul (diff_th4 h)).pow 8
  add_one τ := by
    have e2 : th2 (τ + 1) ^ 8 = th2 τ ^ 8 := by
      rw [(theta_add_one τ).1, mul_pow, ← Complex.exp_nat_mul,
        show ((8 : ℕ) : ℂ) * (π * I / 4) = 2 * π * I by push_cast; ring,
        Complex.exp_two_pi_mul_I, one_mul]
    simp only [thD, mul_pow]
    rw [e2, (theta_add_one τ).2.1, (theta_add_one τ).2.2, mul_right_comm]
  inv τ h := by
    have h0 : τ ≠ 0 := fun e => by simp [e] at h
    have hr : (1 / (-I * τ) ^ (1 / 2 : ℂ)) ^ 8 = 1 / τ ^ 4 := by
      rw [div_pow, sqrt_pow, one_pow]
    have e2 : th2 τ ^ 8 = 1 / τ ^ 4 * th4 (-1 / τ) ^ 8 := by rw [th2_inv h0, mul_pow, hr]
    have e3 : th3 τ ^ 8 = 1 / τ ^ 4 * th3 (-1 / τ) ^ 8 := by rw [th3_inv, mul_pow, hr]
    have e4 : th4 τ ^ 8 = 1 / τ ^ 4 * th2 (-1 / τ) ^ 8 := by rw [th4_inv, mul_pow, hr]
    simp only [thD, mul_pow]
    rw [e2, e3, e4]
    generalize th2 (-1 / τ) ^ 8 = a
    generalize th3 (-1 / τ) ^ 8 = b
    generalize th4 (-1 / τ) ^ 8 = c
    field_simp
  bdd := by
    have h1 : Tendsto (fun τ => 256 * nome τ ^ 2 * serD (nome τ)) (comap Complex.im atTop)
        (𝓝 (256 * 0 ^ 2 * serD 0)) :=
      ((tendsto_nome.pow 2).const_mul 256).mul
        ((isSer_serD (A := ⊤)).continuousAt.tendsto.comp tendsto_nome)
    refine ((h1.isBigO_one ℝ).congr' ?_ .rfl)
    filter_upwards [eventually_im_pos] with τ h using (serD_nome h).symm

end

end MathlibExt.ModularInvariantOrbits
