import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Tactic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The phase-space integral of allowed β decay, in closed form

The rate law of the free neutron is

  `τ_n⁻¹ = (G_F² m_e⁵ / 2π³) · |V_ud|² · (1 + 3 g_A²) · f · (1 + RC)`,

where `f` is the phase-space factor. Before any Coulomb, recoil or radiative dressing,
`f` is the integral of the allowed spectrum over the electron total energy `W`, in units
of the electron mass, up to the endpoint `W₀` (fixed by `2 m_n m_e W₀ = m_n² − m_p² + m_e²`, see
`QOU.Core.BetaRecoilEndpoint`):

  `f₀(W₀) = ∫₁^{W₀} √(W² − 1) · W · (W₀ − W)² dW
          = (p₀/60)(2W₀⁴ − 9W₀² − 8) + (W₀/4) · log(W₀ + p₀)`,  `p₀ = √(W₀² − 1)`,

for every `W₀ ≥ 1` (`integral_eq_f0`), by the fundamental theorem of calculus with an
explicit antiderivative.

Archimedean step: T3 integral_eq_f0

The Coulomb (Fermi function), finite-size, recoil-shape and weak-magnetism factors are
not formalised here; they are computed in
`computations/probes/neutron_phase_space_factor_probe.py`.

-- Ref: [wilkinson1982] D. H. Wilkinson, Nucl. Phys. A377 (1982) 474 (neutron phase space).
-/

namespace QOU.StandardModel.NeutronPhaseSpaceIntegral

/-! ## Section 2: the closed form of `f₀` -/

section ClosedForm

open Real intervalIntegral

/-- Integrand of the bare allowed spectrum, energies in units of `m_e`. -/
noncomputable def integrand (W0 W : ℝ) : ℝ := √(W ^ 2 - 1) * W * (W0 - W) ^ 2

/-- Closed form of `f₀(W₀)`. -/
noncomputable def f0 (W0 : ℝ) : ℝ :=
  √(W0 ^ 2 - 1) / 60 * (2 * W0 ^ 4 - 9 * W0 ^ 2 - 8) + W0 / 4 * Real.log (W0 + √(W0 ^ 2 - 1))

/-- An antiderivative of `integrand W0`. -/
noncomputable def anti (W0 W : ℝ) : ℝ :=
  W0 ^ 2 * √(W ^ 2 - 1) ^ 3 / 3
    - 2 * W0 * (W * (2 * W ^ 2 - 1) * √(W ^ 2 - 1) / 8 - Real.log (W + √(W ^ 2 - 1)) / 8)
    + √(W ^ 2 - 1) ^ 5 / 5 + √(W ^ 2 - 1) ^ 3 / 3

