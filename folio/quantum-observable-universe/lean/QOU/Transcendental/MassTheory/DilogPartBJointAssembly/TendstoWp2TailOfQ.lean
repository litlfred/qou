import QOU.Transcendental.MathlibExt.DilogPartBWP1Capstone
import QOU.Transcendental.MassTheory.DilogPartBEulerTail
import QOU.Transcendental.MassTheory.DilogPartBEulerTail.EulerTailAsymptotic

/-!
# `DilogPartBJointAssembly`, step 1 of 2: `tendsto_wp2_tail_of_q`

Split from `QOU.Transcendental.MassTheory.DilogPartBJointAssembly` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBJointAssembly.lean`.

Archimedean step: T2 tendsto_wp2_tail_of_q
-/

namespace QOU.Archimedean
open _root_.DilogPartBBoundarySeed _root_.DilogPartAConvergence _root_.DilogPartBBranchPointSum _root_.DilogReflection
open _root_.DilogPartBWP1Capstone

open Filter Topology _root_.QPochhammer

/-- **W-P2 Euler-tail along the joint filter.**  The regularized negative-factor tail,
    written with the substrate variable `p = 1/q`, converges to `π²/6` along any filter on
    which `q → 1` (with `1 < q` eventually).  Immediate from `euler_tail_asymptotic`
    (`Tendsto _ (𝓝[<] 1) (𝓝 π²/6)`) composed with `1/q → 1⁻`: `q → 1` gives `(q)⁻¹ → 1`, and
    `1 < q` gives `(q)⁻¹ < 1`, so `(q)⁻¹ → 1⁻` lands in `𝓝[<] 1`. -/
theorem tendsto_wp2_tail_of_q {ι : Type*} {l : Filter ι} {q : ι → ℝ}
    (hq1 : ∀ᶠ i in l, 1 < q i) (hq : Tendsto q l (𝓝 (1 : ℝ))) :
    Tendsto (fun i => (1 - (q i)⁻¹) * ∑' m : ℕ, (-Real.log (1 - (q i)⁻¹ ^ (m + 1)))) l
      (𝓝 (Real.pi ^ 2 / 6)) := by
  have hinv : Tendsto (fun i => (q i)⁻¹) l (𝓝[<] (1 : ℝ)) := by
    rw [tendsto_nhdsWithin_iff]
    refine ⟨?_, ?_⟩
    · have h := hq.inv₀ (by norm_num : (1 : ℝ) ≠ 0)
      simpa using h
    · filter_upwards [hq1] with i hi
      have hqpos : (0 : ℝ) < q i := lt_trans one_pos hi
      simp only [Set.mem_Iio]
      rw [inv_lt_one₀ hqpos]
      exact hi
  exact euler_tail_asymptotic.comp hinv

end QOU.Archimedean
