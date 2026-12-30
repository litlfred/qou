import QOU.GaussManin.HeckeBurauCusp

/-!
# The Hecke form of the Burau representation at `q² = -1`: every item in one theorem

`hecke_burau_every_item` states the entries of the two operators, the braid relation and the Hecke
quadratic relation for every `q`, and the value at `q² = -1`, where each operator is `q` times an
integral unipotent one whose entries are given.
-/

namespace QOU.GaussManin.HeckeBurauCusp

variable {K : Type*} [CommRing K]

/-- **The Hecke form of the Burau representation.** -/
theorem hecke_burau_every_item (q : K) :
    ((b0 q 0 0 = -Ring.inverse q ∧ b0 q 0 1 = q ∧ b0 q 1 0 = 0 ∧ b0 q 1 1 = q) ∧
      (b1 q 0 0 = q ∧ b1 q 0 1 = 0 ∧ b1 q 1 0 = Ring.inverse q ∧ b1 q 1 1 = -Ring.inverse q)) ∧
    b0 q * b1 q * b0 q = b1 q * b0 q * b1 q ∧
    (b0 q - q • 1) * (b0 q + Ring.inverse q • 1) = 0 ∧
    (b1 q - q • 1) * (b1 q + Ring.inverse q • 1) = 0 ∧
    (q ^ 2 = -1 →
      (b0 q 0 0 = q * 1 ∧ b0 q 0 1 = q * 1 ∧ b0 q 1 0 = q * 0 ∧ b0 q 1 1 = q * 1) ∧
      (b1 q 0 0 = q * 1 ∧ b1 q 0 1 = q * 0 ∧ b1 q 1 0 = q * -1 ∧ b1 q 1 1 = q * 1) ∧
      b0 q = q • burauK 0 ∧ b1 q = q • burauK 1) := by
  refine ⟨⟨⟨rfl, rfl, rfl, rfl⟩, rfl, rfl, rfl, rfl⟩, b_braid q, b0_hecke q, b1_hecke q,
    fun h => ⟨?_, ?_, b0_at_cusp q h, b1_at_cusp q h⟩⟩
  all_goals
    simp [b0, b1, inv_of_sq_eq_neg_one q h]

end QOU.GaussManin.HeckeBurauCusp