/-- **Closed form of the bare phase-space integral.** For `W₀ ≥ 1`,
`∫₁^{W₀} √(W² − 1) W (W₀ − W)² dW = f₀(W₀)`. -/
theorem integral_eq_f0 (W0 : ℝ) (h : 1 ≤ W0) :
    ∫ W in (1 : ℝ)..W0, integrand W0 W = f0 W0 := by
  -- the antiderivative at the endpoints
  have hone : anti W0 1 = 0 := by simp [anti]
  have htop : anti W0 W0 = f0 W0 := by
    have hnn : 0 ≤ W0 ^ 2 - 1 := by nlinarith
    have hpsq : √(W0 ^ 2 - 1) ^ 2 = W0 ^ 2 - 1 := Real.sq_sqrt hnn
    unfold anti f0
    generalize √(W0 ^ 2 - 1) = p at hpsq ⊢
    have h3 : p ^ 3 = p * (W0 ^ 2 - 1) := by rw [← hpsq]; ring
    have h5 : p ^ 5 = p * (W0 ^ 2 - 1) ^ 2 := by rw [← hpsq]; ring
    rw [h3, h5]
    ring
  -- continuity on `[1, W0]`
  have hcont : ContinuousOn (anti W0) (Set.Icc 1 W0) := by
    have hlog : ContinuousOn (fun x : ℝ => Real.log (x + √(x ^ 2 - 1))) (Set.Icc 1 W0) := by
      apply ContinuousOn.log (by fun_prop)
      intro x hx
      have : 0 ≤ √(x ^ 2 - 1) := Real.sqrt_nonneg _
      linarith [hx.1]
    unfold anti
    exact ((((by fun_prop : Continuous fun x : ℝ => W0 ^ 2 * √(x ^ 2 - 1) ^ 3 / 3).continuousOn).sub
      ((((by fun_prop : Continuous fun x : ℝ =>
          x * (2 * x ^ 2 - 1) * √(x ^ 2 - 1) / 8).continuousOn).sub
        (hlog.div_const 8)).const_smul (2 * W0))).add
      (by fun_prop : Continuous fun x : ℝ => √(x ^ 2 - 1) ^ 5 / 5).continuousOn).add
      (by fun_prop : Continuous fun x : ℝ => √(x ^ 2 - 1) ^ 3 / 3).continuousOn
  -- the derivative on `(1, W0)`
  have hderiv : ∀ W ∈ Set.Ioo 1 W0, HasDerivAt (anti W0) (integrand W0 W) W := by
    intro W hWmem
    have hW := hWmem.1
    have hpos : 0 < W ^ 2 - 1 := by nlinarith
    have hp0 : 0 < √(W ^ 2 - 1) := Real.sqrt_pos.mpr hpos
    have hS : HasDerivAt (fun x => √(x ^ 2 - 1)) (W / √(W ^ 2 - 1)) W := by
      have h1 : HasDerivAt (fun x : ℝ => x ^ 2 - 1) (2 * W) W := by
        simpa using ((hasDerivAt_pow 2 W).sub_const 1)
      convert h1.sqrt hpos.ne' using 1
      (try (first | rfl | (funext _; simp only [Pi.add_apply, Pi.sub_apply, Pi.mul_apply, Pi.neg_apply, Pi.smul_apply, Function.comp_apply, id_eq, id]; ring_nf; done) | (funext _; simp; done) | (funext _; simp; ring_nf; done)))
      field_simp
    have hpsq : √(W ^ 2 - 1) ^ 2 = W ^ 2 - 1 := Real.sq_sqrt hpos.le
    have hWp : 0 < W + √(W ^ 2 - 1) := by linarith
    have hL : HasDerivAt (fun x => Real.log (x + √(x ^ 2 - 1)))
        ((1 + W / √(W ^ 2 - 1)) / (W + √(W ^ 2 - 1))) W :=
      ((hasDerivAt_id W).add hS).log hWp.ne'
    have hd := ((((hS.pow 3).const_mul (W0 ^ 2)).div_const 3).sub
      ((((((hasDerivAt_id W).mul (((hasDerivAt_pow 2 W).const_mul 2).sub_const 1)).mul hS).div_const
        8).sub (hL.div_const 8)).const_mul (2 * W0))).add ((hS.pow 5).div_const 5)
        |>.add ((hS.pow 3).div_const 3)
    unfold anti integrand
    convert hd using 1
    (try (first | rfl | (funext _; simp only [Pi.add_apply, Pi.sub_apply, Pi.mul_apply, Pi.neg_apply, Pi.smul_apply, Function.comp_apply, id_eq, id]; ring_nf; done) | (funext _; simp; done) | (funext _; simp; ring_nf; done)))
    generalize √(W ^ 2 - 1) = p at hp0 hpsq hWp ⊢
    have e1 : (1 + W / p) / (W + p) = 1 / p := by
      field_simp
      ring
    simp only [id, Pi.mul_apply, Nat.cast_ofNat, e1]
    norm_num
    field_simp
    rw [show p ^ 4 = (p ^ 2) ^ 2 by ring, hpsq]
    ring
  rw [← htop, ← sub_zero (anti W0 W0), ← hone]
  apply integral_eq_sub_of_hasDerivAt_of_le h hcont hderiv
  apply Continuous.intervalIntegrable
  unfold integrand
  fun_prop

end ClosedForm

end QOU.StandardModel.NeutronPhaseSpaceIntegral
