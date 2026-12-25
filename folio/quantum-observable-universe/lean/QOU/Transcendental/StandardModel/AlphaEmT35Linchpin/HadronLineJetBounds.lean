import QOU.Transcendental.StandardModel.AlphaEmT35Linchpin.HadronLineParamSq
import QOU.Transcendental.StandardModel.AlphaEmT35Linchpin

/-!
# `AlphaEmT35Linchpin`, step 8 of 9: `hadronLine_jet_bounds`

Split from `QOU.Transcendental.StandardModel.AlphaEmT35Linchpin` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hadronLine_jet_bounds
-/


namespace QOU.StandardModel.AlphaEmT35Linchpin

open QOU.QInteger (qIntBal qIntBal_def qIntBalCl qIntBalCl_one)
open QOU.Braiding.WeakVertexT35 (stdGen0 stdGen1 stdGen_M stdGen_M_cubed_eq_one chi21_T35)

section ArchimedeanHadronLineBridge

open QOU.QBeta.WeakVertexTwoTerm (Econn kappa)


/-- **Rigorous Alternating Taylor Jet Bounds for `1 - t² = 1 - exp(-α)` (`hadronLine_jet_bounds`):**
For every `α ≥ 0`, the double-braiding chordal holonomy defect `1 - (hadronLineParam α)²` satisfies
`α - α²/2 ≤ 1 - t² ≤ α - α²/2 + α³/6` (and `1 - t² ≤ α`). -/
theorem hadronLine_jet_bounds (α : ℝ) (hα : 0 ≤ α) :
    1 - (hadronLineParam α) ^ 2 ≤ α ∧
    α - α ^ 2 / 2 ≤ 1 - (hadronLineParam α) ^ 2 ∧
    1 - (hadronLineParam α) ^ 2 ≤ α - α ^ 2 / 2 + α ^ 3 / 6 := by
  rw [hadronLineParam_sq]
  have h1 : 1 - α ≤ Real.exp (-α) := by
    have := Real.add_one_le_exp (-α)
    linarith
  have hub1 : 1 - Real.exp (-α) ≤ α := by linarith
  have hg2_mono : MonotoneOn (fun x : ℝ => 1 - x + x ^ 2 / 2 - Real.exp (-x)) (Set.Ici 0) := by
    apply monotoneOn_of_deriv_nonneg (convex_Ici 0)
    · fun_prop
    · fun_prop
    · intro x hx
      have hderiv : HasDerivAt (fun y : ℝ => 1 - y + y ^ 2 / 2 - Real.exp (-y))
          (-1 + x + Real.exp (-x)) x := by
        have hd1 : HasDerivAt (fun y : ℝ => 1 - y + y ^ 2 / 2) (-1 + x) x := by
          convert ((hasDerivAt_const x (1 : ℝ)).sub (hasDerivAt_id x)).add
            (((hasDerivAt_pow 2 x).div_const 2)) using 1
          (try (funext y; first | rfl | (simp only [Function.comp_def, Pi.div_apply, Pi.sub_apply, Pi.add_apply, Pi.mul_apply, Pi.neg_apply, id]; done) | (simp [Function.comp_def]; done) | (simp [Function.comp_def]; ring)))
          ring
        have hd2 : HasDerivAt (fun y : ℝ => Real.exp (-y)) (-Real.exp (-x)) x := by
          simpa [Function.comp_def] using (Real.hasDerivAt_exp (-x)).comp x (hasDerivAt_id x).neg
        convert hd1.sub hd2 using 1
        (try (funext y; first | rfl | (simp only [Function.comp_def, Pi.div_apply, Pi.sub_apply, Pi.add_apply, Pi.mul_apply, Pi.neg_apply, id]; done) | (simp [Function.comp_def]; done) | (simp [Function.comp_def]; ring)))
        ring
      rw [hderiv.deriv]
      have := Real.add_one_le_exp (-x)
      linarith
  have hg2_nonneg : 0 ≤ 1 - α + α ^ 2 / 2 - Real.exp (-α) := by
    have h0 := hg2_mono (Set.self_mem_Ici) hα hα
    simp at h0
    linarith
  have hg3_mono : MonotoneOn (fun x : ℝ => x - x ^ 2 / 2 + x ^ 3 / 6 - (1 - Real.exp (-x)))
      (Set.Ici 0) := by
    apply monotoneOn_of_deriv_nonneg (convex_Ici 0)
    · fun_prop
    · fun_prop
    · intro x hx
      have hx0 : 0 ≤ x := (Set.mem_Ioi.mp (interior_Ici (a := (0 : ℝ)) ▸ hx)).le
      have hderiv : HasDerivAt (fun y : ℝ => y - y ^ 2 / 2 + y ^ 3 / 6 - (1 - Real.exp (-y)))
          (1 - x + x ^ 2 / 2 - Real.exp (-x)) x := by
        have hd1 : HasDerivAt (fun y : ℝ => y - y ^ 2 / 2 + y ^ 3 / 6)
            (1 - x + x ^ 2 / 2) x := by
          convert ((hasDerivAt_id x).sub ((hasDerivAt_pow 2 x).div_const 2)).add
            ((hasDerivAt_pow 3 x).div_const 6) using 1
          (try (funext y; first | rfl | (simp only [Function.comp_def, Pi.div_apply, Pi.sub_apply, Pi.add_apply, Pi.mul_apply, Pi.neg_apply, id]; done) | (simp [Function.comp_def]; done) | (simp [Function.comp_def]; ring)))
          ring
        have hd2 : HasDerivAt (fun y : ℝ => 1 - Real.exp (-y)) (Real.exp (-x)) x := by
          have hexp : HasDerivAt (fun y : ℝ => Real.exp (-y)) (-Real.exp (-x)) x := by
            simpa [Function.comp_def] using (Real.hasDerivAt_exp (-x)).comp x (hasDerivAt_id x).neg
          convert (hasDerivAt_const x (1 : ℝ)).sub hexp using 1
          (try (funext y; first | rfl | (simp only [Function.comp_def, Pi.div_apply, Pi.sub_apply, Pi.add_apply, Pi.mul_apply, Pi.neg_apply, id]; done) | (simp [Function.comp_def]; done) | (simp [Function.comp_def]; ring)))
          ring
        exact hd1.sub hd2
      rw [hderiv.deriv]
      have h0 := hg2_mono (Set.self_mem_Ici) hx0 hx0
      simp at h0
      linarith
  have hg3_nonneg : 0 ≤ α - α ^ 2 / 2 + α ^ 3 / 6 - (1 - Real.exp (-α)) := by
    have h0 := hg3_mono (Set.self_mem_Ici) hα hα
    simp at h0
    linarith
  exact ⟨hub1, by linarith, by linarith⟩


end ArchimedeanHadronLineBridge
end QOU.StandardModel.AlphaEmT35Linchpin
