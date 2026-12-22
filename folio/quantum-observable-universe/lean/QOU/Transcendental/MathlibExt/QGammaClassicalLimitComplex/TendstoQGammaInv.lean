import QOU.Transcendental.MathlibExt.QGammaClassicalLimitComplex.TendstoQBracketComplex

/-!
# `QGammaClassicalLimitComplex`, step 7 of 8: `tendsto_qGammaInv`

One archimedean step per module; the overview is in `QGammaClassicalLimitComplex.lean`.

Archimedean step: T1 tendsto_qGammaInv
-/

set_option autoImplicit false

namespace MathlibExt.QGammaClassicalLimit

open Filter Topology Finset MathlibExt.QEulerSeries QOU.Core.QGammaTower MathlibExt.QGamma

/-- **`1/Γ_q(s) → 1/Γ(s)` as `q → 1⁻`, for every complex `s`.** -/
theorem tendsto_qGammaInv (s : ℂ) :
    Tendsto (fun q : ℝ => qGammaInv q s) (𝓝[<] 1) (𝓝 (Complex.Gamma s)⁻¹) := by
  have hunit : ∀ᶠ q : ℝ in 𝓝[<] 1, 0 < q ∧ q < 1 :=
    (eventually_nhdsWithin_of_eventually_nhds (lt_mem_nhds one_pos)).and self_mem_nhdsWithin
  have key : ∀ (n : ℕ) (s : ℂ), 0 < s.re + n →
      Tendsto (fun q : ℝ => qGammaInv q s) (𝓝[<] 1) (𝓝 (Complex.Gamma s)⁻¹) := by
    intro n
    induction n with
    | zero =>
      intro s hs
      rw [Nat.cast_zero, add_zero] at hs
      refine ((tendsto_qGamma_of_re_pos hs).inv₀ (Complex.Gamma_ne_zero_of_re_pos hs)).congr' ?_
      filter_upwards [hunit] with q hq
      rw [qGamma_eq_inv hq.1 hq.2 hs, inv_inv]
    | succ n ih =>
      intro s hs
      rw [Complex.one_div_Gamma_eq_self_mul_one_div_Gamma_add_one]
      refine ((tendsto_qBracket_complex s).mul (ih (s + 1) ?_)).congr' ?_
      · rw [Complex.add_re, Complex.one_re]; push_cast at hs; linarith
      · filter_upwards [hunit] with q hq
        exact (qGammaInv_shift hq.1 hq.2 s).symm
  obtain ⟨n, hn⟩ := exists_nat_gt (-s.re)
  exact key n s (by linarith)

end MathlibExt.QGammaClassicalLimit
