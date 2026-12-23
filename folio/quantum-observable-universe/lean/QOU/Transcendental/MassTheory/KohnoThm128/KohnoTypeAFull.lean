import QOU.Transcendental.MassTheory.KohnoThm128.KohnoTypeAAll
import QOU.Transcendental.MassTheory.KohnoThm128.KohnoUqTypeAProof

/-!
# Kohno, Theorem 1.2.8, in type A

Both clauses for every `d` and every number of strands: the KZ monodromy is conjugate to Jimbo's
representation by a family analytic at `κ = 0` (`kohnoTypeA`), and Jimbo's representation commutes with
`U_q(sl_d)` (`kohnoUqTypeA`). Types B, C and D are `KohnoBCD`, which is not proved.

-- Ref: [kohno1987] T. Kohno, Ann. Inst. Fourier 37 (1987) 139–160, Thm 1.2.8.
-/

namespace QOU.Mass.KohnoThm128

/-- **Kohno, Theorem 1.2.8, type A.**

Cited result: kohno1987-aif#theorem:1.2.8 -/
theorem kohnoThm128TypeA (d N : ℕ) : KohnoThm128TypeA d N := ⟨kohnoTypeA d N, kohnoUqTypeA d N⟩

end QOU.Mass.KohnoThm128
