import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum.SwapSndThdMem

/-!
# `LobachevskyMaximum`, step 16 of 17: `volChart_isMaxOn_regular`

Split from `QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LobachevskyMaximum.lean`.

Archimedean step: T1 volChart_isMaxOn_regular
-/

namespace IdealTetrahedronConcavity
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller Set

/-! ### T4 -/

/-- **T4 — the regular triple `(π/3, π/3, π/3)` maximises the Lobachevsky volume
sum, and is the ONLY maximiser.**

Milnor's theorem, in its analytic form: this is a statement about the function
`Λ(α) + Λ(β) + Λ(π - α - β)`, and becomes the geometric statement only modulo
`qou-idvt` T2 (open). -/
theorem volChart_isMaxOn_regular :
    IsMaxOn volChart angleSimplex ((Real.pi / 3, Real.pi / 3) : ℝ × ℝ) := by
  obtain ⟨m, hmem, hmax⟩ := exists_isMaxOn_angleSimplex
  -- the swapped points are maximisers too, hence equal to `m` by T3
  have h1 : ((m.2, m.1) : ℝ × ℝ) = m := by
    refine volChart_maximiser_unique ?_ hmax (swap_mem hmem) hmem
    intro x hx
    rw [mem_setOf_eq, volChart_swap]
    exact hmax hx
  have h2 : ((m.1, Real.pi - m.1 - m.2) : ℝ × ℝ) = m := by
    refine volChart_maximiser_unique ?_ hmax (swap_snd_thd_mem hmem) hmem
    intro x hx
    rw [mem_setOf_eq, volChart_swap_snd_thd]
    exact hmax hx
  -- fixed by both swaps forces the regular point
  have he1 : m.2 = m.1 := congrArg Prod.fst h1
  have he2 : Real.pi - m.1 - m.2 = m.2 := congrArg Prod.snd h2
  have hm1 : m.1 = Real.pi / 3 := by linarith
  have hm2 : m.2 = Real.pi / 3 := by linarith
  have : m = ((Real.pi / 3, Real.pi / 3) : ℝ × ℝ) := Prod.ext hm1 hm2
  rwa [this] at hmax

end IdealTetrahedronConcavity
