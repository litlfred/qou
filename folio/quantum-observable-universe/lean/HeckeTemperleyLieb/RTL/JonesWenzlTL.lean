/-
R-TL step (5), binding: the Jones–Wenzl idempotents on (𝕜²)^{⊗(m+3)}, for the corpus TL generators.

The corpus proves the TL relations for the cup–cap operators
`HeckeTemperleyLieb.FramedTangleRT.temperleyLiebOp 𝕜 A m i` on `TensorSpace 𝕜 2 (m + 2)`, for all m:
`temperleyLiebOp_sq`, `_adjacent_right`, `_adjacent_left` and `_commute`, with loop value
`kauffmanLoop 𝕜 A = −(A² + A⁻²)`. F20 checked the gauge: with A² = q this is the library ρ's
U = cupX·capE, with loop −(q + q⁻¹). This is Kauffman's sign; the vacuum loop `d = q + q⁻¹` is
its negative, the loop of the sign-twisted cup (`TLRectFibre.loop_val_twisted`, `TLRectFibre.tl_sign_twist`).

Here (sorry-free, standard axioms):
* `eTL A m k`: generator k ∈ {1, …, m + 2} is `temperleyLiebOp 𝕜 A (m + 1) ⟨k − 1, _⟩`; outside that
  range it is 0 and is never used.
* `tlRel_TL`: `TLRelUpTo (kauffmanLoop 𝕜 A) (eTL A m) (m + 2)`.
* `jw_TL`: every JW fact for p_1, …, p_{m+3} on all m + 3 strands, given Δⱼ ≠ 0 (j ≤ m + 2).
* `jw_TL_real`: over ℝ with A² = q > 1, no hypothesis is needed.
-/
import HeckeTemperleyLieb.RTL.JonesWenzl
import HeckeTemperleyLieb.FramedTangleAndReshetikhinTuraevFunctor

namespace RTL

namespace JW

open HeckeTemperleyLieb.FramedTangleRT HeckeTemperleyLieb.HeckeBraidedMonoidalCategory

variable {𝕜 : Type*} [CommRing 𝕜] (A : 𝕜ˣ) (m : ℕ)

/-- The corpus TL generators e 1, …, e (m + 2) on (𝕜²)^{⊗(m+3)}; 0 outside that range. -/
noncomputable def eTL (k : ℕ) : Module.End 𝕜 (TensorSpace 𝕜 2 (m + 1 + 2)) :=
  if h : 1 ≤ k ∧ k ≤ m + 2 then temperleyLiebOp 𝕜 A (m + 1) ⟨k - 1, by omega⟩ else 0

theorem eTL_succ (j : ℕ) (hj : j ≤ m + 1) :
    eTL A m (j + 1) = temperleyLiebOp 𝕜 A (m + 1) ⟨j, by omega⟩ := by
  unfold eTL
  rw [dif_pos ⟨by omega, by omega⟩]
  congr 1

/-- The corpus generators satisfy the finite TL relations. -/
theorem tlRel_TL : TLRelUpTo (kauffmanLoop 𝕜 A) (eTL A m) (m + 2) where
  sq i h1 h2 := by
    obtain ⟨j, rfl⟩ : ∃ j, i = j + 1 := ⟨i - 1, by omega⟩
    rw [eTL_succ A m j (by omega)]
    exact temperleyLiebOp_sq 𝕜 A (m + 1) _
  up i h1 h2 := by
    obtain ⟨j, rfl⟩ : ∃ j, i = j + 1 := ⟨i - 1, by omega⟩
    rw [eTL_succ A m j (by omega), eTL_succ A m (j + 1) (by omega)]
    exact temperleyLiebOp_adjacent_right 𝕜 A m ⟨j, by omega⟩
  down i h1 h2 := by
    obtain ⟨j, rfl⟩ : ∃ j, i = j + 1 := ⟨i - 1, by omega⟩
    rw [eTL_succ A m j (by omega), eTL_succ A m (j + 1) (by omega)]
    exact temperleyLiebOp_adjacent_left 𝕜 A m ⟨j, by omega⟩
  far i l h1 h2 h3 := by
    obtain ⟨j, rfl⟩ : ∃ j, i = j + 1 := ⟨i - 1, by omega⟩
    obtain ⟨t, rfl⟩ : ∃ t, l = t + 1 := ⟨l - 1, by omega⟩
    rw [eTL_succ A m j (by omega), eTL_succ A m t (by omega)]
    exact temperleyLiebOp_commute 𝕜 A ⟨j, by omega⟩ ⟨t, by omega⟩ (by simp; omega)

/-- **Jones–Wenzl on (𝕜²)^{⊗(m+3)}** for the corpus generators, given Δⱼ a unit for j ≤ m + 2. -/
theorem jw_TL (hΔ : ∀ j ≤ m + 2, IsUnit (Δ (kauffmanLoop 𝕜 A) j)) :
    (∀ k ≤ m + 2, JWCore (kauffmanLoop 𝕜 A) (eTL A m) k) ∧
      (∀ k, k + 1 ≤ m + 2 → JWSand (kauffmanLoop 𝕜 A) (eTL A m) k) :=
  jw (tlRel_TL A m) hΔ

/-- Over ℝ with A² = q: the Kauffman loop is −(q + q⁻¹), the negative of the vacuum loop
`d = q + q⁻¹` (`TLRectFibre.loop_val_twisted`). -/
theorem kauffmanLoop_eq (A : ℝˣ) : kauffmanLoop ℝ A =
    -(((A : ℝ) ^ 2) + ((A : ℝ) ^ 2)⁻¹) := by
  simp [kauffmanLoop, aVal, aInv, inv_pow]

/-- **Jones–Wenzl at real q = A² > 1, all strands, no hypothesis.** -/
theorem jw_TL_real (A : ℝˣ) (m : ℕ) (hq : 1 < (A : ℝ) ^ 2) :
    (∀ k ≤ m + 2, JWCore (kauffmanLoop ℝ A) (eTL A m) k) ∧
      (∀ k, k + 1 ≤ m + 2 → JWSand (kauffmanLoop ℝ A) (eTL A m) k) :=
  jw_TL A m fun j _ => by
    rw [kauffmanLoop_eq]
    exact (Δ_ne_zero_of_one_lt _ hq j).isUnit

end JW

end RTL
