import QOU.Transcendental.MassTheory.KohnoThm128.KohnoTypeAAll
import QOU.Transcendental.MassTheory.KohnoThm128.KohnoUqTypeAProof

/-!
# Kohno, Theorem 1.2.8 in type A: the proof

`kohnoThm128TypeA`: the theorem for `sl(d)`, every `d`, on any number of strands. It joins the
conjugacy `kohnoTypeA` and the commutation with `U_q(sl_d)`, `kohnoUqTypeA`.

Archimedean step: T3 `kohnoThm128TypeA`
-/

set_option autoImplicit false

namespace QOU.Mass.KohnoThm128

/-- **Kohno, Thm 1.2.8 for `sl(d)`**, for every `d` and every number of strands. -/
theorem kohnoThm128TypeA (d N : ℕ) : KohnoThm128TypeA d N :=
  ⟨kohnoTypeA d N, kohnoUqTypeA d N⟩

end QOU.Mass.KohnoThm128
