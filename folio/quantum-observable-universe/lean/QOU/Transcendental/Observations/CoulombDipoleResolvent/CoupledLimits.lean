import QOU.Transcendental.Observations.CoulombDipoleResolvent.CoupledBound

/-!
# The Coulomb dipole resolvent: `resC_limits`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 resC_limits
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- `resC` and `resC/r` and the derivative vanish at the origin and at infinity. -/
theorem resC_limits {β p κ : ℝ} (hp : 0 < p) (hκ0 : 0 < κ) (hβ : β < 2) {l : Filter ℝ}
    (hl : l = 𝓝[>] 0 ∨ l = atTop) :
    Tendsto (resC β p κ) l (𝓝 0) ∧ Tendsto (fun r => resC β p κ r / r) l (𝓝 0) ∧
      Tendsto (deriv (resC β p κ)) l (𝓝 0) := by
  obtain ⟨C, m, hC, hm, hb⟩ := resC_bound hp hκ0 hβ
  have hpos : ∀ᶠ r in l, (0:ℝ) < r := by
    rcases hl with rfl | rfl
    · exact self_mem_nhdsWithin
    · exact eventually_gt_atTop 0
  have hE : ∀ n : ℕ, Tendsto (fun r : ℝ => r ^ (n + 1) * exp (-(m * r))) l (𝓝 0) := by
    intro n
    rcases hl with rfl | rfl
    · have : ContinuousAt (fun r : ℝ => r ^ (n + 1) * exp (-(m * r))) 0 := by fun_prop
      simpa using this.tendsto.mono_left (nhdsWithin_le_nhds (s := Ioi (0:ℝ)))
    · refine (tendsto_rpow_mul_exp_neg_mul_atTop_nhds_zero ((n + 1 : ℕ) : ℝ) m hm).congr fun r => ?_
      rw [neg_mul, rpow_natCast]
  refine ⟨?_, ?_, ?_⟩
  · refine squeeze_zero_norm' ?_ (by simpa using (hE 1).const_mul C)
    filter_upwards [hpos] with r hr using (hb r hr).1
  · refine squeeze_zero_norm' ?_ (by simpa using (hE 0).const_mul C)
    filter_upwards [hpos] with r hr
    rw [Real.norm_eq_abs, abs_div, abs_of_pos hr, div_le_iff₀ hr]
    refine (hb r hr).1.trans (le_of_eq ?_)
    ring
  · refine squeeze_zero_norm' ?_ (by simpa using ((hE 0).add (hE 1)).const_mul C)
    filter_upwards [hpos] with r hr
    refine (hb r hr).2.trans (le_of_eq ?_)
    ring

end QOU.Observations.CoulombDipoleResolvent
