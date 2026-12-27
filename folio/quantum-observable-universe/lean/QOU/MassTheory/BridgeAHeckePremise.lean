import QOU.Core.FibreBraidingStandard

/-!
# Bridge A: the premise that the Hecke relation needs, exactly

Audit: `docs/audits/2026-12-23-bridge-a-locality-and-independence.md` (beans `qou-3ewg`, `qou-xp08`).

The Hecke relation on the crossing `B = β_{V,V}` of the fundamental object does not follow from the
axioms (`BridgeAHeckeIndependence`). The missing premise is `B = a + b (ε ≫ η)`: the crossing is a
combination of the identity and the cup-cap.

* `heckeCrossing_of_span`: it suffices, over any commutative ring;
* `heckeCrossing_iff_span`: for a two-strand chiral universe with free fibre, a Hecke crossing with
  `p⁴ - 1` not a zero divisor exists iff the premise holds with `a⁴ - 1` not a zero divisor.

`BridgeALoopValue` derives the premise when `δ² - 4` is not a zero divisor, for the loop value `δ` of
the fundamental object.

Ring-first; no measured value.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory Module

universe u v w

namespace QOU.MassTheory.BridgeAHeckePremise

section Exact

variable {R : Type w} [CommRing R] (Q : QuantumObservableUniverse.{u, v, w} R)

/-- The crossing lies in the span of the identity and the cup-cap, with coefficients `a`, `b`. -/
def CrossingInSpan (a b : R) : Prop :=
  letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
  letI := Q.braidedInst
  (β_ Q.fundamentalObj Q.fundamentalObj).hom
    = a • 𝟙 (Q.fundamentalObj ⊗ Q.fundamentalObj)
      + b • ((Q.exteriorSquareProj ≫ Q.volumeIso.hom) ≫ Q.coform)

/-- **The premise suffices**, over any commutative ring. -/
theorem heckeCrossing_of_span {a b : R} (h : CrossingInSpan Q a b) : Q.HeckeCrossing a := by
  letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
  letI := Q.braidedInst
  have hv := Q.braiding_volumeForm
  set B := (β_ Q.fundamentalObj Q.fundamentalObj).hom
  set E := (Q.exteriorSquareProj ≫ Q.volumeIso.hom) ≫ Q.coform
  have hBE : B ≫ E = (-Q.twistScalarInv) • E := by
    show B ≫ (Q.exteriorSquareProj ≫ Q.volumeIso.hom) ≫ Q.coform = _
    rw [← Category.assoc, hv, Linear.smul_comp]
  have hB : B = a • 𝟙 _ + b • E := h
  have hE : b • E = B - a • 𝟙 _ := by rw [hB]; abel
  show B ≫ B = (a + -Q.twistScalarInv) • B - (a * -Q.twistScalarInv) • 𝟙 _
  calc B ≫ B = B ≫ (a • 𝟙 _ + b • E) := by rw [← hB]
    _ = a • B + (-Q.twistScalarInv) • (b • E) := by
        rw [Preadditive.comp_add, Linear.comp_smul, Linear.comp_smul, Category.comp_id, hBE,
          smul_comm b]
    _ = _ := by rw [hE, smul_sub, smul_smul, add_smul, mul_comm a]; abel

/-- **The premise is necessary and sufficient.** For a two-strand chiral universe with free
fibre: a Hecke crossing with `p⁴ - 1` not a zero divisor exists iff the crossing is a combination
`a + b (ε ≫ η)` of the identity and the cup-cap with `a⁴ - 1` not a zero divisor. -/
theorem heckeCrossing_iff_span (hχ : Q.TwoStrandChiral) {n : ℕ}
    (b : letI := Q.catInst; Basis (Fin n) R (Q.fibreFunctor.obj Q.fundamentalObj)) :
    (∃ p, p ^ 4 - 1 ∈ nonZeroDivisors R ∧ Q.HeckeCrossing p) ↔
      ∃ x y, x ^ 4 - 1 ∈ nonZeroDivisors R ∧ CrossingInSpan Q x y :=
  ⟨fun ⟨p, hp, hH⟩ => ⟨p, _, hp, Q.braiding_eq_kauffman hχ b hH hp⟩,
    fun ⟨x, _, hx, h⟩ => ⟨x, hx, heckeCrossing_of_span Q h⟩⟩

end Exact

end QOU.MassTheory.BridgeAHeckePremise
