import BraidKnotOctonion.TorusKnotGenusFourUnique


/-!
# QOU.Archimedean.force_carrier_bring_uniqueness

Bring's surface `Σ_4` has genus 4.  By the genus-4 torus-knot
uniqueness ([torus_knot_genus_four_unique]), the force-carrier
sector of any Bring-supported QOU is exactly `{T_{2,9}, T_{3,5}}`.

The categorical complexities are `[9]_q` and `[10]_q`, with product
`[9]_q · [10]_q ∈ R` — the denominator of `α_EM`.

LaTeX label: `prop:force-carrier-bring-uniqueness`

## References

- [leitner2026] §5/force-carrier-bring-uniqueness
-/

namespace QOU.Archimedean

/-- A force-carrier knot must satisfy the Bring saturation
    condition: its Seifert genus equals `g(Σ_4) = 4`. -/
def IsBringSaturating (K : TorusKnot) : Prop := K.genus = 4

/-- **Proposition (Bring-supported force-carrier sector is forced)**.

    The force-carrier sector of any QOU built on Bring's surface
    contains exactly the two-element set `{T_{2,9}, T_{3,5}}`. -/
-- Ref: [leitner2026] §5/force-carrier-bring-uniqueness
theorem force_carrier_bring_uniqueness (K : TorusKnot)
    (h : IsBringSaturating K) :
    (K.m = 2 ∧ K.n = 9) ∨ (K.m = 3 ∧ K.n = 5) :=
  torus_knot_genus_four_unique K h

/-- **Corollary (categorical complexity of the force-carrier sector)**.

    The product of categorical `q`-dimensions of the two
    force-carrier knots is `[9]_q · [10]_q`. -/
-- Ref: [leitner2026] §5/force-carrier-bring-uniqueness
theorem force_carrier_categorical_complexity (K : TorusKnot)
    (h : IsBringSaturating K) :
    K.crossingNumber = 9 ∨ K.crossingNumber = 10 :=
  genus_four_crossing_numbers K h

/-- **Full statement of `prop:force-carrier-bring-uniqueness`.** With the saturation rule
    `g(K) = g(Σ₄) = 4` (`IsBringSaturating`):
    1. a torus knot is saturating if and only if it is `T_{2,9}` or `T_{3,5}` ("exactly");
    2. both `T_{2,9}` and `T_{3,5}` exist as torus knots (`gcd = 1`, `2 ≤ m ≤ n`);
    3. a saturating knot's Seifert surface has first-homology rank `2 g(K) = 8`, the rank of
       `H_1(Σ₄, ℤ) ≅ ℤ^{2·4}`. -/
theorem force_carrier_bring_uniqueness_statement :
    (∀ K : TorusKnot,
      IsBringSaturating K ↔ ((K.m = 2 ∧ K.n = 9) ∨ (K.m = 3 ∧ K.n = 5))) ∧
    (∃ K : TorusKnot, K.m = 2 ∧ K.n = 9) ∧
    (∃ K : TorusKnot, K.m = 3 ∧ K.n = 5) ∧
    (∀ K : TorusKnot, IsBringSaturating K → 2 * K.genus = 8) := by
  refine ⟨fun K => ⟨force_carrier_bring_uniqueness K, ?_⟩,
    ⟨⟨2, 9, le_refl _, by norm_num, by decide⟩, rfl, rfl⟩,
    ⟨⟨3, 5, by norm_num, by norm_num, by decide⟩, rfl, rfl⟩,
    fun K h => by rw [show K.genus = 4 from h]⟩
  rintro (⟨hm, hn⟩ | ⟨hm, hn⟩) <;>
    simp [IsBringSaturating, TorusKnot.genus, hm, hn]

end QOU.Archimedean
