import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.TendstoGs
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.LobQuarter
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.LobThreeQuarters

/-!
# Whitehead chains: `lemma_3`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 lemma_3
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

/-- **van der Veen, Lemma 3, with its constant.** The central term
`S̃_N = S_{⌊N/2⌋,⌊N/4⌋}` satisfies `log S̃_N = (4N/π) Λ(π/4) − ½ log(2N) + o(1)`; here
`4 Λ(π/4) = 2 Cl₂(π/2)`.

Cited result: arxiv-math-0611181v2#lemma:3 -/
theorem lemma_3 :
    Tendsto (fun N : ℕ => Real.log (whiteheadTerm N (N / 2) (N / 4))
      - ((N : ℝ) / π * (4 * Lob (π / 4)) - Real.log (2 * N) / 2)) atTop (𝓝 0) := by
  have hh := tendsto_Gs (r := 1 / 2) (by norm_num) (by norm_num) (k := fun N => N / 2)
    (Eventually.of_forall fun N => (abs_half_sub N).trans (by norm_num))
  have hq := tendsto_Gs (r := 1 / 4) (by norm_num) (by norm_num) (k := fun N => N / 4)
    (Eventually.of_forall fun N => (abs_quarter_sub N).trans (by norm_num))
  have ht := tendsto_Gs (r := 3 / 4) (by norm_num) (by norm_num) (k := fun N => N / 4 + N / 2)
    (Eventually.of_forall fun N => by
      have h1 := abs_half_sub N
      have h2 := abs_quarter_sub N
      have := (abs_add_le _ _).trans (add_le_add h2 h1)
      refine le_trans (le_of_eq ?_) (this.trans (by norm_num))
      congr 1; push_cast; ring)
  have h := ((ht.sub hq).const_mul 2).sub hh
  simp only [sub_zero, mul_zero] at h
  refine h.congr' ?_
  filter_upwards [eventually_ge_atTop 4] with N hN
  have hNpos : (0:ℝ) < N := by exact_mod_cast (show 0 < N by omega)
  have e1 : (3 / 4 : ℝ) * π = 3 * π / 4 := by ring
  have e2 : (1 / 4 : ℝ) * π = π / 4 := by ring
  have e3 : (1 / 2 : ℝ) * π = π / 2 := by ring
  rw [log_whiteheadTerm_Gs (by omega), e1, e2, e3, lob_three_quarters, lob_quarter,
    Lob_pi_div_two, sin_three_pi_div_four, ← two_log_two_sin_pi_div_four, Real.sin_pi_div_two]
  push_cast
  ring_nf

end QOU.Knot.WhiteheadChain
