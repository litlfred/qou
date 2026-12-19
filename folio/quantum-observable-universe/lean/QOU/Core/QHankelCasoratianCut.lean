/-
Copyright (c) 2026 litlfred. Released under CC BY 4.0.
-/
import QOU.Core.QHankelLatticeDarbouxCut

/-!
# Continuity of `Φ` at `z = 0` on cuts (QHankel cut chain, stage 3d)

Stage 3d of the cut-form rewrite of `QOU.Transcendental.Nuclear.QHankelOrthogonalityAndInversionReal`
(owner card 2026-12-11, "Cut forms, chain by chain"). Over an ordered commutative ring `K`,
positive elements units (`hU`). No `tsum`, no real number.

At the top of the Jackson lattice the second argument `Q^{k+1}` of `Φ` tends to `0`, and the real
proof of `casoratian_top_tendsto_zero` uses `Φ(b, z) → E(b)` there
(`abs_hahnExtonPhi_sub_zero_right_le`). On cuts this is a bound uniform in the stage `n`:

* `phiBox_sub_qExpEulerSum`: `Φ_n(b, z) − E_n(b) = Σ_{1 ≤ j < n} e_j(z) E_n(b Qʲ)`;
* `abs_phiBox_sub_qExpEulerSum_le`: for `|b| ≤ 1` and `2|z| ≤ 1 − Q`,
  `(1 − Q) |Φ_n(b, z) − E_n(b)| ≤ 2 A |z|` at every stage `n ≥ 1`;
* `abs_phiBox_sub_phiBox_le`: `(1 − Q) |Φ_n(b, u) − Φ_n(b, v)| ≤ 2 A (|u| + |v|)`;
* `abs_casoratian_top_le`: with `F(i) = tⁱ Φ_n(a, Q^{i+1})`, `0 ≤ t ≤ 1`, the top Casoratian
  obeys `(1 − Q) |F(i₁+1) F(i₂) − F(i₁) F(i₂+1)| ≤ 4 A³ (Q^{i₁+1} + Q^{i₂+1})` at every stage:
  the powers of `t` cancel, so the bound holds even at `t = 1`. This is the cut form of
  `casoratian_top_tendsto_zero`.

No `sorry`, no axiom, no empirical input.
-/

noncomputable section

namespace QOU.Core.QHankelCasoratianCut

open Finset QOU.Transcendental.Nuclear.QHankelReal QOU.Core.QHankelEulerCut
  QOU.Core.QHankelPhiCut QOU.Core.QHankelLatticeCut QOU.Core.QHankelLatticeBoundsCut

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- The row `j = 0` of `Φ_n(b, z)` is `E_n(b)`. -/
theorem phiBox_sub_qExpEulerSum (Q b z : K) {n : ℕ} (hn : 1 ≤ n) :
    phiBox Q b z n - qExpEulerSum Q b n =
      ∑ j ∈ Ico 1 n, qExpEulerTerm Q z j * qExpEulerSum Q (b * Q ^ j) n := by
  unfold phiBox
  rw [← Finset.sum_range_add_sum_Ico _ hn]
  simp

