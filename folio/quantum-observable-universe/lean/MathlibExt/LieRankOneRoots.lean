import Mathlib.Algebra.Lie.Weights.RootSystem
import MathlibExt.CartanCriterion

/-!
# Roots of a rank-one Lie algebra

Let `L` be a finite-dimensional Lie algebra over a field of characteristic zero with
non-degenerate Killing form (by Cartan's criterion, `MathlibExt/CartanCriterion`, any semisimple
one), and `H` a splitting Cartan subalgebra of dimension one. Then the non-zero roots are exactly
`α` and `-α` for one root `α`.

* `eq_or_eq_neg_of_finrank_eq_one`: two non-zero roots are equal or opposite.
* `exists_root_of_finrank_eq_one`: a non-zero root exists.
* `roots_eq_pair_of_finrank_eq_one`: the non-zero roots are `{α, -α}`, with `α ≠ -α`.
* `roots_eq_pair_of_isSemisimple`: the same for a semisimple Lie algebra, through Cartan's
  criterion (`LieAlgebra.CartanCriterion.isKilling_of_isSemisimple`).

This is the Lie-algebra half of "rank one means one fundamental weight": the root system
(`LieAlgebra.IsKilling.rootSystem`) is `A₁`.

Tier: proved.
-/

open Module LieModule

namespace LieAlgebra.IsKilling

variable {K L : Type*} [Field K] [CharZero K] [LieRing L] [LieAlgebra K L]
  [IsKilling K L] [FiniteDimensional K L]
  {H : LieSubalgebra K L} [H.IsCartanSubalgebra] [IsTriangularizable K H L]

/-- **On a one-dimensional Cartan subalgebra, two non-zero roots are equal or opposite.** -/
theorem eq_or_eq_neg_of_finrank_eq_one (hH : finrank K H = 1) {α β : Weight K H L}
    (hα : α.IsNonZero) (hβ : β.IsNonZero) : β = α ∨ β = -α := by
  obtain ⟨h0, hh0, hspan⟩ := finrank_eq_one_iff'.mp hH
  have hlin : ∀ (χ : Weight K H L) (c : K), χ (c • h0) = c * χ h0 := fun χ c => by
    rw [← Weight.toLinear_apply, map_smul, Weight.toLinear_apply, smul_eq_mul]
  have hα0 : α h0 ≠ 0 := by
    intro h
    apply hα
    funext x
    obtain ⟨c, rfl⟩ := hspan x
    rw [hlin, h, mul_zero]
    rfl
  have hk : (β : H → K) = (β h0 / α h0) • (α : H → K) := by
    funext x
    obtain ⟨c, rfl⟩ := hspan x
    simp only [Pi.smul_apply, smul_eq_mul]
    rw [hlin, hlin, show β h0 / α h0 * (c * α h0) = c * β h0 * (α h0 / α h0) by ring,
      div_self hα0, mul_one]
  rcases eq_neg_or_eq_of_eq_smul α β hβ _ hk with h | h
  · exact .inr h
  · exact .inl h

omit [CharZero K] in
/-- **A non-zero root exists** when the Cartan subalgebra is non-zero. -/
theorem exists_root_of_finrank_eq_one (hH : finrank K H = 1) :
    ∃ α : Weight K H L, α.IsNonZero := by
  by_contra h
  push_neg at h
  have hspan := span_weight_isNonZero_eq_top K L H
  have hempty : {α : Weight K H L | α.IsNonZero} = ∅ := by
    ext α
    simp only [Set.mem_setOf_eq, Set.mem_empty_iff_false, iff_false]
    exact fun hne => hne (h α)
  rw [hempty, Set.image_empty, Submodule.span_empty] at hspan
  have : finrank K (Dual K H) = 0 := by
    rw [← finrank_top K (Dual K H), ← hspan, finrank_bot]
  rw [Subspace.dual_finrank_eq, hH] at this
  exact one_ne_zero this

/-- **The roots of a rank-one Lie algebra are `±α`.** -/
theorem roots_eq_pair_of_finrank_eq_one (hH : finrank K H = 1) :
    ∃ α : Weight K H L, α.IsNonZero ∧ α ≠ -α ∧
      ∀ β : Weight K H L, β.IsNonZero → β = α ∨ β = -α := by
  obtain ⟨α, hα⟩ := exists_root_of_finrank_eq_one (L := L) hH
  refine ⟨α, hα, fun h => hα ?_, fun β hβ => eq_or_eq_neg_of_finrank_eq_one hH hα hβ⟩
  ext x
  have := congrArg (fun χ : Weight K H L => χ x) h
  simp only [Weight.coe_neg, Pi.neg_apply] at this
  have h2 : (2 : K) * α x = 0 := by linear_combination this
  simpa using (mul_eq_zero.mp h2).resolve_left two_ne_zero

end LieAlgebra.IsKilling

namespace LieAlgebra

/-- **A semisimple Lie algebra of rank one in characteristic zero has roots `±α`**, for any
splitting Cartan subalgebra of dimension one. -/
theorem roots_eq_pair_of_isSemisimple {K L : Type*} [Field K] [CharZero K] [LieRing L]
    [LieAlgebra K L] [FiniteDimensional K L] [IsSemisimple K L] {H : LieSubalgebra K L}
    [H.IsCartanSubalgebra] [IsTriangularizable K H L] (hH : finrank K H = 1) :
    ∃ α : Weight K H L, α.IsNonZero ∧ ∀ β : Weight K H L, β.IsNonZero →
      (β : H → K) = α ∨ (β : H → K) = -(α : H → K) := by
  haveI := CartanCriterion.isKilling_of_isSemisimple K L
  obtain ⟨α, hα, -, h⟩ := IsKilling.roots_eq_pair_of_finrank_eq_one hH
  refine ⟨α, hα, fun β hβ => ?_⟩
  rcases h β hβ with rfl | rfl
  · exact .inl rfl
  · exact .inr rfl

end LieAlgebra
