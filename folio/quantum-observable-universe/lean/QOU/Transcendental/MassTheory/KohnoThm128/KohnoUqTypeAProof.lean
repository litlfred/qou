import QOU.Transcendental.MassTheory.KohnoThm128
import BraidKnotOctonion.KohnoUqCommute

/-!
# `KohnoThm128`: the `U_q` clause in type A, proved

`KohnoUqTypeA d N` (Kohno 1987, Thm 1.2.8, the `U_q(sl_d)` clause) was carried as a cited
hypothesis. It is the complex instance of the ring-first theorem
`QOU.SchurWeyl.KohnoUq.kohno_uq_typeA`, with `si = s⁻¹`: the corpus definitions `kohnoT`,
`cartanK`, `siteProd` and `multiDiag` are, entry for entry, the generic ones there
(`kohnoT_apply`). The proof
reads `T(q)` as Jimbo's `Ř(q⁻¹)` with the order of `Fin d` reversed and uses the corpus's
`U_q(gl_d)` intertwining (`BraidKnotOctonion.QuantumGLAction`).

The base ring is `ℂ` only because the statement is; nothing archimedean is used.

-- Ref: [kohno1987] T. Kohno, Ann. Inst. Fourier 37 (1987) 139–160, Thm 1.2.8, eq. (1.2.9).
-/

namespace QOU.Mass.KohnoThm128

/-- **Kohno, Thm 1.2.8, `U_q` clause, type A: proved.** -/
theorem kohnoUqTypeA (d N : ℕ) : KohnoUqTypeA d N := by
  intro s hs i hi j
  have h := QOU.SchurWeyl.KohnoUq.kohno_uq_typeA (s := s) (si := s⁻¹) (mul_inv_cancel₀ hs)
    (i := i) (i1 := ⟨i + 1, hi⟩) rfl j
  have hK : cartanK s⁻¹ i hi = QOU.SchurWeyl.KohnoUq.cartanDiag s⁻¹ s i := by
    rw [cartanK, inv_inv]; rfl
  have hT : kohnoT (d := d) (s ^ 2) = QOU.SchurWeyl.KohnoUq.kohnoTR (s ^ 2) := by
    ext a b
    rw [kohnoT_apply]
    rfl
  dsimp only
  rw [hK, hT]
  exact h

end QOU.Mass.KohnoThm128
