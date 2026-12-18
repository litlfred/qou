/-
Copyright (c) 2026 litlfred. Released under CC BY 4.0.
-/
import QOU.Core.QHankelEulerCut
import QOU.Core.QHankelSeriesCut

/-!
# Uniform positivity on cuts: `(Q; Q)_n` and Euler's `E(Q)` (QHankel cut chain, stage 3a)

Stage 3a of the cut-form rewrite of `QOU.Transcendental.Nuclear.QHankelOrthogonalityAndInversionReal`
(owner card 2026-12-11, "Cut forms, chain by chain"). The lattice states divide by Euler's
`E(Q)`, so the cut chain needs `(Q; Q)_n` and the partial sums `E_n(Q)` bounded away from `0`,
uniformly in `n`. This is the cut form of the real theorem
`qExpEuler_self_pos_and_qPoch_lower_bound`. Over an ordered commutative ring `K` with
`[Archimedean K]`, positive elements units (`hU`) where an inverse is read.

* `qPoch_antitone`: `(Q; Q)_n` decreases in `n`.
* `qPoch_tail_lower`, `one_sub_mul_geom_tail_le`: past `r` the product loses at most the
  geometric tail `Σ Q^{r+k+1}`, and `(1 − Q)` times that tail is at most `Q^{r+1}`.
* `qPoch_uniform_lower`: some `c > 0` has `c ≤ 2 (Q; Q)_n` for every `n`.
* `qExpEulerSum_sub_one_le`: for `2|w| ≤ 1 − Q` and `m ≥ 1`, `(1 − Q) |E_m(w) − 1| ≤ 2|w|`.
* `qExpEulerSum_iter_stage`: the iterated stage identity
  `E_n(w) − (w; Q)_r E_n(Q^r w)` is a finite sum of single Euler terms.
* `qExpEulerSum_self_eventually_pos`: some `c > 0` has `c ≤ 4 E_n(Q)` for all large `n`.

No `sorry`, no axiom, no empirical input.
-/

noncomputable section

namespace QOU.Core.QHankelLatticeCut

open Finset QOU.Transcendental.Nuclear.QHankelReal QOU.Core.QHankelEulerCut
  QOU.Core.QHankelSeriesCut

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- `(Q; Q)_n` decreases in `n`. -/
theorem qPoch_antitone {Q : K} (hQ0 : 0 < Q) (hQ1 : Q < 1) {n m : ℕ} (h : n ≤ m) :
    qPoch Q Q m ≤ qPoch Q Q n := by
  induction m, h using Nat.le_induction with
  | base => exact le_rfl
  | succ m _ ih =>
    rw [qPoch_succ]
    have hp := (qPoch_self_bounds hQ0 hQ1 m).2.1
    have : 0 ≤ Q * Q ^ m := by positivity
    nlinarith

/-- Past `r`, the product loses at most the geometric tail:
`(Q;Q)_r (1 − Σ_{k<d} Q^{r+k+1}) ≤ (Q;Q)_{r+d}`. -/
theorem qPoch_tail_lower {Q : K} (hQ0 : 0 < Q) (hQ1 : Q < 1) (r d : ℕ) :
    qPoch Q Q r * (1 - ∑ k ∈ range d, Q ^ (r + k + 1)) ≤ qPoch Q Q (r + d) := by
  induction d with
  | zero => simp
  | succ d ih =>
    rw [← add_assoc, qPoch_succ, Finset.sum_range_succ]
    have hp := (qPoch_self_bounds hQ0 hQ1 r).2.1
    have hS : 0 ≤ ∑ k ∈ range d, Q ^ (r + k + 1) :=
      Finset.sum_nonneg (fun k _ => (pow_pos hQ0 _).le)
    have ha : Q * Q ^ (r + d) = Q ^ (r + d + 1) := by ring
    have ha0 : 0 ≤ Q ^ (r + d + 1) := (pow_pos hQ0 _).le
    have ha1 : Q ^ (r + d + 1) ≤ 1 := pow_le_one₀ hQ0.le hQ1.le
    rw [ha]
    have h1 : qPoch Q Q r * (1 - ∑ k ∈ range d, Q ^ (r + k + 1)) * (1 - Q ^ (r + d + 1)) ≤
        qPoch Q Q (r + d) * (1 - Q ^ (r + d + 1)) :=
      mul_le_mul_of_nonneg_right ih (by linarith)
    nlinarith [mul_nonneg (mul_nonneg hp.le hS) ha0]

