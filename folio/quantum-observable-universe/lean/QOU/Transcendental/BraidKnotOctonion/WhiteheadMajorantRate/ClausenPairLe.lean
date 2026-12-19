import QOU.Transcendental.BraidKnotOctonion.WhiteheadMajorantRate.ClausenLeDoubleSaddle

/-!
# `WhiteheadMajorantRate`, step 3 of 14: `clausen_pair_le`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadMajorantRate` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadMajorantRate.lean`.

Archimedean step: T3 clausen_pair_le
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **Symmetric-pair brick.**  For `0 ≤ v ≤ c ≤ π`,
    `clausen v + clausen(c−v) ≤ 2·clausen(c/2)` — the symmetric sum peaks at
    the midpoint (monotone on `[0, c/2]` since
    `sin(t/2) ≤ sin((c−t)/2)` there, then reflect). -/
theorem clausen_pair_le {c v : ℝ} (hcπ : c ≤ π) (hv0 : 0 ≤ v) (hvc : v ≤ c) :
    clausen v + clausen (c - v) ≤ 2 * clausen (c / 2) := by
  have hpi := Real.pi_pos
  have hc0 : 0 ≤ c := le_trans hv0 hvc
  rcases eq_or_lt_of_le hc0 with hc0' | hc0'
  · have hv0' : v = 0 := by linarith
    rw [← hc0', hv0']
    norm_num [clausen_zero]
  -- the symmetric function and its monotonicity on [0, c/2]
  set G : ℝ → ℝ := fun t => clausen t + clausen (c - t) with hGdef
  have hcont : Continuous G :=
    continuous_clausen.add
      (continuous_clausen.comp (continuous_const.sub continuous_id))
  have hderiv : ∀ t ∈ Set.Ioo (0:ℝ) (c / 2),
      HasDerivAt G (-Real.log (2 * Real.sin (t / 2))
        + Real.log (2 * Real.sin ((c - t) / 2))) t := by
    intro t ht
    have hd1 := hasDerivAt_clausen (θ := t) ht.1 (by linarith [ht.2])
    have hlin : HasDerivAt (fun s : ℝ => c - s) (-1) t := by
      simpa using (hasDerivAt_id t).const_sub c
    have hd2 := (hasDerivAt_clausen (θ := c - t)
      (by linarith [ht.2]) (by linarith [ht.1])).comp t hlin
    have hcomb := hd1.add (by simpa using hd2)
    convert hcomb using 1
    all_goals try (funext xx; (try simp only [Pi.div_apply, Pi.neg_apply, Pi.add_apply, Pi.sub_apply, Pi.mul_apply, id_eq, Function.comp_apply, hGdef]) <;> first | rfl | ring1)
  have hmono : MonotoneOn G (Set.Icc 0 (c / 2)) := by
    refine monotoneOn_of_deriv_nonneg (convex_Icc _ _) hcont.continuousOn ?_ ?_
    · rw [interior_Icc]
      intro t ht
      exact (hderiv t ht).differentiableAt.differentiableWithinAt
    · intro t ht
      rw [interior_Icc] at ht
      rw [(hderiv t ht).deriv]
      have hs1 : 0 < Real.sin (t / 2) :=
        Real.sin_pos_of_pos_of_lt_pi (by linarith [ht.1])
          (by linarith [ht.1, ht.2])
      have hcmp : Real.sin (t / 2) ≤ Real.sin ((c - t) / 2) := by
        apply Real.strictMonoOn_sin.monotoneOn
        · constructor <;> [linarith [ht.1]; linarith [ht.1, ht.2]]
        · constructor <;> [linarith [ht.2]; linarith [ht.1, ht.2]]
        · linarith [ht.2]
      have := Real.log_le_log (by linarith : (0:ℝ) < 2 * Real.sin (t / 2))
        (by linarith : 2 * Real.sin (t / 2) ≤ 2 * Real.sin ((c - t) / 2))
      linarith
  have hGhalf : G (c / 2) = 2 * clausen (c / 2) := by
    simp only [hGdef, show c - c / 2 = c / 2 by ring]
    ring
  rcases le_total v (c / 2) with hle | hge
  · have := hmono ⟨hv0, hle⟩ ⟨by linarith, le_refl _⟩ hle
    rw [hGhalf] at this
    exact this
  · have hv' : c - v ≤ c / 2 := by linarith
    have hv'0 : 0 ≤ c - v := by linarith
    have := hmono ⟨hv'0, hv'⟩ ⟨by linarith, le_refl _⟩ hv'
    rw [hGhalf] at this
    simp only [hGdef, show c - (c - v) = v by ring] at this
    linarith

end QOU.Knot.FigureEightVolume
