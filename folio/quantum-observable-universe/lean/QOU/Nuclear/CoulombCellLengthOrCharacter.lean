import Mathlib.Algebra.Group.Hom.Defs
import Mathlib.Algebra.Group.Units.Hom
import Mathlib.Algebra.Group.Commute.Basic

/-!
# The Coulomb cell: a character gives the pair vertex size 1

`prop:coulomb-cell-mirror-fork` (`CoulombCellMirrorInvariance`) shows two step weights: the mirror
rule gives the vertex `σ₀σ₁⁻¹` the size `q²`, the cancel rule gives `1`. This file says which kind of
size each is. A size that multiplies along composition and is a function of the braid is a
character `G →* M`. The braid relation makes every character agree on the two generators
(`char_eq_of_braid`), so every character gives the vertex the size `1` (`vertex_char_one`), and a
character that is mirror-blind has `size² = 1` (`mirror_char_sq_one`). The value `q²` therefore needs
a size that counts crossings (a length), which is not a function of the braid as a morphism of words:
`σσ⁻¹` and the empty word are the same braid with counts `2` and `0` (`crossing_count_not_braid`).
Nothing in the model says which kind of size the Coulomb cell is, so the choice is free.
The value `c = q₀²` is the owner's constant and is unchanged.

Any group `G`, any commutative monoid or group for the sizes; no fractions, no measured value.
-/

namespace QOU.Nuclear.CoulombCellLengthOrCharacter

section Character

variable {G M : Type*} [Group G] [CommGroup M]

/-- The braid relation forces any character to agree on the two generators. -/
theorem char_eq_of_braid (φ : G →* M) {σ τ : G} (hb : σ * τ * σ = τ * σ * τ) : φ σ = φ τ := by
  have h := congrArg φ hb
  simp only [map_mul] at h
  have h' : φ σ * (φ σ * φ τ) = φ τ * (φ σ * φ τ) := by
    calc φ σ * (φ σ * φ τ) = φ σ * φ τ * φ σ := by rw [mul_comm (φ σ) (φ σ * φ τ)]
      _ = φ τ * φ σ * φ τ := h
      _ = φ τ * (φ σ * φ τ) := by rw [mul_assoc]
  exact mul_right_cancel h'

/-- So every character gives the vertex `σ τ⁻¹` the size `1`, with no assumption on the sizes. -/
theorem vertex_char_one (φ : G →* M) {σ τ : G} (hb : σ * τ * σ = τ * σ * τ) :
    φ (σ * τ⁻¹) = 1 := by
  rw [map_mul, map_inv, char_eq_of_braid φ hb, mul_inv_cancel]

/-- A character that gives a crossing and its inverse the same size has that size squaring to `1`. -/
theorem mirror_char_sq_one (φ : G →* M) {σ : G} (h : φ σ⁻¹ = φ σ) : φ σ ^ 2 = 1 := by
  rw [map_inv] at h
  rw [sq]
  calc φ σ * φ σ = φ σ * (φ σ)⁻¹ := by rw [h]
    _ = 1 := mul_inv_cancel _

/-- The crossing count of a word is not a function of the braid: `σ σ⁻¹` and the empty word
give the same braid and counts `2` and `0`. -/
theorem crossing_count_not_braid {σ : G} :
    σ * σ⁻¹ = (1 : G) ∧ ([σ, σ⁻¹].length ≠ ([] : List G).length) :=
  ⟨mul_inv_cancel σ, by simp⟩

end Character

/-!
# A size that is a function of the braid gives the pair vertex size 1

Let a size be multiplicative on composition and a function of the braid itself (a morphism of the braid
group), with value `q` on each positive generator. Then `σᵢ σᵢ₊₁⁻¹` has size `1`. So the Coulomb cell
`c = q²` cannot be such a size: it needs the size to count the crossings of the diagram, which the mirror
rule does (`CoulombCellMirrorInvariance.vertex_of_mirror`) and which is not a function of the braid.
-/

section Units

variable {G R : Type*} [Group G] [CommMonoid R]

/-- Any multiplicative size on a group takes the value `1` on `σ τ⁻¹` when `σ` and `τ` have the same size. -/
theorem vertex_size_one (φ : G →* Rˣ) {σ τ : G} {q : Rˣ} (hσ : φ σ = q) (hτ : φ τ = q) :
    φ (σ * τ⁻¹) = 1 := by
  rw [map_mul, map_inv, hσ, hτ, mul_inv_cancel]

/-- So a multiplicative size on the group with `φ (σ τ⁻¹) = q²` forces `q² = 1`. -/
theorem sq_eq_one_of_vertex_sq (φ : G →* Rˣ) {σ τ : G} {q : Rˣ} (hσ : φ σ = q) (hτ : φ τ = q)
    (hv : φ (σ * τ⁻¹) = q ^ 2) : q ^ 2 = 1 := by
  rw [← hv, vertex_size_one φ hσ hτ]

end Units

end QOU.Nuclear.CoulombCellLengthOrCharacter
