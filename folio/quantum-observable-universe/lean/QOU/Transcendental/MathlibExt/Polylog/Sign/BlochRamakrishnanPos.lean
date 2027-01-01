import QOU.Transcendental.MathlibExt.Polylog.Sign.BlochRamakrishnanInv

/-!
# `Sign`, step 10 of 23: `blochRamakrishnan_pos`

One archimedean step of the sign theorem for polylogarithms; the overview is in `Sign.lean`.

Archimedean step: T2 blochRamakrishnan_pos
-/

namespace Polylog
open Complex

/-- `D_m > 0` on the upper half plane, for `m ≥ 2`. -/
theorem blochRamakrishnan_pos {m : ℕ} (hm : 2 ≤ m) {z : ℂ} (him : 0 < z.im) :
    0 < blochRamakrishnan m z := by
  have key : ∀ w : ℂ, ‖w‖ ≤ 1 → 0 < w.im → 0 < blochRamakrishnan m w := fun w hw h => by
    rw [blochRamakrishnan, if_pos hw]; exact im_ramakrishnanL_pos hm hw h
  rcases le_or_gt ‖z‖ 1 with h | h
  · exact key z h him
  · have hz0 : z ≠ 0 := by rintro rfl; simp at him
    have h1 := key (starRingEnd ℂ z⁻¹) (by
      rw [RCLike.norm_conj, norm_inv]; exact (inv_le_one₀ (by linarith)).mpr h.le) (by
      rw [conj_im, inv_im, neg_div, neg_neg]; exact div_pos him (normSq_pos.mpr hz0))
    rwa [blochRamakrishnan_conj, blochRamakrishnan_inv, neg_neg] at h1

end Polylog
