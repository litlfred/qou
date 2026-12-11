import Mathlib.Algebra.Ring.Defs

/-!
# The graviton: a conjecture class

The corpus has no construction of the graviton. The nearest object is
candidate 3 of `rem:higgs-vacuum-residual-graviton`: the symmetric summand
`P₊ ∘ (r ⊗ r)` of the square of the Higgs-vacuum residual `r = id − e`. That
remark states that the identification is not derived, and lists what is
missing before a spin-2 reading is available: a rotation action, a residual of
the right rank, and an idempotent that removes the trace part of `Sym²`.

This file records those requirements as a conjecture class over the
endomorphism ring of the two-vacuum object. It has no instance. A graviton is
an element satisfying the class; whether one exists is open.

-- Ref: [leitner2026] Ch. "Mass endomorphism", rem:higgs-vacuum-residual-graviton
-/

namespace QOU.StandardModel.Particles

/-- The data the corpus already has on the endomorphism ring `R` of `X ⊗ X`:
the Higgs vacuum idempotent `ee = e ⊗ e`, the symmetric projector `pPlus`
(from the symmetry `β_{X,X}`), the residual square `rr = r ⊗ r`, and the
idempotent `trPart` onto the trace (spin-0) part of the symmetric square. -/
structure GravitonData (R : Type*) [Ring R] where
  ee : R
  pPlus : R
  rr : R
  trPart : R
  ee_idem : ee * ee = ee
  pPlus_idem : pPlus * pPlus = pPlus
  rr_idem : rr * rr = rr
  trPart_idem : trPart * trPart = trPart

/-- **Conjecture (graviton).** There is a nonzero idempotent `graviton` lying
in the symmetric residual summand `pPlus * rr`, orthogonal to the Higgs vacuum
`ee`, and orthogonal to the trace part `trPart`. No instance is given. -/
class GravitonConjecture {R : Type*} [Ring R] (D : GravitonData R) : Prop where
  exists_graviton :
    ∃ g : R, g * g = g ∧ g ≠ 0 ∧
      g * (D.pPlus * D.rr) = g ∧ (D.pPlus * D.rr) * g = g ∧
      g * D.ee = 0 ∧ D.ee * g = 0 ∧
      g * D.trPart = 0 ∧ D.trPart * g = 0

/-- An element is a graviton for the data `D` when it meets every condition of
`GravitonConjecture`. -/
def IsGraviton {R : Type*} [Ring R] (D : GravitonData R) (g : R) : Prop :=
  g * g = g ∧ g ≠ 0 ∧
    g * (D.pPlus * D.rr) = g ∧ (D.pPlus * D.rr) * g = g ∧
    g * D.ee = 0 ∧ D.ee * g = 0 ∧
    g * D.trPart = 0 ∧ D.trPart * g = 0

theorem gravitonConjecture_iff {R : Type*} [Ring R] (D : GravitonData R) :
    GravitonConjecture D ↔ ∃ g, IsGraviton D g :=
  ⟨fun h => h.exists_graviton, fun h => ⟨h⟩⟩

/-- A graviton is never the Higgs vacuum: an idempotent orthogonal to the
nonzero idempotent `ee` differs from it. -/
theorem IsGraviton.ne_ee {R : Type*} [Ring R] {D : GravitonData R} {g : R}
    (hg : IsGraviton D g) (hee : D.ee ≠ 0) : g ≠ D.ee := by
  rintro rfl
  exact hee (by simpa [D.ee_idem] using hg.2.2.2.2.1)

end QOU.StandardModel.Particles
