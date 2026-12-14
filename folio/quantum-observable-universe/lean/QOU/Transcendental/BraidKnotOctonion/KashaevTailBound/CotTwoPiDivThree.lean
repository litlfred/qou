import QOU.Transcendental.BraidKnotOctonion.KashaevTailBound.KashaevProdRightTail

/-!
# `KashaevTailBound`, step 5 of 22: `cot_two_pi_div_three`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevTailBound` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevTailBound.lean`.

Archimedean step: T3 cot_two_pi_div_three
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-! ## Part 4 — the left tail, from a SECANT bound

Concavity is the wrong way round on the left: the terms are rising towards the
saddle, so what is needed is a LOWER bound on `f = log(2 sin)`, and the tangent
gives an upper one.  A secant does the job on a bounded window — `cot` is
antitone, so `cot ≤ cot(2π/3) = −1/√3` on `[2π/3, θ*]`, and integrating that
back from `θ*` (where `f` vanishes) gives `f(θ) ≥ (θ* − θ)/√3` there. -/

/-- `cot(2π/3) = −1/√3`. -/
theorem cot_two_pi_div_three :
    Real.cos (2 * π / 3) / Real.sin (2 * π / 3) = -(1 / Real.sqrt 3) := by
  have h1 : (2 : ℝ) * π / 3 = π - π / 3 := by ring
  have hs3 : (0 : ℝ) < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
  rw [h1, Real.cos_pi_sub, Real.sin_pi_sub, Real.cos_pi_div_three,
    Real.sin_pi_div_three]
  field_simp

end QOU.Knot.FigureEightVolume
