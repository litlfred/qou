import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import HeckeTemperleyLieb.QIntegerCanonical
import QOU.Core.QStep

/-!
# The muon/electron ratio from a jet-level weight: an upper bound, so CAL-2 is not derived

Thread "Derive the muon mass relation" (2026-11-28). The owner ruled that `q₀` goes back to the
proton pin unless `m_μ/m_e = Vol(4₁)/ℏ_q²` (CAL-2) is proved. This file tests the derivation
route the corpus has: the ring masses of `def:mass-identity` times a jet-level weight.

Inputs, all in a strict ordered commutative ring `F` (§7c, owner ruling 2026-11-27; no `ℝ`, no
measured value). Division is `Ring.inverse`; each statement assumes the units it divides by
(automatic over an ordered field, where every positive element is a unit):
* ring masses (N = 2 reading, #9879/#9881): `m_e = (q²+1)(q⁴+1)/q⁶` (Hopf),
  `m_μ = (q²+1)(q⁸+q⁴−q²+1)/q¹²` (T(2,4));
* level weight (#9945, #9952): an order-`r` scale-free operator at level `n` on mode `k`
  carries `(ℏ_q [k]_u)^(r n)`, `ℏ_q = 1 − q⁻¹`, `u = q⁻¹`, `[k]_u = Σ_{i<k} uⁱ`. The mass is
  taken to carry the inverse (`k ≤ 0` exponent, #9945). Laplacian: `r = 2`.

So the level-`n` candidate is `ρ_{n,k}(q) = R(q) / (ℏ_q [k]_u)^(2n)` with
`R = m_μ/m_e = (q⁸+q⁴−q²+1)/(q⁶(q⁴+1))`.

Results.
* `ringRatio_eq`: `m_μ/m_e = R`.
* `ringRatio_one`: `R(1) = 1`; `qInt_one`: `[k]_1 = k`. So `ℏ_q^(2n) ρ_{n,k}` takes the value
  `1/k^(2n)` at the classical point: the leading pole coefficient is **rational**.
* `ringRatio_le_one`: `R(q) ≤ 1` for `q ≥ 1`, from
  `q⁶(q⁴+1) − (q⁸+q⁴−q²+1) = (q²−1)(q⁸+q⁴+1)`.
* `one_le_qInt`: `[k]_u ≥ 1` for `u ≥ 0`, `k ≥ 1`.
* `level_ratio_le`: **for every `q > 1`, level `n ≥ 0`, mode `k ≥ 1`,
  `ℏ_q^(2n) · ρ_{n,k}(q) ≤ 1`.**
* `level_one_ne_cal2`: hence at level 1, for any `V > 1`, `ρ_{1,k}(q) ≠ V/ℏ_q²` at every `q > 1`
  and every mode `k`. With `V = Vol(4₁) ≈ 2.03 > 1`, CAL-2 is **not** produced by the level-one
  Laplacian weight on the ring masses. It stays a calibration (owner ruling, #9952).

Not derived: the level `n` and mode `k` of the muon, and any extra factor. Higher levels
(`n ≥ 2`) are not excluded by this file; see the audit note for the unscored comparison.
-/

namespace QOU.MassTheory.MuonLevelRatio

open Finset

variable {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]

/-- `ℏ_q = 1 − q⁻¹`. -/
noncomputable def hbarQ (q : F) : F := QOU.Core.QStep.stepBwd (Ring.inverse q)
/-- The q-integer `[k]_u = Σ_{i<k} uⁱ` (same as `LevelWeightOrder.qInt`). -/
def qIntGeo (u : F) (k : ℕ) : F := ∑ i ∈ range k, u ^ i

omit [LinearOrder F] [IsStrictOrderedRing F] in
/-- **Bridge to the canonical geometric bracket (`qou-qint`).** -/
theorem qIntGeo_eq_canonical (u : F) (k : ℕ) :
    qIntGeo u k = QOU.QInteger.qIntGeo u k := rfl

/-- Ring mass of the electron word (Hopf, N = 2 reading). -/
noncomputable def massE (q : F) : F := (q ^ 2 + 1) * (q ^ 4 + 1) * Ring.inverse (q ^ 6)

/-- Ring mass of the muon word `σ₀⁴σ₁⁻¹` (T(2,4), N = 2 reading). -/
noncomputable def massMu (q : F) : F :=
  (q ^ 2 + 1) * (q ^ 8 + q ^ 4 - q ^ 2 + 1) * Ring.inverse (q ^ 12)

/-- The ring ratio `R = (q⁸+q⁴−q²+1)/(q⁶(q⁴+1))`. -/
noncomputable def ringRatio (q : F) : F :=
  (q ^ 8 + q ^ 4 - q ^ 2 + 1) * Ring.inverse (q ^ 6 * (q ^ 4 + 1))

/-- The level-`n`, mode-`k` candidate `ρ_{n,k} = R / (ℏ_q [k]_u)^(2n)`. -/
noncomputable def levelRatio (n k : ℕ) (q : F) : F :=
  ringRatio q * Ring.inverse ((hbarQ q * qIntGeo (Ring.inverse q) k) ^ (2 * n))

/-- In a strict ordered ring the inverse of a positive unit is positive. -/
theorem inverse_pos {x : F} (hx : 0 < x) (hu : IsUnit x) : 0 < Ring.inverse x := by
  have e : x * Ring.inverse x = 1 := Ring.mul_inverse_cancel _ hu
  by_contra hn; push_neg at hn; nlinarith

theorem ringRatio_eq {q : F} (hq : 0 < q) (hu : IsUnit q) (h2 : IsUnit (q ^ 2 + 1))
    (h4 : IsUnit (q ^ 4 + 1)) : massMu q * Ring.inverse (massE q) = ringRatio q := by
  have hq6 : IsUnit (q ^ 6) := hu.pow 6
  have e1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hu
  have e2 : (q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ h2
  have e4 : (q ^ 4 + 1) * Ring.inverse (q ^ 4 + 1) = 1 := Ring.mul_inverse_cancel _ h4
  have e6 : q ^ 6 * Ring.inverse (q ^ 6) = 1 := Ring.mul_inverse_cancel _ hq6
  have e12 : q ^ 12 * Ring.inverse (q ^ 12) = 1 := Ring.mul_inverse_cancel _ (hu.pow 12)
  have eD : (q ^ 6 * (q ^ 4 + 1)) * Ring.inverse (q ^ 6 * (q ^ 4 + 1)) = 1 :=
    Ring.mul_inverse_cancel _ (hq6.mul h4)
  have eP : ((q ^ 2 + 1) * (q ^ 4 + 1)) * Ring.inverse ((q ^ 2 + 1) * (q ^ 4 + 1)) = 1 :=
    Ring.mul_inverse_cancel _ (h2.mul h4)
  have hy : massE q * (q ^ 6 * Ring.inverse ((q ^ 2 + 1) * (q ^ 4 + 1))) = 1 := by
    unfold massE
    linear_combination Ring.inverse ((q ^ 2 + 1) * (q ^ 4 + 1)) * (q ^ 2 + 1) * (q ^ 4 + 1) * e6 +
      eP
  have hinv : Ring.inverse (massE q) = q ^ 6 * Ring.inverse ((q ^ 2 + 1) * (q ^ 4 + 1)) := by
    have := Ring.inverse_mul_cancel_left (massE q)
      (q ^ 6 * Ring.inverse ((q ^ 2 + 1) * (q ^ 4 + 1))) ((h2.mul h4).mul hq6.ringInverse)
    rwa [hy, mul_one] at this
  rw [hinv]
  unfold massMu ringRatio
  · linear_combination ((q^8 + q^4 - q^2
      + 1)*(q^18*Ring.inverse (q ^ 12)*Ring.inverse (q ^ 6 * (q ^ 4 + 1))*Ring.inverse ((q ^ 2
      + 1) * (q ^ 4 + 1)) + q^16*Ring.inverse (q ^ 12)*Ring.inverse (q ^ 6 * (q ^ 4
      + 1))*Ring.inverse ((q ^ 2 + 1) * (q ^ 4 + 1))
      + q^14*Ring.inverse (q ^ 12)*Ring.inverse (q ^ 6 * (q ^ 4 + 1))*Ring.inverse ((q ^ 2
      + 1) * (q ^ 4 + 1)) + q^12*Ring.inverse (q ^ 12)*Ring.inverse (q ^ 6 * (q ^ 4
      + 1))*Ring.inverse ((q ^ 2 + 1) * (q ^ 4
      + 1)) - q^8*Ring.inverse (q ^ 12)*Ring.inverse ((q ^ 2 + 1) * (q ^ 4
      + 1)) - q^6*Ring.inverse (q ^ 12)*Ring.inverse ((q ^ 2 + 1) * (q ^ 4 + 1))
      + Ring.inverse (q ^ 6 * (q ^ 4 + 1)))) * e12 + (-q^12*Ring.inverse (q ^ 12)*(q^8
      + q^4 - q^2 + 1)*(q^8*Ring.inverse (q ^ 12)*Ring.inverse ((q ^ 2 + 1) * (q ^ 4 + 1))
      + q^6*Ring.inverse (q ^ 12)*Ring.inverse ((q ^ 2 + 1) * (q ^ 4 + 1))
      + q^6*Ring.inverse (q ^ 6 * (q ^ 4 + 1))*Ring.inverse ((q ^ 2 + 1) * (q ^ 4 + 1))
      + q^4*Ring.inverse (q ^ 6 * (q ^ 4 + 1))*Ring.inverse ((q ^ 2 + 1) * (q ^ 4 + 1))
      + q^2*Ring.inverse (q ^ 6 * (q ^ 4 + 1))*Ring.inverse ((q ^ 2 + 1) * (q ^ 4 + 1))
      + Ring.inverse (q ^ 6 * (q ^ 4 + 1))*Ring.inverse ((q ^ 2 + 1) * (q ^ 4
      + 1)) - Ring.inverse (q ^ 6 * (q ^ 4 + 1)))) * eD
      + (q^18*Ring.inverse (q ^ 12)*Ring.inverse (q ^ 6 * (q ^ 4 + 1))^2*(q^4 + 1)*(q^8
      + q^4 - q^2 + 1)) * eP

theorem ringRatio_one (h2 : IsUnit (2 : F)) : ringRatio (1 : F) = 1 := by
  unfold ringRatio; norm_num
  exact Ring.mul_inverse_cancel _ h2

omit [LinearOrder F] [IsStrictOrderedRing F] in
theorem qInt_one (k : ℕ) : qIntGeo (1 : F) k = k := by
  simp [qIntGeo]

/-- `R(q) ≤ 1` for `q ≥ 1`. -/
theorem ringRatio_le_one {q : F} (hq : 1 ≤ q) (hD : IsUnit (q ^ 6 * (q ^ 4 + 1))) :
    ringRatio q ≤ 1 := by
  have hq0 : 0 < q := lt_of_lt_of_le one_pos hq
  have hden : 0 < q ^ 6 * (q ^ 4 + 1) := by positivity
  have hi := inverse_pos hden hD
  have e : q ^ 6 * (q ^ 4 + 1) * Ring.inverse (q ^ 6 * (q ^ 4 + 1)) = 1 :=
    Ring.mul_inverse_cancel _ hD
  unfold ringRatio
  have hq2 : 0 ≤ q ^ 2 - 1 := by nlinarith
  have hkey : q ^ 6 * (q ^ 4 + 1) - (q ^ 8 + q ^ 4 - q ^ 2 + 1)
      = (q ^ 2 - 1) * (q ^ 8 + q ^ 4 + 1) := by ring
  have : 0 ≤ (q ^ 2 - 1) * (q ^ 8 + q ^ 4 + 1) := mul_nonneg hq2 (by positivity)
  have hle : (q ^ 8 + q ^ 4 - q ^ 2 + 1) * Ring.inverse (q ^ 6 * (q ^ 4 + 1)) ≤
      q ^ 6 * (q ^ 4 + 1) * Ring.inverse (q ^ 6 * (q ^ 4 + 1)) :=
    mul_le_mul_of_nonneg_right (by linarith) hi.le
  linarith

theorem ringRatio_pos {q : F} (hq : 1 ≤ q) (hD : IsUnit (q ^ 6 * (q ^ 4 + 1))) :
    0 < ringRatio q := by
  have hq0 : 0 < q := lt_of_lt_of_le one_pos hq
  have hi := inverse_pos (by positivity : 0 < q ^ 6 * (q ^ 4 + 1)) hD
  unfold ringRatio
  apply mul_pos _ hi
  nlinarith [pow_pos hq0 2, pow_pos hq0 4, pow_pos hq0 8, one_le_pow₀ (n := 2) hq,
    one_le_pow₀ (n := 4) hq]

/-- `[k]_u ≥ 1` for `u ≥ 0`, `k ≥ 1`. -/
theorem one_le_qInt {u : F} (hu : 0 ≤ u) {k : ℕ} (hk : 1 ≤ k) : 1 ≤ qIntGeo u k := by
  unfold qIntGeo
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hk
  rw [add_comm, sum_range_succ']
  simp only [pow_zero]
  have : 0 ≤ ∑ i ∈ range j, u ^ (i + 1) := sum_nonneg fun i _ => pow_nonneg hu _
  linarith

theorem hbar_pos {q : F} (hq : 1 < q) (hu : IsUnit q) : 0 < hbarQ q := by
  have hi := inverse_pos (lt_trans one_pos hq) hu
  have e : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hu
  have : Ring.inverse q < 1 := by nlinarith
  unfold hbarQ QOU.Core.QStep.stepBwd
  linarith

/-- **Upper bound.** For `q > 1` and mode `k ≥ 1`: `ℏ_q^(2n) · ρ_{n,k}(q) ≤ 1`
(with `q`, `q⁶(q⁴+1)`, `ℏ_q` and `[k]_{q⁻¹}` units). -/
theorem level_ratio_le (n : ℕ) {k : ℕ} (hk : 1 ≤ k) {q : F} (hq : 1 < q) (hu : IsUnit q)
    (hD : IsUnit (q ^ 6 * (q ^ 4 + 1))) (hH : IsUnit (hbarQ q))
    (hKu : IsUnit (qIntGeo (Ring.inverse q) k)) :
    hbarQ q ^ (2 * n) * levelRatio n k q ≤ 1 := by
  have hh := hbar_pos hq hu
  have hui : 0 ≤ Ring.inverse q := (inverse_pos (lt_trans one_pos hq) hu).le
  have hK := one_le_qInt hui hk
  have hKp : 0 < qIntGeo (Ring.inverse q) k := lt_of_lt_of_le one_pos hK
  have hKi := inverse_pos hKp hKu
  have eK : qIntGeo (Ring.inverse q) k * Ring.inverse (qIntGeo (Ring.inverse q) k) = 1 :=
    Ring.mul_inverse_cancel _ hKu
  have eH : hbarQ q * Ring.inverse (hbarQ q) = 1 := Ring.mul_inverse_cancel _ hH
  have hKi1 : Ring.inverse (qIntGeo (Ring.inverse q) k) ≤ 1 := by nlinarith
  have hKn : Ring.inverse (qIntGeo (Ring.inverse q) k) ^ (2 * n) ≤ 1 :=
    pow_le_one₀ hKi.le hKi1
  have hR := ringRatio_le_one hq.le hD
  have hR0 := ringRatio_pos hq.le hD
  unfold levelRatio
  rw [mul_pow, Ring.mul_inverse_rev, ← Ring.inverse_pow, ← Ring.inverse_pow]
  have hx : hbarQ q ^ (2 * n) * (ringRatio q * (Ring.inverse (qIntGeo (Ring.inverse q) k) ^ (2 * n) *
      Ring.inverse (hbarQ q) ^ (2 * n))) =
      ringRatio q * Ring.inverse (qIntGeo (Ring.inverse q) k) ^ (2 * n) := by
    rw [show hbarQ q ^ (2 * n) * (ringRatio q * (Ring.inverse (qIntGeo (Ring.inverse q) k) ^
      (2 * n) * Ring.inverse (hbarQ q) ^ (2 * n))) = ringRatio q * Ring.inverse
      (qIntGeo (Ring.inverse q) k) ^ (2 * n) * (hbarQ q * Ring.inverse (hbarQ q)) ^ (2 * n) by ring,
      eH, one_pow, mul_one]
  rw [hx]
  calc ringRatio q * Ring.inverse (qIntGeo (Ring.inverse q) k) ^ (2 * n)
      ≤ 1 * 1 := mul_le_mul hR hKn (pow_nonneg hKi.le _) zero_le_one
    _ = 1 := one_mul 1

/-- **Level one cannot give CAL-2.** For any `V > 1`, any mode `k ≥ 1` and any `q > 1`,
`ρ_{1,k}(q) ≠ V / ℏ_q²`. (Apply with `V = Vol(4₁)`.) -/
theorem level_one_ne_cal2 {V : F} (hV : 1 < V) {k : ℕ} (hk : 1 ≤ k) {q : F} (hq : 1 < q)
    (hu : IsUnit q) (hD : IsUnit (q ^ 6 * (q ^ 4 + 1))) (hH : IsUnit (hbarQ q))
    (hKu : IsUnit (qIntGeo (Ring.inverse q) k)) :
    levelRatio 1 k q ≠ V * Ring.inverse (hbarQ q ^ 2) := by
  intro h
  have hle := level_ratio_le 1 hk hq hu hD hH hKu
  have e : hbarQ q ^ 2 * Ring.inverse (hbarQ q ^ 2) = 1 := Ring.mul_inverse_cancel _ (hH.pow 2)
  rw [h, show 2 * 1 = 2 from rfl,
    show hbarQ q ^ 2 * (V * Ring.inverse (hbarQ q ^ 2)) =
      V * (hbarQ q ^ 2 * Ring.inverse (hbarQ q ^ 2)) by ring, e, mul_one] at hle
  linarith

/-- The leading coefficient at the classical point: `R(1)/[k]_1^(2n) = 1/k^(2n)`, a rational. -/
theorem leading_coeff (n k : ℕ) (h2 : IsUnit (2 : F)) :
    ringRatio (1 : F) * Ring.inverse (qIntGeo (Ring.inverse (1 : F)) k ^ (2 * n)) =
      1 * Ring.inverse ((k : F) ^ (2 * n)) := by
  rw [Ring.inverse_one, ringRatio_one h2, qInt_one]

end QOU.MassTheory.MuonLevelRatio
