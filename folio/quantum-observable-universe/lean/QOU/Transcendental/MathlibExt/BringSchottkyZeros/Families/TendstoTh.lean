import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Families.IsFamIsForm5

/-!
# Families of forms: `tendsto_th`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `tendsto_th`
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

/-- The nullvalues have limits at `i∞`. -/
theorem tendsto_th : ∃ x : ℂ, x ≠ 0 ∧ Tendsto th3 (comap Complex.im atTop) (𝓝 x) ∧
    Tendsto th4 (comap Complex.im atTop) (𝓝 x) ∧ Tendsto th2 (comap Complex.im atTop) (𝓝 0) := by
  have hn := tendsto_nome
  have c3 := (isSer_ser3 (A := ⊤)).continuousAt.tendsto
  have cU := (isSer_serU (A := ⊤)).continuousAt.tendsto
  have hq : Tendsto (fun τ => cexp (π * I * τ / 4)) (comap Complex.im atTop) (𝓝 0) := by
    have h1 : Tendsto (fun τ => ‖nome τ‖ ^ (1 / 4 : ℝ)) (comap Complex.im atTop) (𝓝 0) := by
      have := hn.norm.rpow_const (p := 1 / 4) (Or.inr (by norm_num))
      simpa using this
    refine tendsto_zero_iff_norm_tendsto_zero.2 (h1.congr fun τ => ?_)
    rw [nome, Complex.norm_exp, Complex.norm_exp, ← Real.exp_mul]
    congr 1
    rw [show (π * I * τ / 4 : ℂ) = ((1 / 4 : ℝ) : ℂ) * (π * I * τ) by push_cast; ring,
      re_ofReal_mul]
    ring
  refine ⟨ser3 0, by simp [ser3, serX_zero], ?_, ?_, ?_⟩
  · refine (c3.comp hn).congr' ?_
    filter_upwards [eventually_im_pos] with τ h using (th3_eq h).symm
  · have h2 : Tendsto (fun τ => -nome τ) (comap Complex.im atTop) (𝓝 0) := by simpa using hn.neg
    refine (c3.comp h2).congr' ?_
    filter_upwards [eventually_im_pos] with τ h using (th4_eq h).symm
  · have h2 := (hq.const_mul 2).mul (cU.comp hn)
    rw [mul_zero, zero_mul] at h2
    refine h2.congr' ?_
    filter_upwards [eventually_im_pos] with τ h using (th2_eq h).symm

end

end MathlibExt.BringSchottkyZeros
