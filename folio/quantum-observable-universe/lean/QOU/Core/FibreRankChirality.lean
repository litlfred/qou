import QOU.Core.FibreRankLoopScalar
import MathlibExt.FibreBraidingRankOne

/-!
# Two-strand chirality excludes fibre rank one: N46 from the axioms

Condition 5 of the quantum observable universe asks for local two-strand chirality,
`τ(β_{V,V}) ≠ τ(β_{V,V}⁻¹)`. A rank-one fibre cannot satisfy it: in rank one the snake identity
makes `τ(ev)` a unit scalar, and the hexagon with naturality of `β` against `ev` forces
`τ(β_{V,V})² = id` (`MathlibExt.FibreLoopScalar.map_braiding_hom_eq_inv_of_rank_one`).

With condition 3(b) (`n ≤ 2`, `QuantumObservableUniverse.fibreRank_le_two`) and the volume form
(`n ≠ 0`, `QuantumObservableUniverse.fibreRank_ne_zero`), chirality gives `n = 2`
(`QuantumObservableUniverse.fibreRank_eq_two_of_chiral`) and co-amenability
(`QuantumObservableUniverse.coamenable_of_chiral`). Chirality is stated as a hypothesis because the
Lean structure does not yet carry condition 5's chirality clause; it is an axiom of the paper, so
nothing beyond the stated axioms is used. This replaces the loop-scalar hypothesis of
`FibreRankLoopScalar`.

Ring-first: any commutative ring (chirality makes it nontrivial, `nontrivial_of_chiral`); no field, no `q`, no measured value.
-/

set_option autoImplicit false

namespace QOU

open CategoryTheory MonoidalCategory Module
open QOU.BraidsAndKnots.FibreCoamenabilityBraided MathlibExt.FibreLoopScalar

universe u v w

variable {R : Type w} [CommRing R]

/-- **Two-strand chirality** (condition 5): the transcribed braiding on `V ⊗ V` differs from its
inverse. -/
def QuantumObservableUniverse.TwoStrandChiral (Q : QuantumObservableUniverse.{u, v, w} R) : Prop :=
  letI := Q.catInst; letI := Q.monInst; letI := Q.braidedInst
  Q.fibreFunctor.map (β_ Q.fundamentalObj Q.fundamentalObj).hom ≠
    Q.fibreFunctor.map (β_ Q.fundamentalObj Q.fundamentalObj).inv

/-- Two-strand chirality needs a nontrivial scalar ring: over the zero ring all morphisms are equal. -/
theorem QuantumObservableUniverse.nontrivial_of_chiral
    (Q : QuantumObservableUniverse.{u, v, w} R) (hχ : Q.TwoStrandChiral) : Nontrivial R := by
  letI := Q.catInst; letI := Q.monInst; letI := Q.braidedInst
  by_contra h
  haveI := not_nontrivial_iff_subsingleton.1 h
  refine hχ (ModuleCat.hom_ext (LinearMap.ext fun x => ?_))
  haveI := Module.subsingleton R (Q.fibreFunctor.obj (Q.fundamentalObj ⊗ Q.fundamentalObj))
  exact Subsingleton.elim _ _

/-- **Chirality excludes rank one.** -/
theorem QuantumObservableUniverse.fibreRank_ne_one_of_chiral
    (Q : QuantumObservableUniverse.{u, v, w} R) (hχ : Q.TwoStrandChiral)
    (b : letI := Q.catInst; Basis (Fin 1) R (Q.fibreFunctor.obj Q.fundamentalObj)) : False := by
  letI := Q.catInst; letI := Q.monInst; letI := Q.braidedInst; letI := Q.fibreMonoidal
  exact hχ (map_braiding_hom_eq_inv_of_rank_one Q.fibreFunctor Q.coform _ Q.coform_snake_left b)

/-- **N46 from the axioms: the fibre rank is two.** Condition 3(b) gives `n ≤ 2`, the volume form
`n ≠ 0`, two-strand chirality `n ≠ 1`. -/
theorem QuantumObservableUniverse.fibreRank_eq_two_of_chiral
    (Q : QuantumObservableUniverse.{u, v, w} R) (hχ : Q.TwoStrandChiral) {n : ℕ}
    (b : letI := Q.catInst; Basis (Fin n) R (Q.fibreFunctor.obj Q.fundamentalObj)) : n = 2 := by
  haveI := Q.nontrivial_of_chiral hχ
  have h2 := Q.fibreRank_le_two b
  interval_cases n
  · exact (Q.fibreRank_ne_zero b).elim
  · exact (Q.fibreRank_ne_one_of_chiral hχ b).elim
  · rfl

/-- **Co-amenability from the axioms**, with no premise on the invariant spaces or the loop
scalar. -/
theorem QuantumObservableUniverse.coamenable_of_chiral
    (Q : QuantumObservableUniverse.{u, v, w} R) (hχ : Q.TwoStrandChiral) {n : ℕ}
    (b : letI := Q.catInst; Basis (Fin n) R (Q.fibreFunctor.obj Q.fundamentalObj)) :
    Coamenable 2 n catalan := by
  have h := Q.fibreRank_eq_two_of_chiral hχ b
  exact (tl_coamenable_iff_eq_two (by omega)).mpr h

end QOU
