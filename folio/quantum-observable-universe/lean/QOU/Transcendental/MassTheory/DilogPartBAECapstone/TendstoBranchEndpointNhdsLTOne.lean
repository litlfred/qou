import QOU.Transcendental.MassTheory.DilogPartBAECapstone.TendstoWp1SumOfBdryTendstoZero

/-!
# `DilogPartBAECapstone`, step 2 of 5: `tendsto_branch_endpoint_nhdsLT_one`

Split from `QOU.Transcendental.MassTheory.DilogPartBAECapstone` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBAECapstone.lean`.

Archimedean step: T2 tendsto_branch_endpoint_nhdsLT_one
-/

set_option autoImplicit false
namespace QOU.Archimedean
open _root_.DilogPartBBoundarySeed _root_.DilogPartAConvergence _root_.DilogPartBBranchPointSum _root_.DilogReflection _root_.DilogPartBWP1Capstone

open Filter Topology MeasureTheory _root_.QPochhammer intervalIntegral

/-- **Branch-Endpoint Approach `x · q_m^{⌊s_m⌋} → 1⁻` on the No-Resonance Set:**
For `x ∈ (0, 1)`, eventual no-resonance `ε_m ≤ frac(s_m)` forces `x · q_m^{⌊s_m⌋} < 1` eventually
and `x · q_m^{⌊s_m⌋} → 1` along `q_m = 1 + 1/(m+1)`. -/
theorem tendsto_branch_endpoint_nhdsLT_one {x : ℝ} (hx : x ∈ Set.Ioo (0 : ℝ) 1)
    (hev : ∀ᶠ m in atTop,
      epsBC m ≤ brS x (qSeqBC m) - (Nat.floor (brS x (qSeqBC m)) : ℝ)) :
    Tendsto (fun m : ℕ => x * qSeqBC m ^ Nat.floor (brS x (qSeqBC m)))
      atTop (𝓝[<] (1 : ℝ)) := by
  rw [tendsto_nhdsWithin_iff]
  refine ⟨?_, ?_⟩
  · have hlogq : Tendsto (fun m : ℕ => Real.log (qSeqBC m)) atTop (𝓝 0) := by
      have hc := (Real.continuousAt_log (by norm_num : (1 : ℝ) ≠ 0)).tendsto.comp tendsto_qSeqBC_one
      simpa [Real.log_one, Function.comp_def] using hc
    have hpos_arg :
        Tendsto (fun m : ℕ =>
          (brS x (qSeqBC m) - (Nat.floor (brS x (qSeqBC m)) : ℝ)) * Real.log (qSeqBC m))
          atTop (𝓝 0) := by
      refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hlogq ?_ ?_
      · filter_upwards with m
        have hs0 : 0 ≤ brS x (qSeqBC m) := brS_nonneg hx.1 hx.2 (one_lt_qSeqBC m)
        have hfr0 : 0 ≤ brS x (qSeqBC m) - (Nat.floor (brS x (qSeqBC m)) : ℝ) := by
          linarith [Nat.floor_le hs0]
        exact mul_nonneg hfr0 (Real.log_pos (one_lt_qSeqBC m)).le
      · filter_upwards with m
        have hfr1 : brS x (qSeqBC m) - (Nat.floor (brS x (qSeqBC m)) : ℝ) ≤ 1 :=
          le_of_lt (by linarith [Nat.lt_floor_add_one (brS x (qSeqBC m))])
        have hlq : 0 ≤ Real.log (qSeqBC m) := (Real.log_pos (one_lt_qSeqBC m)).le
        nlinarith [mul_le_mul_of_nonneg_right hfr1 hlq]
    have hneg_arg :
        Tendsto (fun m : ℕ =>
          ((Nat.floor (brS x (qSeqBC m)) : ℝ) - brS x (qSeqBC m)) * Real.log (qSeqBC m))
          atTop (𝓝 0) := by
      have hn := hpos_arg.neg
      rw [neg_zero] at hn
      exact hn.congr fun m => by ring
    have hexp :
        Tendsto (fun m : ℕ =>
          Real.exp (((Nat.floor (brS x (qSeqBC m)) : ℝ) - brS x (qSeqBC m)) *
            Real.log (qSeqBC m))) atTop (𝓝 1) := by
      have hc := (Real.continuous_exp.tendsto 0).comp hneg_arg
      simpa [Real.exp_zero, Function.comp_def] using hc
    exact hexp.congr fun m => (branch_endpoint_eq hx.1 (one_lt_qSeqBC m)).symm
  · filter_upwards [hev] with m hm
    simp only [Set.mem_Iio]
    rw [branch_endpoint_eq hx.1 (one_lt_qSeqBC m), Real.exp_lt_one_iff]
    have heps : 0 < epsBC m := epsBC_pos m
    have hlq : 0 < Real.log (qSeqBC m) := Real.log_pos (one_lt_qSeqBC m)
    have hneg : (Nat.floor (brS x (qSeqBC m)) : ℝ) - brS x (qSeqBC m) < 0 := by linarith
    exact mul_neg_of_neg_of_pos hneg hlq

end QOU.Archimedean
