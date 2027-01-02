import QOU.Nuclear.BondLetterPositiveBasisNoGo
import QOU.Nuclear.NPSplittingSignOrientation

/-!
# The sign of the nucleon split is the choice of labels: every item in one theorem

`nucleon_split_sign_every_item` states together: the split `m_udd - m_uud` is `c t (w_d - w_u)`; the
exchange of the labels changes its sign and keeps the two sums over charge states; for `t > 0` the
split is positive exactly when the down label is on the line with weight `q`; and for the trace
`t = 1 + tr V³` of the nucleon word on the sector, `t > 0` for `1 < q ≤ 23/20`.
-/

namespace QOU.Nuclear.NPSplittingSign

open QOU.Nuclear.BondLetterPositiveBasisNoGo (V trace_V_cube)

/-- **The sign of the split is the choice of labels.** The label `o = false` puts the down quark on
the line where `K = q`. -/
theorem nucleon_split_sign_every_item {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (u : Rˣ) (hu : 1 < (u : R)) :
    ((∀ o, (wUp u o = u ∧ wDown u o = (u⁻¹ : Rˣ)) ↔ o = true) ∧
      ∀ o, (wUp u o = (u⁻¹ : Rˣ) ∧ wDown u o = u) ↔ o = false) ∧
    (∀ (c t : R) (o : Bool),
      c * (wUp u o * wDown u o ^ 2) * t - c * (wUp u o ^ 2 * wDown u o) * t =
        c * t * (wDown u o - wUp u o) ∧
      c * (wUp u (!o) * wDown u (!o) ^ 2) * t - c * (wUp u (!o) ^ 2 * wDown u (!o)) * t =
        -(c * (wUp u o * wDown u o ^ 2) * t - c * (wUp u o ^ 2 * wDown u o) * t) ∧
      wUp u (!o) + wDown u (!o) = wUp u o + wDown u o ∧
      wUp u (!o) ^ 3 + wUp u (!o) ^ 2 * wDown u (!o) + wUp u (!o) * wDown u (!o) ^ 2 +
          wDown u (!o) ^ 3 =
        wUp u o ^ 3 + wUp u o ^ 2 * wDown u o + wUp u o * wDown u o ^ 2 + wDown u o ^ 3) ∧
    (∀ (c t : R) (o : Bool), 0 < c → 0 < t →
      (c * (wUp u o ^ 2 * wDown u o) * t < c * (wUp u o * wDown u o ^ 2) * t ↔ o = false)) ∧
    (20 * (u : R) ≤ 23 → 0 < 1 + ((V (u : R) (u⁻¹ : Rˣ)) ^ 3).trace) := by
  have hq : (u : R) * (u⁻¹ : Rˣ) = 1 := u.mul_inv
  have hlt := (inv_lt_one_lt u hu).1
  have hne : (u : R) ≠ (u⁻¹ : Rˣ) := (hlt.trans hu).ne'
  have hd : ∀ o, wUp u o * wDown u o = 1 := wUp_mul_wDown u
  have hs : ∀ (c t : R) (o : Bool),
      c * (wUp u o * wDown u o ^ 2) * t - c * (wUp u o ^ 2 * wDown u o) * t =
        c * t * (wDown u o - wUp u o) := fun c t o => by
    linear_combination c * t * (wDown u o - wUp u o) * hd o
  refine ⟨⟨fun o => ?_, fun o => ?_⟩, fun c t o => ⟨hs c t o, ?_, ?_, ?_⟩, fun c t o hc ht => ?_,
    fun h => trace_pos_of_polyP hu h ?_⟩
  · cases o <;> simp [wUp, wDown, hne, hne.symm]
  · cases o <;> simp [wUp, wDown, hne, hne.symm]
  · rw [hs, hs, wUp_not, wDown_not]; ring
  · rw [wUp_not, wDown_not]; ring
  · rw [wUp_not, wDown_not]; ring
  · rw [← sub_pos, hs, mul_pos_iff_of_pos_left (mul_pos hc ht), sub_pos]
    cases o
    · simpa [wUp, wDown] using hlt.trans hu
    · simpa [wUp, wDown] using (hlt.trans hu).le
  · rw [trace_V_cube _ _ hq, polyP]
    have h2 : (u : R) ^ 2 * ((u⁻¹ : Rˣ) : R) ^ 2 = 1 := by rw [← mul_pow, hq, one_pow]
    have e : (u : R) ^ 2 * (1 + ((u : R) - (u⁻¹ : Rˣ)) ^ 2) = (u : R) ^ 4 - (u : R) ^ 2 + 1 := by
      linear_combination (-2 * (u : R) ^ 2) * hq + h2
    linear_combination (3 * (u : R) ^ 4 - (((u : R) ^ 2 * (1 + ((u : R) - (u⁻¹ : Rˣ)) ^ 2)) ^ 2 +
      ((u : R) ^ 2 * (1 + ((u : R) - (u⁻¹ : Rˣ)) ^ 2)) * ((u : R) ^ 4 - (u : R) ^ 2 + 1) +
      ((u : R) ^ 4 - (u : R) ^ 2 + 1) ^ 2)) * e

end QOU.Nuclear.NPSplittingSign