/-- **Continuity of `Φ` at `z = 0`, uniform in the stage:** for `|b| ≤ 1`, `2|z| ≤ 1 − Q` and
`n ≥ 1`, `(1 − Q) |Φ_n(b, z) − E_n(b)| ≤ 2 A |z|`. -/
theorem abs_phiBox_sub_qExpEulerSum_le {Q A : K} (hU : ∀ x : K, 0 < x → IsUnit x)
    (hQ0 : 0 < Q) (hQ1 : Q < 1)
    (hA : ∀ w : K, |w| ≤ 1 → ∀ m, ∑ k ∈ range m, eAbs Q w k ≤ A) {b z : K} (hb : |b| ≤ 1)
    (hz : 2 * |z| ≤ 1 - Q) {n : ℕ} (hn : 1 ≤ n) :
    (1 - Q) * |phiBox Q b z n - qExpEulerSum Q b n| ≤ 2 * A * |z| := by
  have hA0 : 0 ≤ A := by
    have := hA 0 (by simp) 1
    rw [Finset.sum_range_one] at this
    exact (eAbs_nonneg Q 0 0).trans this
  have hN : 2 * (Q ^ 0 * |z|) ≤ 1 - Q := by simpa using hz
  have ht := sum_Ico_abs_le hU hQ0 hQ1 hN (Nat.zero_le 1) n
  have h1 : (1 - Q) * eAbs Q z 1 = |z| := by
    unfold eAbs
    rw [← abs_of_pos (by linarith : (0 : K) < 1 - Q), ← abs_mul,
      one_sub_mul_qExpEulerTerm_one hU hQ1 z, abs_neg]
  have h1Q : (0 : K) ≤ 1 - Q := by linarith
  have hrow : ∀ j ∈ Ico 1 n,
      |qExpEulerTerm Q z j * qExpEulerSum Q (b * Q ^ j) n| ≤ eAbs Q z j * A := by
    intro j _
    have hbj : |b * Q ^ j| ≤ 1 := by
      rw [abs_mul, abs_of_nonneg (pow_nonneg hQ0.le j)]
      exact mul_le_one₀ hb (pow_nonneg hQ0.le j) (pow_le_one₀ hQ0.le hQ1.le)
    rw [abs_mul]
    exact mul_le_mul_of_nonneg_left (abs_qExpEulerSum_le hA hbj n) (eAbs_nonneg Q z j)
  rw [phiBox_sub_qExpEulerSum Q b z hn]
  calc (1 - Q) * |∑ j ∈ Ico 1 n, qExpEulerTerm Q z j * qExpEulerSum Q (b * Q ^ j) n|
      ≤ (1 - Q) * ∑ j ∈ Ico 1 n, eAbs Q z j * A :=
        mul_le_mul_of_nonneg_left
          ((Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum hrow)) h1Q
    _ = A * ((1 - Q) * ∑ j ∈ Ico 1 n, eAbs Q z j) := by rw [← Finset.sum_mul]; ring
    _ ≤ A * ((1 - Q) * (2 * eAbs Q z 1)) :=
        mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left ht h1Q) hA0
    _ = 2 * A * |z| := by rw [← h1]; ring

/-- Two nearby second arguments: `(1 − Q) |Φ_n(b, u) − Φ_n(b, v)| ≤ 2 A (|u| + |v|)`. -/
theorem abs_phiBox_sub_phiBox_le {Q A : K} (hU : ∀ x : K, 0 < x → IsUnit x)
    (hQ0 : 0 < Q) (hQ1 : Q < 1)
    (hA : ∀ w : K, |w| ≤ 1 → ∀ m, ∑ k ∈ range m, eAbs Q w k ≤ A) {b u v : K} (hb : |b| ≤ 1)
    (hu : 2 * |u| ≤ 1 - Q) (hv : 2 * |v| ≤ 1 - Q) {n : ℕ} (hn : 1 ≤ n) :
    (1 - Q) * |phiBox Q b u n - phiBox Q b v n| ≤ 2 * A * (|u| + |v|) := by
  have h1 := abs_phiBox_sub_qExpEulerSum_le hU hQ0 hQ1 hA hb hu hn
  have h2 := abs_phiBox_sub_qExpEulerSum_le hU hQ0 hQ1 hA hb hv hn
  have h1Q : (0 : K) ≤ 1 - Q := by linarith
  have htri : |phiBox Q b u n - phiBox Q b v n| ≤
      |phiBox Q b u n - qExpEulerSum Q b n| + |phiBox Q b v n - qExpEulerSum Q b n| := by
    rw [show phiBox Q b u n - phiBox Q b v n = (phiBox Q b u n - qExpEulerSum Q b n) -
      (phiBox Q b v n - qExpEulerSum Q b n) by ring]
    exact abs_sub _ _
  nlinarith [mul_le_mul_of_nonneg_left htri h1Q]

