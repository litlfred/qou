import QOU.Transcendental.Zeta.HasseFractionalDividedPower.IndexContinuationUnique

/-!
# `HasseFractionalDividedPower`, step 6 of 8: `image_sub`

Split from `QOU.Transcendental.Zeta.HasseFractionalDividedPower` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HasseFractionalDividedPower.lean`.

Archimedean step: T1 image_sub
-/

namespace QOU.Transcendental.Zeta.HasseFractionalDividedPower
open Set MeasureTheory Complex
open QOU.Transcendental.Zeta.HasseConvergence

/-! ## The substitution `u = 1 − e^{−t}` -/

/-- The substitution map `t ↦ 1 − e^{−t}`. -/
noncomputable def sub (t : ℝ) : ℝ := 1 - Real.exp (-t)

theorem image_sub : sub '' Ioi 0 = Ioo 0 1 := by
  ext u
  constructor
  · rintro ⟨t, ht, rfl⟩
    have h1 : Real.exp (-t) < 1 := Real.exp_lt_one_iff.2 (by simp only [mem_Ioi] at ht; linarith)
    have h2 := Real.exp_pos (-t)
    exact ⟨show 0 < 1 - Real.exp (-t) by linarith, show 1 - Real.exp (-t) < 1 by linarith⟩
  · rintro ⟨h0, h1⟩
    refine ⟨-Real.log (1 - u), ?_, ?_⟩
    · simp only [mem_Ioi, Left.neg_pos_iff]; exact Real.log_neg (by linarith) (by linarith)
    · simp [sub, Real.exp_log (show 0 < 1 - u by linarith)]

end QOU.Transcendental.Zeta.HasseFractionalDividedPower
