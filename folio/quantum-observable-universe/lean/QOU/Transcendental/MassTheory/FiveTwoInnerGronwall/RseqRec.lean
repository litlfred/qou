import QOU.Transcendental.MassTheory.FiveTwoInnerGronwall.NormPPoch

/-!
# `FiveTwoInnerGronwall`, step 7 of 11: `Rseq_rec`

Split from `QOU.Transcendental.MassTheory.FiveTwoInnerGronwall` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoInnerGronwall.lean`.

Archimedean step: T1 Rseq_rec
-/

namespace QOU.Knot.FiveTwoHorn
open Real QOU.Archimedean QOU.Knot.FigureEightVolume

noncomputable def Rseq (N i : ℕ) : ℂ := innerF N ((zetaN N)⁻¹ ^ i) * pPoch N i

theorem Rseq_rec {N m : ℕ} (hN : N ≠ 0) :
    (1 + pN N ^ (m + 2)) * (Rseq N (m + 2) - Rseq N (m + 1))
      = (1 - pN N ^ (m + 1)) * (Rseq N (m + 1) - Rseq N m)
        + (pN N ^ (m + 1) - pN N ^ (m + 2)) * Rseq N (m + 1)
        - pPoch N (m + 1) / (N : ℂ) ^ 2 := by
  have hz : zetaN N ≠ 0 := Complex.exp_ne_zero _
  set y := (zetaN N)⁻¹ ^ (m + 2) with hy
  have hyN : y ^ N = 1 := by
    rw [hy, ← pow_mul, mul_comm, pow_mul, inv_pow, zetaN_pow_N hN, inv_one, one_pow]
  have hrec := innerF_rec hN hyN
  have e1 : zetaN N * y = (zetaN N)⁻¹ ^ (m + 1) := by rw [hy, pow_succ]; field_simp
  have e2 : zetaN N ^ 2 * y = (zetaN N)⁻¹ ^ m := by
    rw [hy, show m + 2 = m + 2 by rfl, inv_pow, inv_pow, pow_add]; field_simp
  rw [e1, e2] at hrec
  have ey : 1 - y = (1 - pN N ^ (m + 2)) * (1 + pN N ^ (m + 2)) := by
    rw [hy, ← pN_sq, ← pow_mul]; ring
  rw [ey] at hrec
  unfold Rseq
  have hp1 : pPoch N (m + 1 + 1) = pPoch N (m + 1) * (1 - pN N ^ (m + 1 + 1)) :=
    QOU.Core.geomPoch_sub_succ (pN N) (m + 1)
  have hp0 : pPoch N (m + 1) = pPoch N m * (1 - pN N ^ (m + 1)) :=
    QOU.Core.geomPoch_sub_succ (pN N) m
  rw [show m + 2 = m + 1 + 1 by ring, hp1, hp0]
  rw [show m + 1 + 1 = m + 2 by ring]
  linear_combination (pPoch N m * (1 - pN N ^ (m + 1))) * hrec

end QOU.Knot.FiveTwoHorn
