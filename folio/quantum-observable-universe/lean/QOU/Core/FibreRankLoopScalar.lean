import QOU.Core.VacuumNoetherianCoamenable
import MathlibExt.FibreLoopScalar

/-!
# The fibre rank is two unless the loop scalar is one

`QOU.Core.VacuumNoetherianCoamenable` derived `n ≤ 2` for the fibre rank `n = rank τ(V)` from
condition 3(b) (the Noetherian vacuum algebra), and took `n ≥ 2` from faithfulness on the
Temperley–Lieb invariants. Here `n ≥ 2` is derived from the axioms instead, with one condition on
a single scalar:

* `n ≠ 0` (`QuantumObservableUniverse.fibreRank_ne_zero`), from the axioms alone. A zero fibre on
  `V` makes every morphism out of `V ⊗ V` zero (faithfulness), so the epimorphism
  `π : V ⊗ V ↠ Λ²V` kills `Λ²V ≅ 𝟙`, and then `τ(𝟙) ≅ R` is zero.
* `n ≠ 1` unless the **loop scalar** `d = τ(ev ∘ coev) ∈ R` equals `1`
  (`QuantumObservableUniverse.loopScalar_eq_one_of_rank_one`). In rank one the transported snake
  identity reads `e · f = 1` for the coordinates `e` of `τ(coev)` and `f` of `τ(ev)`, and the loop
  is the same product `e · f`. Rank-one fibre functors do exist at that value (Bichon 2003), so
  the condition cannot be dropped without a further axiom.

So `d ≠ 1` gives `n = 2` (`QuantumObservableUniverse.fibreRank_eq_two`) and co-amenability
(`QuantumObservableUniverse.coamenable_of_loopScalar_ne_one`), with no premise on the invariants.

Ring-first: any nontrivial commutative ring `R`; no field, no `q`, no measured value.

-- Ref: [bichon2003] https://doi.org/10.1081/AGB-120022801 (fibre functors of every rank).
-/

set_option autoImplicit false

namespace QOU

open CategoryTheory MonoidalCategory Module
open QOU.BraidsAndKnots.FibreCoamenabilityBraided MathlibExt.FibreLoopScalar

universe u v w


section Axioms

variable {R : Type w} [CommRing R] [Nontrivial R]

/-- **The loop scalar** of a quantum observable universe: `τ(ev ∘ coev) ∈ R`, with
`ev = volumeIso.hom ∘ π` and `coev` the coform. -/
noncomputable def QuantumObservableUniverse.loopScalar (Q : QuantumObservableUniverse.{u, v, w} R) :
    R :=
  letI := Q.catInst; letI := Q.monInst; letI := Q.fibreMonoidal
  loopScalarOf Q.fibreFunctor Q.coform (Q.exteriorSquareProj ≫ Q.volumeIso.hom)

/-- **The fibre rank is not zero** (axioms alone). -/
theorem QuantumObservableUniverse.fibreRank_ne_zero (Q : QuantumObservableUniverse.{u, v, w} R)
    (b : letI := Q.catInst; Basis (Fin 0) R (Q.fibreFunctor.obj Q.fundamentalObj)) : False := by
  letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.fibreMonoidal
  letI := Q.fibreFaithful; letI := Q.fibreAdditive; haveI := Q.exteriorSquare_epi
  refine false_of_subsingleton_fibre Q.fibreFunctor Q.exteriorSquareProj Q.volumeIso ⟨fun m m' => ?_⟩
  rw [← b.sum_repr m, ← b.sum_repr m']
  simp

omit [Nontrivial R] in
/-- **A rank-one fibre has loop scalar `1`**, by the transported snake identity. -/
theorem QuantumObservableUniverse.loopScalar_eq_one_of_rank_one
    (Q : QuantumObservableUniverse.{u, v, w} R)
    (b : letI := Q.catInst; Basis (Fin 1) R (Q.fibreFunctor.obj Q.fundamentalObj)) :
    Q.loopScalar = 1 := by
  letI := Q.catInst; letI := Q.monInst; letI := Q.fibreMonoidal
  exact loopScalarOf_eq_one_of_rank_one Q.fibreFunctor Q.coform _ Q.coform_snake_left b

/-- **The fibre rank is two** whenever the loop scalar is not `1`: condition 3(b) gives `n ≤ 2`,
the volume form gives `n ≠ 0`, and the snake identity gives `n ≠ 1`. -/
theorem QuantumObservableUniverse.fibreRank_eq_two (Q : QuantumObservableUniverse.{u, v, w} R)
    {n : ℕ} (b : letI := Q.catInst; Basis (Fin n) R (Q.fibreFunctor.obj Q.fundamentalObj))
    (hd : Q.loopScalar ≠ 1) : n = 2 := by
  have h2 := Q.fibreRank_le_two b
  interval_cases n
  · exact (Q.fibreRank_ne_zero b).elim
  · exact (hd (Q.loopScalar_eq_one_of_rank_one b)).elim
  · rfl

/-- **Co-amenability from the axioms and `d ≠ 1`**, with no premise on the invariants. -/
theorem QuantumObservableUniverse.coamenable_of_loopScalar_ne_one
    (Q : QuantumObservableUniverse.{u, v, w} R) {n : ℕ}
    (b : letI := Q.catInst; Basis (Fin n) R (Q.fibreFunctor.obj Q.fundamentalObj))
    (hd : Q.loopScalar ≠ 1) : Coamenable 2 n catalan := by
  have h := Q.fibreRank_eq_two b hd
  exact (tl_coamenable_iff_eq_two (by omega)).mpr h

end Axioms

end QOU
