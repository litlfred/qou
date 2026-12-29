/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseFlat.GvolFlat

set_option autoImplicit false

/-!
# The phase at a flat tetrahedron: `thin`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.OrthantGaussian

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

/-- a thin face: the angle at its long edge tends to `π / 2` -/
theorem thin {s : ℝ → ℝ} {a T k : ℝ} (ha : 0 < a) (hT : 0 < T) {z : ℝ → EdgeSpace}
    (hs : ∀ x, s x = Real.cosh x - 1) (hn : ∀ x, angleTop 0 (z x) = s x * k) (hd : ∀ x, faceProd (z x) = s x * (2 * Real.cosh a ^ 2 - 1 - Real.cosh x) * T) :
    Tendsto (fun x => edgeAngle (z x)) (𝓝[>] 0) (𝓝 (Real.pi / 2)) := by
  have c0 : Tendsto (fun x => Real.cosh x) (𝓝[>] 0) (𝓝 1) := by
    simpa using (Real.continuous_cosh.tendsto 0).mono_left nhdsWithin_le_nhds
  have s0 : Tendsto s (𝓝[>] 0) (𝓝 0) := by
    rw [show s = fun x => Real.cosh x - 1 from funext hs]; simpa using c0.sub_const 1
  have sp : ∀ᶠ x in 𝓝[>] (0 : ℝ), 0 < s x := by
    filter_upwards [self_mem_nhdsWithin] with x hx
    rw [hs]; linarith [Real.one_lt_cosh.2 (ne_of_gt hx)]
  have A := Real.one_lt_cosh.2 ha.ne'
  have q : Tendsto (fun x => √(s x) * k / √((2 * Real.cosh a ^ 2 - 1 - Real.cosh x) * T)) (𝓝[>] 0) (𝓝 0) := by
    have n : Tendsto (fun x => √(s x) * k) (𝓝[>] 0) (𝓝 0) := by
      simpa using ((Real.continuous_sqrt.tendsto _).comp s0).mul_const k
    have d : Tendsto (fun x => √((2 * Real.cosh a ^ 2 - 1 - Real.cosh x) * T)) (𝓝[>] 0) (𝓝 √((2 * Real.cosh a ^ 2 - 1 - 1) * T)) :=
      (Real.continuous_sqrt.tendsto _).comp ((c0.const_sub _).mul_const T)
    have p : 0 < (2 * Real.cosh a ^ 2 - 1 - 1) * T := mul_pos (by nlinarith) hT
    simpa [Pi.div_def] using n.div d (Real.sqrt_pos.2 p).ne'
  have e : (fun x => edgeCos (z x)) =ᶠ[𝓝[>] 0] fun x => √(s x) * k / √((2 * Real.cosh a ^ 2 - 1 - Real.cosh x) * T) := by
    filter_upwards [sp] with x hx
    have r := Real.sqrt_pos.2 hx
    rw [edgeCos, hn, hd, mul_assoc, Real.sqrt_mul hx.le]
    conv_lhs => rw [← Real.mul_self_sqrt hx.le]
    rw [Real.sqrt_mul_self r.le, mul_assoc, mul_div_mul_left _ _ r.ne']
  rw [← Real.arccos_zero]
  exact (Real.continuous_arccos.tendsto _).comp (q.congr' e.symm)

end EdgeSpace

end

end QOU.TaylorWoodward
