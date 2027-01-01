import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Eisenstein.EventuallyImPos

/-!
# `G₄` and `G₆` in theta nullvalues: `isForm_thE`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `isForm_thE`
-/

set_option autoImplicit false
open MathlibExt.SingularModuli
open Complex hiding I
open Complex (I)
open Filter Topology Set Asymptotics EisensteinSeries
open scoped Real

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

theorem isForm_thE : IsForm 4 thE where
  diff τ h := (((diff_th2 h).pow 8).add ((diff_th3 h).pow 8)).add ((diff_th4 h).pow 8)
  add_one τ := by
    have e2 : th2 (τ + 1) ^ 8 = th2 τ ^ 8 := by
      rw [(theta_add_one τ).1, mul_pow, ← Complex.exp_nat_mul,
        show ((8 : ℕ) : ℂ) * (π * I / 4) = 2 * π * I by push_cast; ring,
        Complex.exp_two_pi_mul_I, one_mul]
    rw [thE, thE, e2, (theta_add_one τ).2.1, (theta_add_one τ).2.2, add_right_comm]
  inv τ h := by
    have h0 : τ ≠ 0 := fun e => by simp [e] at h
    have hr : (1 / (-I * τ) ^ (1 / 2 : ℂ)) ^ 8 = 1 / τ ^ 4 := by
      rw [div_pow, sqrt_pow, one_pow]
    have e2 : th2 τ ^ 8 = 1 / τ ^ 4 * th4 (-1 / τ) ^ 8 := by rw [th2_inv h0, mul_pow, hr]
    have e3 : th3 τ ^ 8 = 1 / τ ^ 4 * th3 (-1 / τ) ^ 8 := by rw [th3_inv, mul_pow, hr]
    have e4 : th4 τ ^ 8 = 1 / τ ^ 4 * th2 (-1 / τ) ^ 8 := by rw [th4_inv, mul_pow, hr]
    simp only [thE]
    rw [e2, e3, e4]
    generalize th2 (-1 / τ) ^ 8 = a
    generalize th3 (-1 / τ) ^ 8 = b
    generalize th4 (-1 / τ) ^ 8 = c
    field_simp; ring
  bdd := by
    have h1 : Tendsto (fun τ => 2 * serW (nome τ)) (comap Complex.im atTop) (𝓝 (2 * serW 0)) :=
      ((isSer_serW (A := ⊤)).continuousAt.tendsto.comp tendsto_nome).const_mul 2
    refine ((h1.isBigO_one ℝ).congr' ?_ .rfl)
    filter_upwards [eventually_im_pos] with τ h
    have e : cexp (π * I * τ / 4) ^ 8 = nome τ ^ 2 := by
      rw [nome, ← Complex.exp_nat_mul, ← Complex.exp_nat_mul]; congr 1; push_cast; ring
    have ho : ∀ x : ℂ, (1 + 2 * x) ^ 8 = 1 + 2 * oct x := fun x => by rw [oct]; ring
    rw [thE, th3_eq h, th4_eq h, th2_eq h, ser3, ser3, ho, ho, mul_pow, mul_pow, e, serW]; ring

end

end MathlibExt.ModularInvariantOrbits
