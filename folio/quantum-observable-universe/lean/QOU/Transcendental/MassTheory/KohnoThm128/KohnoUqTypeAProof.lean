import QOU.Transcendental.MassTheory.KohnoThm128
import BraidKnotOctonion.KohnoUqCommute

/-!
# `KohnoThm128`: the `U_q` clause in type A, proved

`KohnoUqTypeA d N` (Kohno 1987, Thm 1.2.8, the `U_q(sl_d)` clause) was carried as a cited
hypothesis. It is the complex instance of the ring-first theorem
`QOU.SchurWeyl.KohnoUq.kohno_uq_typeA`, with `si = s⁻¹`, read in the word basis: the corpus
tables `kohnoT` at the sites `j, j+1`, `siteProd` and `multiDiag` of `cartanK` are the tables of
the operators `kohnoAtE`, `cartanE` and `coprodE` (`embedPair_kohnoT`, `siteProd_diagonal`,
`multiDiag_diagonal`). The proof reads `T(q)` as Jimbo's `Ř(q⁻¹)` with the order of `Fin d`
reversed and uses the corpus's `U_q(gl_d)` intertwining (`BraidKnotOctonion.QuantumGLActionEnd`).

The base ring is `ℂ` only because the statement is; nothing archimedean is used.

-- Ref: [kohno1987] T. Kohno, Ann. Inst. Fourier 37 (1987) 139–160, Thm 1.2.8, eq. (1.2.9).
-/

namespace QOU.Mass.KohnoThm128

/-- **Kohno, Thm 1.2.8, `U_q` clause, type A: proved.** -/
theorem kohnoUqTypeA (d N : ℕ) : KohnoUqTypeA d N := by
  intro s hs i hi j
  obtain ⟨h1, h2, h3⟩ := QOU.SchurWeyl.KohnoUq.kohno_uq_typeA (s := s) (si := s⁻¹)
    (mul_inv_cancel₀ hs) (i := i) (i1 := ⟨i + 1, hi⟩) rfl j
  have hne : (j.castSucc : Fin (N + 1)) ≠ j.succ := (Fin.castSucc_lt_succ j).ne
  dsimp only
  rw [cartanK, cartanK, inv_inv,
    embedPair_kohnoT hne (pow_ne_zero 2 hs), multiDiag_diagonal, multiDiag_diagonal,
    siteProd_diagonal, ← inv_pow]
  exact ⟨commute_toMatrix' h1, commute_toMatrix' h2, commute_toMatrix' h3⟩

end QOU.Mass.KohnoThm128
