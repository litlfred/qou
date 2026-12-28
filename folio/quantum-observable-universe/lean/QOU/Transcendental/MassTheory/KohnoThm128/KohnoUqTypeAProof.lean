import QOU.Transcendental.MassTheory.KohnoThm128
import BraidKnotOctonion.KohnoUqCommute

/-!
# `KohnoThm128`: the `U_q` clause in type A, proved

`KohnoUqTypeA d N` (Kohno 1987, Thm 1.2.8, the `U_q(sl_d)` clause) was carried as a cited
hypothesis. It is the complex instance of the ring-first theorem
`QOU.SchurWeyl.KohnoUq.kohno_uq_typeA`, with `si = s⁻¹`, read in the word basis: the corpus
tables `kohnoT` at the sites `j, j+1`, `siteProd` and `multiDiag` of `cartanK` are the tables of
the operators `kohnoAtE`, `cartanE` and `coprodE`. The first is `embedPair_kohnoT`; the other two
compare entries, which `cartanE_δ_apply` and `coprodE_δ_apply` give on `Module.End` as products
of letter entries over the sites, the same products that define `siteProd`. Commuting operators
have commuting tables (`commute_toMatrix'`). The proof reads `T(q)` as Jimbo's `Ř(q⁻¹)` with the
order of `Fin d` reversed and uses the corpus's `U_q(gl_d)` intertwining
(`BraidKnotOctonion.QuantumGLActionEnd`).

The base ring is `ℂ` only because the statement is; nothing archimedean is used.

-- Ref: [kohno1987] T. Kohno, Ann. Inst. Fourier 37 (1987) 139–160, Thm 1.2.8, eq. (1.2.9).
-/

namespace QOU.Mass.KohnoThm128

open QOU.SchurWeyl.KohnoUq (kohnoAtE coprodE coprodE_δ_apply cartanE_δ_apply kf)
open QOU.SchurWeyl.QuantumGLEnd (cartanE)

/-- **Kohno, Thm 1.2.8, `U_q` clause, type A: proved.** -/
theorem kohnoUqTypeA (d N : ℕ) : KohnoUqTypeA d N := by
  intro s hs i hi j
  obtain ⟨h1, h2, h3⟩ := QOU.SchurWeyl.KohnoUq.kohno_uq_typeA (s := s) (si := s⁻¹)
    (mul_inv_cancel₀ hs) (i := i) (i1 := ⟨i + 1, hi⟩) rfl j
  have hne : (j.castSucc : Fin (N + 1)) ≠ j.succ := (Fin.castSucc_lt_succ (i := j)).ne
  dsimp only
  rw [cartanK, cartanK, inv_inv, embedPair_kohnoT hne (pow_ne_zero 2 hs), ← inv_pow]
  -- each table is read off the entries of its operator, site by site
  refine ⟨?_, ?_, ?_⟩ <;> [convert commute_toMatrix' h1 using 1;
    convert commute_toMatrix' h2 using 1; convert commute_toMatrix' h3 using 1] <;>
    ext a b <;> rw [toMatrix'_apply_δ]
  all_goals first
    | rw [cartanE_δ_apply]; rfl
    | rw [coprodE_δ_apply, multiDiag]
      erw [Finset.sum_apply, Finset.sum_apply]
      refine Finset.sum_congr rfl fun t _ => ?_
      rw [siteProd_apply]
      refine Finset.prod_congr rfl fun l _ => ?_
      rcases lt_trichotomy l t with h | rfl | h
      · rw [if_pos h, if_pos h]; rfl
      · rw [if_neg (lt_irrefl l), if_neg (lt_irrefl l), if_pos rfl, if_pos rfl]; rfl
      · rw [if_neg (not_lt.mpr h.le), if_neg (not_lt.mpr h.le), if_neg h.ne', if_neg h.ne']; rfl

end QOU.Mass.KohnoThm128
