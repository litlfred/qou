import QOU.Nuclear.QuartetK4Share

/-!
# The quartet increment is no share of ports: every item in one theorem

`quartet_share_every_item` states together the three items of the page over an ordered ring.
-/

namespace QOU.Nuclear.QuartetK4Share

open Finset

/-- **The quartet increment is no share of ports.** -/
theorem quartet_share_every_item {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] :
    (∀ {V ι : Type*} [Fintype V] [Fintype ι] [DecidableEq V] (owner : ι → V) (s : ι → R),
      (∀ v, ∑ i with owner i = v, s i ≤ 3) → ∑ i, s i ≤ 3 * (Fintype.card V : R)) ∧
    (∀ sb sq : R, 4 * sb = 1 → 12 * sb = 3 ∧
      (2 * sq = 1 → 4 * (9 * sb + 3 * sq) = 15 ∧ 3 < 9 * sb + 3 * sq)) ∧
    (∀ b w : R, 0 < b → w ≤ 1 →
      (∀ s : Fin 12 → R, (∀ i, 0 ≤ s i) → ∑ i, s i ≤ 3 → ∀ sb : R, 4 * sb = 1 →
        ∑ i, (if i.val < 8 then b else w * b) * s i -
          ∑ i : Fin 12, (if i.val < 8 then b else w * b) * sb ≤ (1 - w) * b) ∧
      (∀ g : Fin 4 → R, (∀ i, g i ≤ (1 - w) * b) → ∑ i, g i ≤ 4 * ((1 - w) * b)) ∧
      ∀ w4 : R, 2 * w4 = (4 + 2 * w) * b → 2 < 5 * w → 4 * ((1 - w) * b) < w4) := by
  refine ⟨total_end_share_le, fun sb sq hb => ⟨bulk_production_saturates hb, fun hq =>
      ⟨w4_bulk_end_sum hb hq, not_le.1 (w4_breaks_bulk_budget hb hq)⟩⟩,
    fun b w hb hw => ⟨fun s hs hsum sb hsb => ?_,
      fun g hg => (sum_le_card_nsmul univ g _ fun i _ => hg i).trans_eq (by simp),
      fun w4 h4 h => quartet_reallocation_lt_w4 hb h h4⟩⟩
  have h1 := reallocation_gain_le univ s (fun i : Fin 12 => if i.val < 8 then b else w * b)
    (fun i _ => hs i) (fun i _ => by
      dsimp only
      split_ifs
      · exact le_rfl
      · exact mul_le_of_le_one_left hb.le hw) hb.le hsum
  have h2 : ∑ i : Fin 12, (if i.val < 8 then b else w * b) * sb = (2 + w) * b := by
    rw [← sum_mul]
    have : ∑ i : Fin 12, (if i.val < 8 then b else w * b) = 8 * b + 4 * (w * b) := by
      simp [Fin.sum_univ_succ]; ring
    rw [this]
    linear_combination (2 * b + w * b) * hsb
  rw [h2]
  linarith

end QOU.Nuclear.QuartetK4Share
