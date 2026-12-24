import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.GroupTheory.Subgroup.Center
import Mathlib.Tactic

/-!
# The weak vertex word and the two-photon word are different up to a central factor

Ref: [leitner2026] `def:beta-decay-skein`, `def:breit-wheeler-pair-production`.

The definition of beta decay inserts `(σ₁σ₂)⁵`. The selection among two-photon words gives `(σ₁σ₂⁻¹)³`.
Here `G` is any group with elements `a`, `b` that maps to `SL₂(ℤ)` by
`a ↦ (1 1; 0 1)`, `b ↦ (1 0; −1 1)`. The braid group on three strands is one.

* `braid_rel`: these two matrices satisfy the braid relation.
* `not_conj_central`: `(ab⁻¹)³` is not `c · g (ab)⁵ g⁻¹`, for every central `c` and every `g`.

The reason: `(ab)³` goes to `−1`, so a cube of `(ab)⁵` is central in the image, whereas `(ab⁻¹)⁹` does
not commute with `a`. A full twist is central, so adding full twists cannot turn one word into the other.

The same map to `SL₂(ℤ)` is used in `QOU/Observations/BraidNielsenThurston.lean` for the type of a braid.

Not claimed: anything on a trace or on one matrix element, which can agree for different braids.
-/

namespace QOU.SchurWeyl.WeakVertexNotBorromean

open Matrix

/-- The image of the first crossing. -/
def s₁ : SpecialLinearGroup (Fin 2) ℤ := ⟨!![1, 1; 0, 1], by decide⟩

/-- The image of the second crossing. -/
def s₂ : SpecialLinearGroup (Fin 2) ℤ := ⟨!![1, 0; -1, 1], by decide⟩

theorem braid_rel : s₁ * s₂ * s₁ = s₂ * s₁ * s₂ := by
  apply Subtype.ext
  simp only [s₁, s₂, SpecialLinearGroup.coe_mul]
  decide

theorem cube_eq : (s₁ * s₂) ^ 3 = -1 := by
  apply Subtype.ext
  simp only [s₁, s₂, SpecialLinearGroup.coe_pow, SpecialLinearGroup.coe_mul, SpecialLinearGroup.coe_neg,
    SpecialLinearGroup.coe_one]
  decide

/-- **The two words are not conjugate, even up to a central factor.** -/
theorem not_conj_central {G : Type*} [Group G] (f : G →* SpecialLinearGroup (Fin 2) ℤ) {a b : G}
    (ha : f a = s₁) (hb : f b = s₂) {c : G} (hc : c ∈ Subgroup.center G) (g : G) :
    (a * b⁻¹) ^ 3 ≠ c * (g * (a * b) ^ 5 * g⁻¹) := by
  intro h
  have hca : f c * s₁ = s₁ * f c := by
    rw [← ha, ← map_mul, ← map_mul, Subgroup.mem_center_iff.mp hc a]
  have hcg : Commute c (g * (a * b) ^ 5 * g⁻¹) := (Subgroup.mem_center_iff.mp hc _).symm
  have h15 : (s₁ * s₂) ^ 15 = -1 := by
    rw [show 15 = 3 * 5 from rfl, pow_mul, cube_eq]
    exact Odd.neg_one_pow (by decide)
  have h9 : (s₁ * s₂⁻¹) ^ 9 = f c ^ 3 * -1 := by
    have h1 := congrArg (fun x => f (x ^ 3)) h
    simp only [hcg.mul_pow, conj_pow, ← pow_mul] at h1
    simpa [map_mul, map_pow, ha, hb, h15] using h1
  have hcomm : (s₁ * s₂⁻¹) ^ 9 * s₁ = s₁ * (s₁ * s₂⁻¹) ^ 9 := by
    rw [h9]
    have h3 : Commute (f c ^ 3) s₁ := Commute.pow_left hca 3
    simpa using h3.eq
  have hm := congrArg Subtype.val hcomm
  simp only [s₁, s₂, SpecialLinearGroup.coe_pow, SpecialLinearGroup.coe_mul, SpecialLinearGroup.coe_inv,
    adjugate_fin_two_of] at hm
  revert hm
  decide

end QOU.SchurWeyl.WeakVertexNotBorromean