/-- **The top Casoratian on cuts, uniform in the stage.** With `F(i) = tⁱ Φ_n(a, Q^{i+1})`,
`0 ≤ t ≤ 1`, `|a| ≤ 1` and both positions past the point where `2 Q^{i+1} ≤ 1 − Q`,
`(1 − Q) |F(i₁+1) F(i₂) − F(i₁) F(i₂+1)| ≤ 4 A³ (Q^{i₁+1} + Q^{i₂+1})` at every stage `n ≥ 1`. -/
theorem abs_casoratian_top_le {Q A a t : K} (hU : ∀ x : K, 0 < x → IsUnit x)
    (hQ0 : 0 < Q) (hQ1 : Q < 1)
    (hA : ∀ w : K, |w| ≤ 1 → ∀ m, ∑ k ∈ range m, eAbs Q w k ≤ A) (ha : |a| ≤ 1)
    (ht0 : 0 ≤ t) (ht1 : t ≤ 1) {i₁ i₂ : ℕ} (h₁ : 2 * Q ^ (i₁ + 1) ≤ 1 - Q)
    (h₂ : 2 * Q ^ (i₂ + 1) ≤ 1 - Q) {n : ℕ} (hn : 1 ≤ n) :
    (1 - Q) * |t ^ (i₁ + 1) * phiBox Q a (Q ^ (i₁ + 1 + 1)) n *
        (t ^ i₂ * phiBox Q a (Q ^ (i₂ + 1)) n) -
      t ^ i₁ * phiBox Q a (Q ^ (i₁ + 1)) n *
        (t ^ (i₂ + 1) * phiBox Q a (Q ^ (i₂ + 1 + 1)) n)| ≤
      4 * A ^ 3 * (Q ^ (i₁ + 1) + Q ^ (i₂ + 1)) := by
  have hA0 : 0 ≤ A := by
    have := hA 0 (by simp) 1
    rw [Finset.sum_range_one] at this
    exact (eAbs_nonneg Q 0 0).trans this
  have h1Q : (0 : K) ≤ 1 - Q := by linarith
  set z₁ := Q ^ (i₁ + 1)
  set z₂ := Q ^ (i₂ + 1)
  have hz₁ : 0 < z₁ := pow_pos hQ0 _
  have hz₂ : 0 < z₂ := pow_pos hQ0 _
  have hz₁Q : Q ^ (i₁ + 1 + 1) = z₁ * Q := pow_succ Q (i₁ + 1)
  have hz₂Q : Q ^ (i₂ + 1 + 1) = z₂ * Q := pow_succ Q (i₂ + 1)
  have hzQ₁ : z₁ * Q ≤ z₁ := mul_le_of_le_one_right hz₁.le hQ1.le
  have hzQ₂ : z₂ * Q ≤ z₂ := mul_le_of_le_one_right hz₂.le hQ1.le
  have hzq₁0 : 0 < z₁ * Q := mul_pos hz₁ hQ0
  have hzq₂0 : 0 < z₂ * Q := mul_pos hz₂ hQ0
  have hl1 : |z₁| ≤ 1 := by rw [abs_of_pos hz₁]; exact pow_le_one₀ hQ0.le hQ1.le
  have hl2 : |z₂| ≤ 1 := by rw [abs_of_pos hz₂]; exact pow_le_one₀ hQ0.le hQ1.le
  have hl1Q : |z₁ * Q| ≤ 1 := by rw [abs_of_pos hzq₁0]; linarith [abs_of_pos hz₁ ▸ hl1]
  have hl2Q : |z₂ * Q| ≤ 1 := by rw [abs_of_pos hzq₂0]; linarith [abs_of_pos hz₂ ▸ hl2]
  have hP₁Q := abs_phiBox_le hQ0 hQ1 hA ha hl1Q n
  have hP₂Q := abs_phiBox_le hQ0 hQ1 hA ha hl2Q n
  have hd₁ := abs_phiBox_sub_phiBox_le hU hQ0 hQ1 hA ha (u := z₁ * Q) (v := z₁)
    (by rw [abs_of_pos hzq₁0]; linarith) (by rw [abs_of_pos hz₁]; linarith) hn
  have hd₂ := abs_phiBox_sub_phiBox_le hU hQ0 hQ1 hA ha (u := z₂) (v := z₂ * Q)
    (by rw [abs_of_pos hz₂]; linarith) (by rw [abs_of_pos hzq₂0]; linarith) hn
  rw [abs_of_pos hzq₁0, abs_of_pos hz₁] at hd₁
  rw [abs_of_pos hzq₂0, abs_of_pos hz₂] at hd₂
  rw [hz₁Q, hz₂Q]
  set T := t ^ i₁ * t ^ i₂ with hT
  have hT0 : 0 ≤ T := by positivity
  have hT1 : T ≤ 1 := mul_le_one₀ (pow_le_one₀ ht0 ht1) (pow_nonneg ht0 _) (pow_le_one₀ ht0 ht1)
  have htT : t * T ≤ 1 := mul_le_one₀ ht1 hT0 hT1
  set Φ₁ := phiBox Q a z₁ n
  set Φ₁' := phiBox Q a (z₁ * Q) n
  set Φ₂ := phiBox Q a z₂ n
  set Φ₂' := phiBox Q a (z₂ * Q) n
  have hX : t ^ (i₁ + 1) * Φ₁' * (t ^ i₂ * Φ₂) - t ^ i₁ * Φ₁ * (t ^ (i₂ + 1) * Φ₂') =
      (t * T) * (Φ₁' * (Φ₂ - Φ₂') + Φ₂' * (Φ₁' - Φ₁)) := by
    rw [hT]; ring
  rw [hX, abs_mul, abs_of_nonneg (by positivity : 0 ≤ t * T)]
  have hAA : 0 ≤ A * A := mul_nonneg hA0 hA0
  have hY : (1 - Q) * |Φ₁' * (Φ₂ - Φ₂') + Φ₂' * (Φ₁' - Φ₁)| ≤
      A * A * (2 * A * (z₂ + z₂ * Q)) + A * A * (2 * A * (z₁ * Q + z₁)) := by
    have e1 : (1 - Q) * |Φ₁' * (Φ₂ - Φ₂')| ≤ A * A * (2 * A * (z₂ + z₂ * Q)) := by
      rw [abs_mul, show (1 - Q) * (|Φ₁'| * |Φ₂ - Φ₂'|) = |Φ₁'| * ((1 - Q) * |Φ₂ - Φ₂'|) by ring]
      exact mul_le_mul hP₁Q hd₂ (by positivity) hAA
    have e2 : (1 - Q) * |Φ₂' * (Φ₁' - Φ₁)| ≤ A * A * (2 * A * (z₁ * Q + z₁)) := by
      rw [abs_mul, show (1 - Q) * (|Φ₂'| * |Φ₁' - Φ₁|) = |Φ₂'| * ((1 - Q) * |Φ₁' - Φ₁|) by ring]
      exact mul_le_mul hP₂Q hd₁ (by positivity) hAA
    have hs := mul_le_mul_of_nonneg_left (abs_add_le (Φ₁' * (Φ₂ - Φ₂')) (Φ₂' * (Φ₁' - Φ₁))) h1Q
    rw [mul_add] at hs
    linarith
  have hY0 : 0 ≤ (1 - Q) * |Φ₁' * (Φ₂ - Φ₂') + Φ₂' * (Φ₁' - Φ₁)| := by positivity
  have hfin : A * A * (2 * A * (z₂ + z₂ * Q)) + A * A * (2 * A * (z₁ * Q + z₁)) ≤
      4 * A ^ 3 * (z₁ + z₂) := by
    have hA3 : 0 ≤ 2 * A ^ 3 := by positivity
    have e : A * A * (2 * A * (z₂ + z₂ * Q)) + A * A * (2 * A * (z₁ * Q + z₁)) =
        2 * A ^ 3 * ((z₂ + z₂ * Q) + (z₁ * Q + z₁)) := by ring
    rw [e]
    calc 2 * A ^ 3 * ((z₂ + z₂ * Q) + (z₁ * Q + z₁)) ≤ 2 * A ^ 3 * (2 * z₁ + 2 * z₂) :=
          mul_le_mul_of_nonneg_left (by linarith) hA3
      _ = 4 * A ^ 3 * (z₁ + z₂) := by ring
  calc (1 - Q) * ((t * T) * |Φ₁' * (Φ₂ - Φ₂') + Φ₂' * (Φ₁' - Φ₁)|)
      = (t * T) * ((1 - Q) * |Φ₁' * (Φ₂ - Φ₂') + Φ₂' * (Φ₁' - Φ₁)|) := by ring
    _ ≤ 1 * ((1 - Q) * |Φ₁' * (Φ₂ - Φ₂') + Φ₂' * (Φ₁' - Φ₁)|) :=
        mul_le_mul_of_nonneg_right htT hY0
    _ ≤ 4 * A ^ 3 * (z₁ + z₂) := by rw [one_mul]; exact hY.trans hfin

end QOU.Core.QHankelCasoratianCut
