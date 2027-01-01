import Mathlib.Algebra.Order.BigOperators.Group.List
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.Linarith

/-!
# The per-braid tower formula is not the mass

`conj:per-braid-mass-tower` writes the mass of a word as
`𝔪(W) = |tr W| − (Σ_{ξ ∈ level 1} φ(|tr ξ|) + z² Σ_{ξ ∈ level 2} φ(|tr ξ|))` with
`φ(x) = −Li₂^q(−x)`. By `def:mass-identity` the mass is the closed trace, so the formula can
only hold if the tower sum is `0`. On main, `NegLi2qPositive.neg_Li2q_neg_pos` proves
`φ(x) > 0` for `0 < x < max q q⁻¹`. The lemmas below take that positivity as a hypothesis on an
arbitrary `φ` over any ordered commutative ring, so they apply to it without importing the library module.

* `tower_pos`: if every entry of the two levels has `φ ≥ 0` and one level-1 entry has `φ > 0`,
  the tower sum is positive. The hypotheses `h1`, `h2` assume every other tower term is `≥ 0`;
  for `φ = −Li₂^q(−·)` this holds on `[0, max q q⁻¹)` (`neg_Li2q_neg_pos` and `φ 0 = 0`), so the
  lemma applies to a word only when all its level traces lie in that range, and at least one level-1
  trace is non-zero (a non-empty tower).
* `not_mass_of_pos_entry`: then `|tr W| − tower ≠ |tr W|`, so the formula contradicts
  `𝔪(W) = |tr W|`.

No `sorry`.
-/

namespace QOU.MassTheory.PerBraidMassTowerNotMass

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

theorem tower_pos (φ : R → R) (z : R) (l1 l2 : List R)
    (h1 : ∀ x ∈ l1, 0 ≤ φ x) (h2 : ∀ x ∈ l2, 0 ≤ φ x)
    {x₀ : R} (hx₀ : x₀ ∈ l1) (hpos : 0 < φ x₀) :
    0 < (l1.map φ).sum + z ^ 2 * (l2.map φ).sum := by
  have hnn : ∀ y ∈ l1.map φ, 0 ≤ y := by
    intro y hy
    obtain ⟨x, hx, rfl⟩ := List.mem_map.1 hy
    exact h1 x hx
  have hs1 : 0 < (l1.map φ).sum :=
    lt_of_lt_of_le hpos (List.single_le_sum hnn _ (List.mem_map.2 ⟨x₀, hx₀, rfl⟩))
  have hs2 : 0 ≤ (l2.map φ).sum := by
    apply List.sum_nonneg
    intro y hy
    obtain ⟨x, hx, rfl⟩ := List.mem_map.1 hy
    exact h2 x hx
  have : 0 ≤ z ^ 2 * (l2.map φ).sum := mul_nonneg (sq_nonneg z) hs2
  linarith

theorem not_mass_of_pos_entry (φ : R → R) (z t : R) (l1 l2 : List R)
    (h1 : ∀ x ∈ l1, 0 ≤ φ x) (h2 : ∀ x ∈ l2, 0 ≤ φ x)
    {x₀ : R} (hx₀ : x₀ ∈ l1) (hpos : 0 < φ x₀) :
    |t| - ((l1.map φ).sum + z ^ 2 * (l2.map φ).sum) ≠ |t| := by
  have := tower_pos φ z l1 l2 h1 h2 hx₀ hpos
  intro h
  linarith

end QOU.MassTheory.PerBraidMassTowerNotMass
