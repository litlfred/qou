import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Topology.UnitInterval

/-!
# The change of the logarithm along a path in a half plane

Let `f` be a continuous function without zeros on the unit interval, with a continuous logarithm `g`. If
`c f` has nonnegative real part, for a constant `c ≠ 0`, then `g` changes along the interval by the
change of the principal logarithm of `c f`.

Archimedean step: T3 `MathlibExt.SquareLog.sub_eq_log_sub`.
-/

namespace MathlibExt.SquareLog

open unitInterval

/-- **The change of the logarithm in a half plane.** -/
theorem sub_eq_log_sub {f g : I → ℂ} (hg : Continuous g) (h : ∀ t, Complex.exp (g t) = f t) {c : ℂ}
    (hc : c ≠ 0) (hre : ∀ t, 0 ≤ (c * f t).re) :
    g 1 - g 0 = Complex.log (c * f 1) - Complex.log (c * f 0) := by
  have h0 : ∀ t, c * f t ≠ 0 := fun t => mul_ne_zero hc (h t ▸ Complex.exp_ne_zero _)
  have hslit : ∀ t, c * f t ∈ Complex.slitPlane := fun t => by
    rcases (hre t).lt_or_eq with h1 | h1
    · exact Or.inl h1
    · exact Or.inr fun h2 => h0 t (Complex.ext h1.symm h2)
  have hf : Continuous f := by
    rw [show f = fun t => Complex.exp (g t) from funext fun t => (h t).symm]
    exact Complex.continuous_exp.comp hg
  let u : I → ℂ := fun t => (Complex.log (c * f t) - g t - Complex.log c) / (2 * Real.pi * Complex.I)
  have h2 : (2 * Real.pi * Complex.I : ℂ) ≠ 0 := Complex.two_pi_I_ne_zero
  have hu : Continuous u :=
    ((((continuous_const.mul hf).clog hslit).sub hg).sub continuous_const).div_const _
  have hint : ∀ t, ∃ n : ℤ, u t = n := fun t => by
    have h3 : Complex.exp (Complex.log (c * f t) - g t - Complex.log c) = 1 := by
      rw [Complex.exp_sub, Complex.exp_sub, Complex.exp_log (h0 t), Complex.exp_log hc, h t,
        mul_div_assoc, div_self (h t ▸ Complex.exp_ne_zero _), mul_one, div_self hc]
    obtain ⟨n, hn⟩ := Complex.exp_eq_one_iff.mp h3
    exact ⟨n, by simp only [u]; rw [hn, mul_div_assoc, div_self h2, mul_one]⟩
  choose n hn using hint
  have hncont : Continuous n := by
    have h3 : Continuous fun t => ((n t : ℤ) : ℂ) := by
      rwa [show u = fun t => ((n t : ℤ) : ℂ) from funext hn] at hu
    exact Int.isClosedEmbedding_coe_real.isEmbedding.continuous_iff.mpr
      (by simpa [Function.comp_def] using Complex.continuous_re.comp h3)
  have h3 : n 1 = n 0 := PreconnectedSpace.constant inferInstance hncont
  have h4 : u 1 = u 0 := by rw [hn, hn, h3]
  have h5 := (div_left_inj' h2).mp h4
  linear_combination -h5

end MathlibExt.SquareLog
