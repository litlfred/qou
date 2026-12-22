import BraidKnotOctonion.TorusKnotGenusFourUnique

/-!
# Co-located sibling — `prop:torus-knot-genus-four-unique`

Bundles the iff characterisation of genus-`4` torus knots (`K.genus = 4 ↔ (2, 9) ∨ (3, 5)`),
the identity `(m - 1) * n = min (m * (n - 1)) ((m - 1) * n)` for `m ≤ n`, and the concrete
instances `T_{2,9}` (crossing number `9`) and `T_{3,5}` (crossing number `10`).

-- Ref: [leitner2026] predicted-spectra/torus-knot-genus-four-unique
-- Ref: [rolfsen] Rolfsen, *Knots and Links*
-/

namespace QOU.Archimedean.TorusKnotGenusFour

open QOU.Archimedean

/-- The genus-4 torus knot `T_{2,9}`. -/
def torus29 : TorusKnot := ⟨2, 9, by decide, by decide, by decide⟩

/-- The genus-4 torus knot `T_{3,5}`. -/
def torus35 : TorusKnot := ⟨3, 5, by decide, by decide, by decide⟩

/-- For `K : TorusKnot` (`m ≤ n`), `(m - 1) * n = min (m * (n - 1)) ((m - 1) * n)`. -/
theorem crossingNumber_eq_min (K : TorusKnot) :
    K.crossingNumber = min (K.m * (K.n - 1)) ((K.m - 1) * K.n) := by
  unfold TorusKnot.crossingNumber
  symm
  apply min_eq_right
  calc (K.m - 1) * K.n
      = K.m * K.n - K.n := Nat.sub_one_mul K.m K.n
    _ ≤ K.m * K.n - K.m := Nat.sub_le_sub_left K.m_le_n (K.m * K.n)
    _ = K.m * (K.n - 1) := (Nat.mul_sub_one K.m K.n).symm

/-- **Full iff statement of `prop:torus-knot-genus-four-unique`**, bundled with crossing numbers
`9` and `10` and concrete inhabitants `T_{2,9}` and `T_{3,5}`. -/
theorem torus_knot_genus_four_unique_iff :
    (∀ K : TorusKnot, K.genus = 4 ↔ (K.m = 2 ∧ K.n = 9) ∨ (K.m = 3 ∧ K.n = 5)) ∧
    (∀ K : TorusKnot, K.crossingNumber = min (K.m * (K.n - 1)) ((K.m - 1) * K.n)) ∧
    (torus29.genus = 4 ∧ torus29.crossingNumber = 9) ∧
    (torus35.genus = 4 ∧ torus35.crossingNumber = 10) := by
  refine ⟨fun K => ⟨torus_knot_genus_four_unique K, ?_⟩, crossingNumber_eq_min,
    ⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩
  rintro (⟨hm, hn⟩ | ⟨hm, hn⟩)
  · simp [TorusKnot.genus, hm, hn]
  · simp [TorusKnot.genus, hm, hn]

end QOU.Archimedean.TorusKnotGenusFour
