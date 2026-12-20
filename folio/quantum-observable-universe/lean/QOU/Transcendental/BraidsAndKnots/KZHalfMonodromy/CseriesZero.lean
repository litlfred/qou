import QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy.CpowANegDiv

/-!
# `KZHalfMonodromy`, step 5 of 11: `cseries_zero`

Split from `QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy`. Names and namespaces are unchanged.

Archimedean step: `cseries_zero`
-/

set_option autoImplicit false

namespace QOU.KZ.KZHalfMonodromy
open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

omit [CompleteSpace R] in
theorem cseries_zero (H : ℕ → R) : cseries H 0 = H 0 := by
  unfold cseries
  rw [tsum_eq_single 0]
  · simp
  · intro k hk; simp [zero_pow hk]

end QOU.KZ.KZHalfMonodromy
