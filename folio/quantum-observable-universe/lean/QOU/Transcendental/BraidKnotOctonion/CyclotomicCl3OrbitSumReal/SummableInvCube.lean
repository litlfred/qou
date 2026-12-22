import QOU.Transcendental.BraidKnotOctonion.CyclotomicCl3OrbitSumReal
import BraidKnotOctonion.CyclotomicCl3OrbitSum
import Mathlib.NumberTheory.ZetaValues
import MathlibExt.Polylogarithm

/-!
# `CyclotomicCl3OrbitSumReal`, step 2 of 4: `summable_inv_cube`

Split from `QOU.Transcendental.BraidKnotOctonion.CyclotomicCl3OrbitSumReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 summable_inv_cube
-/


namespace QOU.Transcendental.BraidKnotOctonion.CyclotomicCl3OrbitSumReal

open QOU.BraidKnot.CyclotomicCl3OrbitSum


theorem summable_inv_cube : Summable (fun m : ℕ => 1 / (m : ℝ) ^ 3) :=
  Real.summable_one_div_nat_pow.mpr (by norm_num)


end QOU.Transcendental.BraidKnotOctonion.CyclotomicCl3OrbitSumReal
