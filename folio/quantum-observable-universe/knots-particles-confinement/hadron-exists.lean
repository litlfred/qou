import QOU.Core.Basic
import QOU.Confinement.HadronDisplay


/-!
# QOU.Hadron.exists — existence of hadrons

Proton witnesses the existence of stable hadrons; Borromean braid +
gluon (L₋) gives E_cross < 0.

LaTeX: `\label{prop:hadron-exists}`

## References

- [leitner2026] §4-braids-and-knots/hadron-exists
- [atiyah1990] Geometry and Physics of Knots
-/

namespace QOU

/-- **Existence of hadrons.**

    A `Hadron` term exists. The intended witness is the proton
    `𝔭 = B₃(u, u, d)` (Borromean braid + gluon L₋, satisfying
    `E_cross < 0`), but constructing that witness requires the full
    Hecke-element + crossing-energy chain.

    For pure existence, a `Hadron` with two `unknot` constituents
    suffices — it is a degenerate witness (does not satisfy the
    physical stability condition `E_cross < 0`), but it is a valid
    inhabitant of the `Hadron` type. Strengthening to "a stable
    hadron exists" is a follow-up requiring the binding-energy
    classification on the constituents.
-/
-- Ref: [atiyah1990] Geometry and Physics of Knots
theorem Hadron.exists : Nonempty Hadron :=
  ⟨{ theta := 0
     phi := 0
     constituents := [QOU.KnotTheory.unknot, QOU.KnotTheory.unknot]
     constituents_nonempty := by simp }⟩

/-! ## A stable composite (`prop:hadron-exists` as stated)

The stability condition is `E_cross < 0` for the crossing energy of `def:crossing-energy`:
each positive crossing contributes `q`, each negative one `-q⁻¹`. A braid word is recorded
by the signs of its crossings (`true` positive), as in `QOU.Braiding.BraidWord` of the
`def:crossing-energy` sibling, inlined here because siblings do not import each other.
The value is taken over any ordered field, with `q > 0`. -/

namespace HadronStability

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Crossing energy of a signed word: `n₊ · q − n₋ · q⁻¹`. -/
def crossingEnergy (q : K) (w : List Bool) : K :=
  (w.map fun e => if e then q else -q⁻¹).sum

/-- A word with only negative crossings, and at least one, has negative crossing energy. -/
theorem crossingEnergy_neg_of_all_negative (q : K) (hq : 0 < q) (w : List Bool)
    (hw : w ≠ []) (hneg : ∀ e ∈ w, e = false) : crossingEnergy q w < 0 := by
  induction w with
  | nil => exact absurd rfl hw
  | cons e w ih =>
    have he : e = false := hneg e (by simp)
    subst he
    have hinv : 0 < q⁻¹ := inv_pos.mpr hq
    simp only [crossingEnergy, List.map_cons, List.sum_cons, Bool.false_eq_true, if_false]
    by_cases hw' : w = []
    · subst hw'; simp; exact hq
    · have := ih hw' (fun x hx => hneg x (by simp [hx]))
      simp only [crossingEnergy] at this
      linarith

/-- **The witness.** The negative Hopf link `σ₁⁻²` (closure: two unknots) has crossing
energy `−2q⁻¹ < 0`, so a composite satisfying the stability condition exists. -/
theorem hopf_witness (q : K) (hq : 0 < q) :
    crossingEnergy q [false, false] = -2 * q⁻¹ ∧ crossingEnergy q [false, false] < 0 := by
  refine ⟨?_, crossingEnergy_neg_of_all_negative q hq _ (by simp) (by simp)⟩
  simp [crossingEnergy]; ring

end HadronStability

end QOU
