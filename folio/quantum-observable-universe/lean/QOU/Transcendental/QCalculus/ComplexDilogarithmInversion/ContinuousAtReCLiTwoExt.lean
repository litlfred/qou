import QOU.Transcendental.QCalculus.ComplexDilogarithmInversion.ContinuousAtReLogNegSq

/-!
# `ComplexDilogarithmInversion`, step 11 of 11: `continuousAt_re_cLiTwoExt`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmInversion` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T1 continuousAt_re_cLiTwoExt (analyticity in a continuous variable)
-/

namespace QOU.MathlibExt

open Complex Filter Topology

/-! ## The theorem -/

/-- **`Re Li₂` is continuous at every point of the cut `(1,∞)`.**

Two-sided, which is what the transport needs: at `φ = π` the argument `x·y`
reaches the cut point from below and `y/x` reaches the *same* point from above
(Route 37 G8), so a one-sided statement would have to be proved twice.

`cLiTwoExt` itself is **not** continuous there — it jumps by `2πi·log x` — so
the `.re` is load-bearing rather than cosmetic. `envelopeS` takes `.re` of every
term, which is exactly what makes the endpoint reachable. -/
theorem continuousAt_re_cLiTwoExt {x : ℝ} (hx : 1 < x) :
    ContinuousAt (fun w : ℂ => (cLiTwoExt w).re) ((x : ℝ) : ℂ) := by
  have hx0 : (0 : ℝ) < x := lt_trans zero_lt_one hx
  have hne : ((x : ℝ) : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 (ne_of_gt hx0)
  -- the open neighbourhood on which the inversion formula is available
  set U : Set ℂ := {z : ℂ | z.im ≠ 0} ∪ {z : ℂ | 1 < z.re} with hU
  have hUopen : IsOpen U :=
    (isOpen_ne.preimage Complex.continuous_im).union
      (isOpen_lt continuous_const Complex.continuous_re)
  have hmem : ((x : ℝ) : ℂ) ∈ U := Or.inr (by simpa using hx)
  -- the continuous replacement
  have hcont : ContinuousAt (fun z : ℂ => -(Real.pi ^ 2 / 6) - (cLiTwoExt z⁻¹).re
      - (Complex.log (-z) ^ 2).re / 2) ((x : ℝ) : ℂ) := by
    refine ContinuousAt.sub (ContinuousAt.sub continuousAt_const ?_) ?_
    · have hmemnc : ((x : ℝ) : ℂ)⁻¹ ∈ notCut := by
        refine Or.inr ?_
        rw [← Complex.ofReal_inv, Complex.ofReal_re, inv_lt_one₀ hx0]
        exact hx
      refine Complex.continuous_re.continuousAt.comp ?_
      exact ContinuousAt.comp (g := cLiTwoExt) (f := fun z : ℂ => z⁻¹)
        ((analyticOnNhd_cLiTwoExt _ hmemnc).continuousAt) (continuousAt_inv₀ hne)
    · exact (continuousAt_re_log_neg_sq (by simpa using hx0)).div_const 2
  refine hcont.congr ?_
  filter_upwards [hUopen.mem_nhds hmem] with z hz
  have hzc : z.im ≠ 0 ∨ 1 < z.re := hz
  have := re_invCombo_eq hzc
  simp only [invCombo, Complex.add_re, re_div_two] at this
  linarith

end QOU.MathlibExt
