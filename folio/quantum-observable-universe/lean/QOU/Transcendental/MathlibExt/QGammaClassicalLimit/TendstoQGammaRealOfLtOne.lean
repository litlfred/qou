import QOU.Transcendental.MathlibExt.QGammaClassicalLimit.TendstoStageOneBounds

/-!
# `QGammaClassicalLimit`, step 17 of 18: `tendsto_qGammaReal_of_lt_one`

One archimedean step per module; the overview is in `QGammaClassicalLimit.lean`.

Archimedean step: T1 tendsto_qGammaReal_of_lt_one
-/

set_option autoImplicit false

namespace MathlibExt.QGammaClassicalLimit

open Filter Topology Finset MathlibExt.QEulerSeries QOU.Core.QGammaTower

variable {q : ℝ}

theorem tendsto_qGammaReal_of_lt_one {x : ℝ} (hx : 0 < x) (hx1 : x < 1) :
    Tendsto (fun q => qGammaReal q x) (𝓝[<] 1) (𝓝 (Real.Gamma x)) := by
  have hunit : ∀ᶠ q : ℝ in 𝓝[<] 1, 0 < q ∧ q < 1 :=
    (eventually_nhdsWithin_of_eventually_nhds (lt_mem_nhds one_pos)).and self_mem_nhdsWithin
  obtain ⟨hl, hu⟩ := tendsto_stageOne_bounds hx
  rw [tendsto_order]
  constructor
  · intro a ha
    obtain ⟨n, hn⟩ := (hl.eventually_const_lt ha).exists
    have ht := (tendsto_stage hx n).mul ((tendsto_qBracket (n + 1)).mul
      ((tendsto_qBracket (n + 1 + x)).rpow_const (p := x - 1) (Or.inl (by positivity))))
    filter_upwards [ht.eventually_const_lt hn, hunit] with q h1 h2
    exact h1.trans_le (stage_bounds h2.1 h2.2 hx hx1 n).1
  · intro a ha
    obtain ⟨n, hn⟩ := (hu.eventually_lt_const ha).exists
    have ht := (tendsto_stage hx n).mul
      ((tendsto_qBracket (n + 1)).rpow_const (p := x) (Or.inl (by positivity)))
    filter_upwards [ht.eventually_lt_const hn, hunit] with q h1 h2
    exact (stage_bounds h2.1 h2.2 hx hx1 n).2.trans_lt h1

end MathlibExt.QGammaClassicalLimit
