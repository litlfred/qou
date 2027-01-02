import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Unique.Defs

/-!
# Fields of finite energy without divergence and curl on `H³` are zero: `div_stress`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Unique`.

Archimedean step: T3 `div_stress`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

variable {W : H3 → T3}

/-- **The divergence of the stress tensor applied to `ψ(c) ∇c`.** -/
lemma div_stress {W₀ N : T3} {w : Fin 3 → T3} {c p p' : ℝ} (hN : N 0 * N 0 + N 1 * N 1 + N 2 * N 2 = c ^ 2 - 1)
    (hd : ∑ a, w a a - 2 * W₀ 2 = 0) (hc : ∑ a, cross (bas a) (w a) + cross W₀ e = 0) :
    ∑ a, (((p' * N a) • ((inner ℝ W₀ N : ℝ) • W₀ - ((inner ℝ W₀ W₀ : ℝ) / 2) • N) +
        p • ((inner ℝ W₀ (c • bas a - N a • e + N 2 • bas a) + inner ℝ (w a) N : ℝ) • W₀ + (inner ℝ W₀ N : ℝ) • w a
          - (inner ℝ W₀ (w a) : ℝ) • N - ((inner ℝ W₀ W₀ : ℝ) / 2) • (c • bas a - N a • e + N 2 • bas a)) : T3) a) -
      2 * (p • ((inner ℝ W₀ N : ℝ) • W₀ - ((inner ℝ W₀ W₀ : ℝ) / 2) • N) : T3) 2 =
    p' * ((inner ℝ W₀ N : ℝ) ^ 2 - inner ℝ W₀ W₀ / 2 * (c ^ 2 - 1)) - p * c / 2 * inner ℝ W₀ W₀ := by
  have c0 := congrArg (fun v : T3 => v 0) hc
  have c1 := congrArg (fun v : T3 => v 1) hc
  have c2 := congrArg (fun v : T3 => v 2) hc
  rw [← hN]
  simp only [Fin.sum_univ_three, inner3, PiLp.add_apply, PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3, bas_apply, e,
    PiLp.zero_apply] at *
  simp at *
  generalize w 0 = w0 at *
  generalize w 1 = w1 at *
  generalize w 2 = w2 at *
  grind

end QOU.FluidDynamics.H3