/-- The geometric tail: `(1 − Q) Σ_{k<d} Q^{r+k+1} ≤ Q^{r+1}`. -/
theorem one_sub_mul_geom_tail_le {Q : K} (hQ0 : 0 < Q) (hQ1 : Q < 1) (r d : ℕ) :
    (1 - Q) * ∑ k ∈ range d, Q ^ (r + k + 1) ≤ Q ^ (r + 1) := by
  have hg := geom_sum_mul Q d
  have hsum : ∑ k ∈ range d, Q ^ (r + k + 1) = Q ^ (r + 1) * ∑ k ∈ range d, Q ^ k := by
    rw [Finset.mul_sum]; exact Finset.sum_congr rfl (fun k _ => by ring)
  rw [hsum]
  have : (1 - Q) * (Q ^ (r + 1) * ∑ k ∈ range d, Q ^ k) = Q ^ (r + 1) * (1 - Q ^ d) := by
    linear_combination (-(Q ^ (r + 1))) * hg
  rw [this]
  have := pow_nonneg hQ0.le d
  have := pow_pos hQ0 (r + 1)
  nlinarith

/-- **`(Q; Q)_n` is bounded away from `0`, uniformly in `n`:** some `c > 0` has
`c ≤ 2 (Q; Q)_n` for every `n`. -/
theorem qPoch_uniform_lower [Archimedean K] {Q : K} (hQ0 : 0 < Q) (hQ1 : Q < 1) :
    ∃ c : K, 0 < c ∧ ∀ n, c ≤ 2 * qPoch Q Q n := by
  obtain ⟨r, hr⟩ := exists_pow_mul_le hQ0 hQ1 (2 * Q) (by linarith : (0 : K) < 1 - Q)
  have hPr := (qPoch_self_bounds hQ0 hQ1 r).2.1
  refine ⟨qPoch Q Q r, hPr, fun n => ?_⟩
  rcases le_total n r with hnr | hrn
  · have := qPoch_antitone hQ0 hQ1 hnr
    have := (qPoch_self_bounds hQ0 hQ1 n).2.1
    linarith
  · obtain ⟨d, rfl⟩ : ∃ d, n = r + d := ⟨n - r, by omega⟩
    have ht := qPoch_tail_lower hQ0 hQ1 r d
    have hg := one_sub_mul_geom_tail_le hQ0 hQ1 r d
    set S := ∑ k ∈ range d, Q ^ (r + k + 1)
    have hQr : 2 * Q ^ (r + 1) ≤ 1 - Q := by
      have : Q ^ r * (2 * Q) = 2 * Q ^ (r + 1) := by ring
      linarith
    have h1Q : 0 < 1 - Q := by linarith
    have hS2 : 2 * S ≤ 1 := by
      have : (1 - Q) * (2 * S) ≤ (1 - Q) * 1 := by linarith
      exact le_of_mul_le_mul_left this h1Q
    nlinarith

/-- Scaling the argument by `|c| ≤ 1` shrinks every absolute Euler term. -/
theorem eAbs_mul_le' {Q c : K} (hc : |c| ≤ 1) (w : K) (k : ℕ) :
    eAbs Q (c * w) k ≤ eAbs Q w k := by
  unfold eAbs qExpEulerTerm
  rw [show (-1 : K) ^ k * Q ^ (k * (k - 1) / 2) * (c * w) ^ k * Ring.inverse (qPoch Q Q k) =
      c ^ k * ((-1 : K) ^ k * Q ^ (k * (k - 1) / 2) * w ^ k * Ring.inverse (qPoch Q Q k)) by
    rw [mul_pow]; ring, abs_mul, abs_pow]
  exact mul_le_of_le_one_left (abs_nonneg _) (pow_le_one₀ (abs_nonneg c) hc)

/-- The first Euler term, cleared: `(1 − Q) e_1(w) = −w`. -/
theorem one_sub_mul_qExpEulerTerm_one {Q : K} (hU : ∀ x : K, 0 < x → IsUnit x) (hQ1 : Q < 1)
    (w : K) : (1 - Q) * qExpEulerTerm Q w 1 = -w := by
  have e := Ring.mul_inverse_cancel _ (hU (1 - Q) (by linarith))
  unfold qExpEulerTerm
  simp only [qPoch, Finset.prod_range_one, pow_zero, mul_one, pow_one, Nat.zero_div, Nat.sub_self,
    Nat.one_mul]
  linear_combination (-w) * e

