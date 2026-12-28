import Mathlib.Algebra.Group.Hom.Basic
import Mathlib.Data.Set.Operations
import Mathlib.Tactic.Abel

/-!
# The complement of the range of a homomorphism

The complement of the range of a homomorphism of commutative groups is stable under the negation and
under the translations by the range, and it does not contain zero.
-/

set_option autoImplicit false

namespace MathlibExt.RangeComplement

variable {G A : Type*} [AddCommGroup G] [AddCommGroup A] {ω : G →+ A}

theorem add_mem {z : A} (hz : z ∈ (Set.range ω)ᶜ) (a : G) : z + ω a ∈ (Set.range ω)ᶜ := by
  rintro ⟨g, hg⟩
  exact hz ⟨g - a, by rw [map_sub, hg]; abel⟩

theorem neg_mem {z : A} (hz : z ∈ (Set.range ω)ᶜ) : -z ∈ (Set.range ω)ᶜ := by
  rintro ⟨g, hg⟩
  exact hz ⟨-g, by rw [map_neg, hg, neg_neg]⟩

theorem zero_notMem : (0 : A) ∉ (Set.range ω)ᶜ := fun h => h ⟨0, map_zero ω⟩

end MathlibExt.RangeComplement
