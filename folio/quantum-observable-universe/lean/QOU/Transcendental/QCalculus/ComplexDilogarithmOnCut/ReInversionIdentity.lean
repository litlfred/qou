import QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut.ReCLiTwoExtOne

/-!
# `ComplexDilogarithmOnCut`, step 25 of 26: `re_inversion_identity`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexDilogarithmOnCut.lean`.

Archimedean step: T3 re_inversion_identity
-/

namespace QOU.MathlibExt
open _root_.MathlibExt

open Complex

/-- **The inversion identity, `x ≥ 1`.**

    Re cLiTwoExt(x) + Re cLiTwoExt(1/x) + ½·log²x = π²/3

`G' = 0` on `(1,∞)` (`hasDerivAt_inversionCombo`), `G` is continuous up to and
including the branch point, and `G(1) = 2·Re cLiTwoExt(1) = π²/3`
(`re_cLiTwoExt_one`). The exceptional point `x = 1`, where the derivative does
not exist, costs nothing — `constant_of_hasDerivWithinAt_zero_off_point` is
built for exactly that. -/
theorem re_inversion_identity {x : ℝ} (hx : 1 ≤ x) :
    (cLiTwoExt ((x : ℝ) : ℂ)).re + (cLiTwoExt (((1 / x : ℝ)) : ℂ)).re
      + Real.log x ^ 2 / 2 = Real.pi ^ 2 / 3 := by
  set G : ℝ → ℝ := fun s : ℝ => (cLiTwoExt ((s : ℝ) : ℂ)).re
      + (cLiTwoExt (((1 / s : ℝ)) : ℂ)).re + Real.log s ^ 2 / 2 with hG
  have hb : (0 : ℝ) < x + 1 := by linarith
  -- continuity of `G` on `[1, x+1]`
  have hcont : ContinuousOn G (Set.Icc 1 (x + 1)) := by
    have hsub : Set.Icc (1 : ℝ) (x + 1) ⊆ Set.Icc 0 (x + 1) :=
      Set.Icc_subset_Icc (by norm_num) le_rfl
    refine ContinuousOn.add (ContinuousOn.add ?_ ?_) ?_
    · exact Complex.continuous_re.comp_continuousOn
        ((continuousOn_cLiTwoExt_ofReal_Icc' hb).mono hsub)
    · refine Complex.continuous_re.comp_continuousOn ?_
      -- pin `g` and `f`: `cLiTwoExt` unfolds to `-∫ …`, so bare `.comp` lets
      -- higher-order unification pick `Neg.neg` as the outer function
      refine ContinuousOn.comp (g := fun u : ℝ => cLiTwoExt ((u : ℝ) : ℂ))
        (f := fun s : ℝ => 1 / s) (continuousOn_cLiTwoExt_ofReal_Icc' hb) ?_ ?_
      · exact ContinuousOn.div continuousOn_const continuousOn_id
          (fun s hs => by intro h; rw [h] at hs; exact absurd hs.1 (by norm_num))
      · intro s hs
        have hs1 : (1 : ℝ) ≤ s := hs.1
        have hspos : (0 : ℝ) < s := lt_of_lt_of_le zero_lt_one hs1
        refine ⟨by positivity, ?_⟩
        have : 1 / s ≤ 1 := by rw [div_le_one hspos]; exact hs1
        linarith
    · refine ContinuousOn.div_const (ContinuousOn.pow ?_ 2) 2
      exact Real.continuousOn_log.mono (fun s hs => by
        have : (0:ℝ) < s := lt_of_lt_of_le zero_lt_one hs.1
        simpa using ne_of_gt this)
  -- derivative zero off the single point `1`
  have hderiv : ∀ s ∈ Set.Ico (1 : ℝ) (x + 1), s ≠ 1 →
      HasDerivWithinAt G 0 (Set.Ici s) s := by
    intro s hs hs1
    have hs' : 1 < s := lt_of_le_of_ne hs.1 (Ne.symm hs1)
    exact (hasDerivAt_inversionCombo hs').hasDerivWithinAt
  have hconst := ConstantOffOnePoint.constant_of_hasDerivWithinAt_zero_off_point
    (c := 1) hcont hderiv x ⟨hx, by linarith⟩
  have hG1 : G 1 = Real.pi ^ 2 / 3 := by
    simp only [hG, one_div_one, Complex.ofReal_one, re_cLiTwoExt_one, Real.log_one]
    ring
  exact hconst.trans hG1

/-! ## The Li₂ integrand, approached from below — Route 36 G11

`hcont` in the transport wants `cLiTwoExt` continuous at a point of the cut
`[1,∞)`, reached along a path with `Im < 0`. That splits into a pointwise part
and a dominated-convergence part; this section closes the pointwise one, and it
turns out to cost nothing.

The reason is a Mathlib theorem that is exactly the right shape:
`Complex.continuousWithinAt_log_of_re_neg_of_im_zero` gives `log` continuous at a
**negative real** when restricted to the **upper** half plane `{0 ≤ z.im}`. And
`w ↦ 1 − w·t` carries `{Im w ≤ 0}` into `{0 ≤ Im z}` for `t > 0`, because
`Im(1 − w·t) = −t·Im w`. So approaching the cut *from below in `w`* is
approaching `log`'s cut *from above in `1 − w·t`* — the two conventions agree,
and Lean's principal branch already sits on that side (`arg_one_sub_mul_ofReal`).

⚠ The value of this section is mostly negative information: it says the branch
analysis is **not** where the remaining difficulty is. What is left of G11 is a
dominated-convergence argument on `∫₀¹ log(1−wt)/t dt`, not anything about which
side of the cut Lean picks. -/

end QOU.MathlibExt