/-- **Near `0`, every partial sum is close to `1`:** `2|w| ≤ 1 − Q` and `1 ≤ m` give
`(1 − Q) |E_m(w) − 1| ≤ 2 |w|`. -/
theorem qExpEulerSum_sub_one_le {Q : K} (hU : ∀ x : K, 0 < x → IsUnit x) (hQ0 : 0 < Q)
    (hQ1 : Q < 1) {w : K} (hw : 2 * |w| ≤ 1 - Q) {m : ℕ} (hm : 1 ≤ m) :
    (1 - Q) * |qExpEulerSum Q w m - 1| ≤ 2 * |w| := by
  have hN : 2 * (Q ^ 0 * |w|) ≤ 1 - Q := by simpa using hw
  have ht := sum_Ico_abs_le hU hQ0 hQ1 hN (Nat.zero_le 1) m
  have hsplit : qExpEulerSum Q w m - 1 = ∑ k ∈ Ico 1 m, qExpEulerTerm Q w k := by
    unfold qExpEulerSum
    rw [← Finset.sum_range_add_sum_Ico _ hm]
    simp
  have h1 : (1 - Q) * eAbs Q w 1 = |w| := by
    unfold eAbs
    rw [← abs_of_pos (by linarith : (0 : K) < 1 - Q), ← abs_mul,
      one_sub_mul_qExpEulerTerm_one hU hQ1 w, abs_neg]
  have h1Q : (0 : K) ≤ 1 - Q := by linarith
  rw [hsplit]
  calc (1 - Q) * |∑ k ∈ Ico 1 m, qExpEulerTerm Q w k|
      ≤ (1 - Q) * ∑ k ∈ Ico 1 m, eAbs Q w k :=
        mul_le_mul_of_nonneg_left (Finset.abs_sum_le_sum_abs _ _) h1Q
    _ ≤ (1 - Q) * (2 * eAbs Q w 1) := mul_le_mul_of_nonneg_left ht h1Q
    _ = 2 * |w| := by rw [← h1]; ring

/-- **The iterated stage identity:**
`E_{n+1}(w) − (w; Q)_r E_{n+1}(Q^r w) = Σ_{s<r} (w; Q)_s Qˢ w · e_n(Q^{s+1} w)`. -/
theorem qExpEulerSum_iter_stage {Q : K} (hU : ∀ x : K, 0 < x → IsUnit x) (hQ0 : 0 < Q)
    (hQ1 : Q < 1) (w : K) (n r : ℕ) :
    qExpEulerSum Q w (n + 1) - qPoch w Q r * qExpEulerSum Q (Q ^ r * w) (n + 1) =
      ∑ s ∈ range r, qPoch w Q s * (Q ^ s * w) * qExpEulerTerm Q (Q ^ (s + 1) * w) n := by
  induction r with
  | zero => simp
  | succ r ih =>
    have hfe := qExpEulerSum_stage_fe hU hQ0 hQ1 (Q ^ r * w) n
    rw [show Q * (Q ^ r * w) = Q ^ (r + 1) * w by ring] at hfe
    rw [Finset.sum_range_succ, qPoch_succ]
    linear_combination ih + qPoch w Q r * hfe

