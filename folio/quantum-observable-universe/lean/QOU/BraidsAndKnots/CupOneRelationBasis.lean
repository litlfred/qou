import QOU.GrobnerShirshov.QuadraticPBW

/-! One quadratic rule `a b ↦ R` with `a ≠ b`: the overlap condition is vacuous, so the normal words
(no factor `a b`) are a basis (corpus diamond lemma). -/

namespace QOU.BraidsAndKnots.CupOneRelationBasis

open QOU.GrobnerShirshov.Quadratic UGB.GrobnerShirshov

variable {G : Type*} [DecidableEq G] {k : Type*} [CommRing k] {ord : AdmissibleOrder G}

/-- A single pair `(a, b)` with `a ≠ b` has no chain `(a,b),(b,c)`. -/
theorem overlap_vacuous [Nontrivial k] (d : QuadData G k ord) {a b : G} (hab : a ≠ b)
    (hp : d.pairs = {(a, b)}) : d.OverlapCondition := by
  intro x y z h1 h2
  rw [hp, Set.mem_singleton_iff, Prod.mk.injEq] at h1 h2
  exact (hab (h2.1.symm.trans h1.2)).elim

/-- **The normal words of the one-relation cup algebra are a basis.** -/
theorem normalFormBasis_one [Nontrivial k] [DecidableEq k] (d : QuadData G k ord) {a b : G}
    (hab : a ≠ b) (hp : d.pairs = {(a, b)}) : NormalFormBasis ord d.sys :=
  d.normalFormBasis (overlap_vacuous d hab hp)

end QOU.BraidsAndKnots.CupOneRelationBasis