/-- **`E_n(Q)` is eventually bounded away from `0`:** some `c > 0` and `M` have
`c ≤ 4 E_n(Q)` for every `n ≥ M`. -/
theorem qExpEulerSum_self_eventually_pos [Archimedean K] {Q : K}
    (hU : ∀ x : K, 0 < x → IsUnit x) (hQ0 : 0 < Q) (hQ1 : Q < 1) :
    ∃ c : K, 0 < c ∧ ∃ M, ∀ n, M ≤ n → c ≤ 4 * qExpEulerSum Q Q n := by
  obtain ⟨r, hr⟩ := exists_pow_mul_le hQ0 hQ1 (4 * Q) (by linarith : (0 : K) < 1 - Q)
  have hPr := (qPoch_self_bounds hQ0 hQ1 r).2.1
  have hC : (0 : K) < 4 * (r : K) + 1 := by positivity
  have hCu := hU _ hC
  have eC := Ring.mul_inverse_cancel _ hCu
  have hε : 0 < qPoch Q Q r * Ring.inverse (4 * (r : K) + 1) :=
    mul_pos hPr (QOU.Core.RingInverse.inverse_pos_of_pos hC hCu)
  obtain ⟨N, hN⟩ := exists_halving_index hQ0 hQ1 Q
  obtain ⟨M, -, hM⟩ := abs_qExpEulerTerm_small hU hQ0 hQ1 hN hε
  refine ⟨qPoch Q Q r, hPr, M + 1, fun n hn => ?_⟩
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  have hsmall := hM m (by omega)
  -- the far factor `E(Q^{r+1})` is at least `1/2`
  have hw : 2 * |Q ^ r * Q| ≤ 1 - Q := by
    rw [abs_of_pos (by positivity)]
    have : Q ^ r * Q ≤ Q ^ r * (4 * Q) := by nlinarith [pow_pos hQ0 r]
    nlinarith [pow_pos hQ0 r]
  have hfar := qExpEulerSum_sub_one_le hU hQ0 hQ1 hw (m := m + 1) (by omega)
  have hfar' : 1 ≤ 2 * qExpEulerSum Q (Q ^ r * Q) (m + 1) := by
    have h4 : 4 * |Q ^ r * Q| ≤ 1 - Q := by
      rw [abs_of_pos (by positivity)]; nlinarith [pow_pos hQ0 r]
    have h1Q : (0 : K) < 1 - Q := by linarith
    have hab : (1 - Q) * (2 * |qExpEulerSum Q (Q ^ r * Q) (m + 1) - 1|) ≤ (1 - Q) * 1 := by
      nlinarith
    have := le_of_mul_le_mul_left hab h1Q
    have := neg_abs_le (qExpEulerSum Q (Q ^ r * Q) (m + 1) - 1)
    linarith
  -- the near error is at most `r |e_m(Q)|`
  have hiter := qExpEulerSum_iter_stage hU hQ0 hQ1 Q m r
  have herr : |∑ s ∈ range r, qPoch Q Q s * (Q ^ s * Q) * qExpEulerTerm Q (Q ^ (s + 1) * Q) m| ≤
      r * eAbs Q Q m := by
    calc _ ≤ ∑ s ∈ range r, |qPoch Q Q s * (Q ^ s * Q) * qExpEulerTerm Q (Q ^ (s + 1) * Q) m| :=
          Finset.abs_sum_le_sum_abs _ _
      _ ≤ ∑ s ∈ range r, eAbs Q Q m := by
          refine Finset.sum_le_sum (fun s _ => ?_)
          obtain ⟨hp0, hp1⟩ := (qPoch_self_bounds hQ0 hQ1 s).2
          have hq1 : Q ^ s * Q ≤ 1 := by
            rw [← pow_succ]; exact pow_le_one₀ hQ0.le hQ1.le
          have hq0 : 0 ≤ Q ^ s * Q := by positivity
          have hsc : |Q ^ (s + 1)| ≤ 1 := by
            rw [abs_of_pos (pow_pos hQ0 _)]; exact pow_le_one₀ hQ0.le hQ1.le
          have he := eAbs_mul_le' (Q := Q) hsc Q m
          rw [abs_mul, abs_mul, abs_of_pos hp0, abs_of_nonneg hq0]
          change qPoch Q Q s * (Q ^ s * Q) * eAbs Q (Q ^ (s + 1) * Q) m ≤ _
          have := eAbs_nonneg Q (Q ^ (s + 1) * Q) m
          calc qPoch Q Q s * (Q ^ s * Q) * eAbs Q (Q ^ (s + 1) * Q) m
              ≤ 1 * 1 * eAbs Q Q m := by
                apply mul_le_mul (mul_le_mul hp1 hq1 hq0 zero_le_one) he this (by norm_num)
            _ = eAbs Q Q m := by ring
      _ = r * eAbs Q Q m := by rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]
  have hEm := eAbs_nonneg Q Q m
  have hr0 : (0 : K) ≤ r := Nat.cast_nonneg r
  have hrs : (4 * (r : K) + 1) * eAbs Q Q m ≤ qPoch Q Q r := by
    calc (4 * (r : K) + 1) * eAbs Q Q m ≤ (4 * (r : K) + 1) * (qPoch Q Q r * Ring.inverse (4 * (r : K) + 1)) :=
          mul_le_mul_of_nonneg_left hsmall hC.le
      _ = qPoch Q Q r := by linear_combination qPoch Q Q r * eC
  have hlow := neg_abs_le
    (∑ s ∈ range r, qPoch Q Q s * (Q ^ s * Q) * qExpEulerTerm Q (Q ^ (s + 1) * Q) m)
  rw [← hiter] at hlow herr
  have hPE : qPoch Q Q r ≤ 2 * (qPoch Q Q r * qExpEulerSum Q (Q ^ r * Q) (m + 1)) := by
    nlinarith
  nlinarith

end QOU.Core.QHankelLatticeCut
