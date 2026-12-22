/-
Copyright (c) 2026 litlfred. Released under CC BY 4.0.
-/
import QOU.Core.QHankelWindowCut
import QOU.Core.QHankelCasoratianCut
import QOU.Core.QHankelLatticeBottomCut

/-!
# q-Hankel orthogonality on cuts (QHankel cut chain, stage 4b)

Stage 4b of the cut-form rewrite of `QOU.Transcendental.Nuclear.QHankelOrthogonalityAndInversionReal`
(owner card 2026-12-11, "Cut forms, chain by chain"). Over an ordered commutative ring `K` with
`[Archimedean K]`, positive elements units (`hU`). No `tsum`, no real number.

The real file proves `Σ_{k ∈ ℤ} Q^k G(k + r) G(k + s) = 0` for `r ≠ s` by taking the symmetric
window `[−M, M)`, writing the window sum as a difference of two Casoratians
(`qhankel_window`), and sending both to `0`. On cuts the three steps read:

* `latticeBox_natCast`, `latticeBox_negSucc`: the lattice boxes at `k = j ≥ 0` and at
  `k = −(j + 1)` in the forms of stages 3d and 3e.
* `top_casoratian_small`: past some window width, the top Casoratian is below any `η > 0` at
  every stage `n ≥ 1` (stage 3d's `abs_casoratian_top_le`).
* `bottom_casoratian_small`: past some window width, the bottom Casoratian is eventually below
  any `η > 0` (stage 3e's `bottom_state_bound` and `casoratian_of_state_bounds`).
* `latticeBox_orthogonality_cut`: for all dilates `r, s` and every `ε > 0`, past some window
  width, eventually in the stage,
  `|(Q^s − Q^r) Σ_{i<2M} Q^{−M+i} G(−M+i+r) G(−M+i+s)| ≤ ε`.
  This is the cut form of `qhankel_orthogonality_int`; when `r ≠ s` the factor `Q^s − Q^r` is
  a nonzero element of `K`, and `latticeBox_orthogonality_cut'` drops it.

No `sorry`, no axiom, no empirical input.
-/

noncomputable section

namespace QOU.Core.QHankelOrthogonalityCut

open Finset QOU.Transcendental.Nuclear.QHankelReal QOU.Core.QHankelEulerCut
  QOU.Core.QHankelPhiCut QOU.Core.QHankelSeriesCut QOU.Core.QHankelLatticeCut
  QOU.Core.QHankelLatticeBoundsCut QOU.Core.QHankelLatticeDarbouxCut
  QOU.Core.QHankelCasoratianCut QOU.Core.QHankelLatticeBottomCut QOU.Core.QHankelWindowCut
  QOU.Nuclear.QHankel

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-! ## Lattice boxes at the two ends -/

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- The lattice box at `k = j ≥ 0`. -/
theorem latticeBox_natCast (p t : Kˣ) (j n : ℕ) :
    latticeBox p t (j : ℤ) n =
      (t : K) ^ j * phiBox ((p : K) ^ 2) ((p : K) ^ 2 * (t : K) ^ 2) (((p : K) ^ 2) ^ (j + 1)) n := by
  unfold latticeBox
  rw [show (j : ℤ) + 1 = ((j + 1 : ℕ) : ℤ) by push_cast; ring, zpow_natCast, zpow_natCast,
    Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val]

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- The lattice box at `k = −(j + 1)`, with `σ = t⁻¹`. -/
theorem latticeBox_negSucc (p t : Kˣ) (j n : ℕ) :
    latticeBox p t (-((j : ℤ) + 1)) n =
      (((t⁻¹ : Kˣ) : K)) ^ (j + 1) *
        phiBox ((p : K) ^ 2) ((p : K) ^ 2 * (t : K) ^ 2) (Ring.inverse ((p : K) ^ 2) ^ j) n := by
  unfold latticeBox
  have e1 : t ^ (-((j : ℤ) + 1)) = t⁻¹ ^ (j + 1) := by
    rw [show -((j : ℤ) + 1) = -((j + 1 : ℕ) : ℤ) by push_cast; ring, zpow_neg, zpow_natCast,
      inv_pow]
  have e2 : (p ^ 2) ^ (-((j : ℤ) + 1) + 1) = (p ^ 2)⁻¹ ^ j := by
    rw [show -((j : ℤ) + 1) + 1 = -((j : ℕ) : ℤ) by ring, zpow_neg, zpow_natCast, inv_pow]
  have e3 : Ring.inverse ((p : K) ^ 2) = (((p ^ 2)⁻¹ : Kˣ) : K) := by
    rw [← Units.val_pow_eq_pow_val, Ring.inverse_unit]
  rw [e1, e2, e3, Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val]

/-! ## Small powers -/

/-- Past some index every `Q^j B` is below `c`. -/
theorem exists_pow_mul_le_forall [Archimedean K] {Q : K} (hQ0 : 0 < Q) (hQ1 : Q < 1) {B : K}
    (hB : 0 ≤ B) {c : K} (hc : 0 < c) : ∃ J : ℕ, ∀ j, J ≤ j → Q ^ j * B ≤ c := by
  obtain ⟨J, hJ⟩ := exists_pow_mul_le hQ0 hQ1 B hc
  exact ⟨J, fun j hj => (mul_le_mul_of_nonneg_right
    (pow_le_pow_of_le_one hQ0.le hQ1.le hj) hB).trans hJ⟩

/-! ## The top Casoratian -/

/-- **The top Casoratian is small on cuts.** Past some window width `M`, at every stage
`n ≥ 1`, the Casoratian of the dilates `r, s` at `M − 1` is below `η`. -/
theorem top_casoratian_small [Archimedean K] (hU : ∀ x : K, 0 < x → IsUnit x)
    {p : Kˣ} (hp0 : 0 < (p : K)) (hp1 : (p : K) < 1) {t : Kˣ} (ht0 : 0 < (t : K))
    (ht1 : (t : K) ≤ 1) (r s : ℤ) {η : K} (hη : 0 < η) :
    ∃ M₀ : ℕ, ∀ M : ℕ, M₀ ≤ M → ∀ n : ℕ, 1 ≤ n →
      |casoratian (fun k => latticeBox p t (k + r) n) (fun k => latticeBox p t (k + s) n)
        ((M : ℤ) - 1)| ≤ η := by
  set Q := (p : K) ^ 2 with hQ
  have hQ0 : 0 < Q := by positivity
  have hQ1 : Q < 1 := by nlinarith
  have hd : 0 < 1 - Q := by linarith
  obtain ⟨A, hA0, hA⟩ := exists_uniform_sum_bound hU hQ0 hQ1
  have ha : |Q * (t : K) ^ 2| ≤ 1 := by
    rw [abs_of_pos (by positivity)]
    have : (t : K) ^ 2 ≤ 1 := pow_le_one₀ ht0.le ht1
    nlinarith
  obtain ⟨J₁, hJ₁⟩ := exists_pow_mul_le_forall hQ0 hQ1 (B := 2) zero_le_two hd
  obtain ⟨J₂, hJ₂⟩ := exists_pow_mul_le_forall hQ0 hQ1 (B := 8 * A ^ 3) (by positivity)
    (mul_pos hd hη)
  refine ⟨J₁ + J₂ + r.natAbs + s.natAbs + 1, fun M hM n hn => ?_⟩
  set i₁ := ((M : ℤ) - 1 + r).toNat with hi₁
  set i₂ := ((M : ℤ) - 1 + s).toNat with hi₂
  have h₁ : 2 * Q ^ (i₁ + 1) ≤ 1 - Q := by
    have := hJ₁ (i₁ + 1) (by omega); linarith
  have h₂ : 2 * Q ^ (i₂ + 1) ≤ 1 - Q := by
    have := hJ₁ (i₂ + 1) (by omega); linarith
  have hb := abs_casoratian_top_le hU hQ0 hQ1 hA ha ht0.le ht1 h₁ h₂ hn
  have e₁ : (M : ℤ) - 1 + 1 + r = ((i₁ + 1 : ℕ) : ℤ) := by push_cast; omega
  have e₂ : (M : ℤ) - 1 + s = ((i₂ : ℕ) : ℤ) := by omega
  have e₃ : (M : ℤ) - 1 + r = ((i₁ : ℕ) : ℤ) := by omega
  have e₄ : (M : ℤ) - 1 + 1 + s = ((i₂ + 1 : ℕ) : ℤ) := by push_cast; omega
  have hcas : casoratian (fun k => latticeBox p t (k + r) n) (fun k => latticeBox p t (k + s) n)
      ((M : ℤ) - 1) =
      (t : K) ^ (i₁ + 1) * phiBox Q (Q * (t : K) ^ 2) (Q ^ (i₁ + 1 + 1)) n *
          ((t : K) ^ i₂ * phiBox Q (Q * (t : K) ^ 2) (Q ^ (i₂ + 1)) n) -
        (t : K) ^ i₁ * phiBox Q (Q * (t : K) ^ 2) (Q ^ (i₁ + 1)) n *
          ((t : K) ^ (i₂ + 1) * phiBox Q (Q * (t : K) ^ 2) (Q ^ (i₂ + 1 + 1)) n) := by
    simp only [casoratian]
    rw [e₁, e₂, e₃, e₄, latticeBox_natCast, latticeBox_natCast, latticeBox_natCast,
      latticeBox_natCast]
  have hsmall : Q ^ (i₁ + 1) * (8 * A ^ 3) ≤ (1 - Q) * η ∧
      Q ^ (i₂ + 1) * (8 * A ^ 3) ≤ (1 - Q) * η :=
    ⟨hJ₂ _ (by omega), hJ₂ _ (by omega)⟩
  rw [hcas]
  refine le_of_mul_le_mul_left ?_ hd
  calc (1 - Q) * |_| ≤ 4 * A ^ 3 * (Q ^ (i₁ + 1) + Q ^ (i₂ + 1)) := hb
    _ ≤ (1 - Q) * η := by nlinarith [hsmall.1, hsmall.2]

/-! ## The bottom Casoratian -/

/-- **The bottom Casoratian is small on cuts.** Past some window width `M`, eventually in the
stage, the Casoratian of the dilates `r, s` at `−M − 1` is below `η`. -/
theorem bottom_casoratian_small [Archimedean K] (hU : ∀ x : K, 0 < x → IsUnit x)
    {p : Kˣ} (hp0 : 0 < (p : K)) (hp1 : (p : K) < 1) {t : Kˣ} (ht0 : 0 < (t : K))
    (ht1 : (t : K) ≤ 1) (r s : ℤ) {η : K} (hη : 0 < η) :
    ∃ M₀ : ℕ, ∀ M : ℕ, M₀ ≤ M → ∃ n₀ : ℕ, ∀ n : ℕ, n₀ ≤ n →
      |casoratian (fun k => latticeBox p t (k + r) n) (fun k => latticeBox p t (k + s) n)
        (-(M : ℤ) - 1)| ≤ η := by
  set Q := (p : K) ^ 2 with hQ
  have hQ0 : 0 < Q := by positivity
  have hQ1 : Q < 1 := by nlinarith
  have hd1 : 0 < 1 - Q := by linarith
  obtain ⟨A, hA0, hA⟩ := exists_uniform_sum_bound hU hQ0 hQ1
  obtain ⟨c, hc0, hc⟩ := qPoch_uniform_lower hQ0 hQ1
  set d := c * (1 - Q) with hd
  have hd0 : 0 < d := mul_pos hc0 hd1
  have hστ : ((t⁻¹ : Kˣ) : K) * (t : K) = 1 := by rw [← Units.val_mul, inv_mul_cancel, Units.val_one]
  -- the tolerance: `ζ = min 1 (d² η)`, `η' = ζ / 4`, every state below `γ = 2 η'`
  set ζ := min 1 (d ^ 2 * η) with hζ
  have hζ0 : 0 < ζ := lt_min one_pos (by positivity)
  have h4 := hU 4 (by norm_num)
  have e4 := Ring.mul_inverse_cancel (4 : K) h4
  set η' := ζ * Ring.inverse 4 with hη'
  have hη'0 : 0 < η' := mul_pos hζ0 (QOU.Core.RingInverse.inverse_pos_of_pos (by norm_num) h4)
  have h4η' : 4 * η' = ζ := by rw [hη']; linear_combination ζ * e4
  obtain ⟨J, hJ⟩ := exists_pow_mul_le_forall hQ0 hQ1 (B := 2 * A) (by positivity) hη'0
  refine ⟨J + r.natAbs + s.natAbs + 2, fun M hM => ?_⟩
  -- the four lattice points `−(j + 1)`
  have hr := Int.le_natAbs (a := r)
  have hr' : -r ≤ (r.natAbs : ℤ) := by omega
  have hs := Int.le_natAbs (a := s)
  have hs' : -s ≤ (s.natAbs : ℤ) := by omega
  have hM' : ((J + r.natAbs + s.natAbs + 2 : ℕ) : ℤ) ≤ M := by exact_mod_cast hM
  push_cast at hM'
  obtain ⟨j₁, hj₁⟩ : ∃ j : ℕ, (j : ℤ) = (M : ℤ) - 1 - r := ⟨_, Int.toNat_of_nonneg (by omega)⟩
  obtain ⟨j₂, hj₂⟩ : ∃ j : ℕ, (j : ℤ) = (M : ℤ) - s := ⟨_, Int.toNat_of_nonneg (by omega)⟩
  obtain ⟨j₃, hj₃⟩ : ∃ j : ℕ, (j : ℤ) = (M : ℤ) - r := ⟨_, Int.toNat_of_nonneg (by omega)⟩
  obtain ⟨j₄, hj₄⟩ : ∃ j : ℕ, (j : ℤ) = (M : ℤ) - 1 - s := ⟨_, Int.toNat_of_nonneg (by omega)⟩
  have state : ∀ j : ℕ, J ≤ j → ∃ n₀ : ℕ, ∀ n, n₀ ≤ n →
      d * |((t⁻¹ : Kˣ) : K) ^ (j + 1) *
        phiBox Q (Q * (t : K) ^ 2) (Ring.inverse Q ^ j) n| ≤ 2 * η' := by
    intro j hj
    obtain ⟨n₀, hn₀⟩ := bottom_state_bound hU hQ0 hQ1 hc0.le hc hA ht0 ht1 hστ j hη'0
    refine ⟨n₀, fun n hn => ?_⟩
    have hb := hn₀ n hn
    have hpow : Q ^ ((j + 1) * j / 2) * Q ^ (j + 1) ≤ Q ^ j := by
      calc Q ^ ((j + 1) * j / 2) * Q ^ (j + 1) ≤ 1 * Q ^ j :=
            mul_le_mul (pow_le_one₀ hQ0.le hQ1.le)
              (pow_le_pow_of_le_one hQ0.le hQ1.le (Nat.le_succ j)) (by positivity) zero_le_one
        _ = Q ^ j := one_mul _
    have hJj := hJ j hj
    have : 2 * A * (Q ^ ((j + 1) * j / 2) * Q ^ (j + 1)) ≤ η' := by
      calc 2 * A * (Q ^ ((j + 1) * j / 2) * Q ^ (j + 1)) ≤ 2 * A * Q ^ j :=
            mul_le_mul_of_nonneg_left hpow (by positivity)
        _ = Q ^ j * (2 * A) := by ring
        _ ≤ η' := hJj
    rw [hd]; linarith
  obtain ⟨n₁, hn₁⟩ := state j₁ (by omega)
  obtain ⟨n₂, hn₂⟩ := state j₂ (by omega)
  obtain ⟨n₃, hn₃⟩ := state j₃ (by omega)
  obtain ⟨n₄, hn₄⟩ := state j₄ (by omega)
  refine ⟨max (max n₁ n₂) (max n₃ n₄), fun n hn => ?_⟩
  have b₁ := hn₁ n (by omega)
  have b₂ := hn₂ n (by omega)
  have b₃ := hn₃ n (by omega)
  have b₄ := hn₄ n (by omega)
  have e₁ : -(M : ℤ) - 1 + 1 + r = -((j₁ : ℤ) + 1) := by omega
  have e₂ : -(M : ℤ) - 1 + s = -((j₂ : ℤ) + 1) := by omega
  have e₃ : -(M : ℤ) - 1 + r = -((j₃ : ℤ) + 1) := by omega
  have e₄ : -(M : ℤ) - 1 + 1 + s = -((j₄ : ℤ) + 1) := by omega
  have hcas : casoratian (fun k => latticeBox p t (k + r) n) (fun k => latticeBox p t (k + s) n)
      (-(M : ℤ) - 1) =
      latticeBox p t (-((j₁ : ℤ) + 1)) n * latticeBox p t (-((j₂ : ℤ) + 1)) n -
        latticeBox p t (-((j₃ : ℤ) + 1)) n * latticeBox p t (-((j₄ : ℤ) + 1)) n := by
    simp only [casoratian]
    rw [e₁, e₂, e₃, e₄]
  rw [hcas, latticeBox_negSucc, latticeBox_negSucc, latticeBox_negSucc, latticeBox_negSucc]
  have hc4 := casoratian_of_state_bounds hd0.le b₁ b₂ b₃ b₄
  -- `2 (2η')² ≤ 2η' · 4η' ≤ ζ ≤ d² η`, using `4η' = ζ ≤ 1`
  have hζ1 : ζ ≤ 1 := min_le_left _ _
  have hζ2 : ζ ≤ d ^ 2 * η := min_le_right _ _
  have hsq : 2 * η' * (2 * η') + 2 * η' * (2 * η') ≤ d ^ 2 * η := by nlinarith
  refine le_of_mul_le_mul_left ?_ (by positivity : (0 : K) < d ^ 2)
  exact hc4.trans hsq

/-! ## Orthogonality on cuts -/

/-- **q-Hankel orthogonality on cuts.** For all dilates `r, s` and every `ε > 0`, past some
window width `M`, eventually in the stage `n`, the weighted inner product of the dilates over
the window `[−M, M)`, times `Q^s − Q^r`, is below `ε`. -/
theorem latticeBox_orthogonality_cut [Archimedean K] (hU : ∀ x : K, 0 < x → IsUnit x)
    {p : Kˣ} (hp0 : 0 < (p : K)) (hp1 : (p : K) < 1) {t : Kˣ} (ht0 : 0 < (t : K))
    (ht1 : (t : K) ≤ 1) (r s : ℤ) {ε : K} (hε : 0 < ε) :
    ∃ M₀ : ℕ, ∀ M : ℕ, M₀ ≤ M → ∃ n₀ : ℕ, ∀ n : ℕ, n₀ ≤ n →
      |((((p ^ 2) ^ s : Kˣ) : K) - (((p ^ 2) ^ r : Kˣ) : K)) *
        ∑ i ∈ range (2 * M), (((p ^ 2) ^ (-(M : ℤ) + i) : Kˣ) : K) *
          latticeBox p t (-(M : ℤ) + i + r) n * latticeBox p t (-(M : ℤ) + i + s) n| ≤ ε := by
  have h3 := hU 3 (by norm_num)
  have e3 := Ring.mul_inverse_cancel (3 : K) h3
  set η := ε * Ring.inverse 3 with hη
  have hη0 : 0 < η := mul_pos hε (QOU.Core.RingInverse.inverse_pos_of_pos (by norm_num) h3)
  obtain ⟨M₁, hM₁⟩ := top_casoratian_small hU hp0 hp1 ht0 ht1 r s hη0
  obtain ⟨M₂, hM₂⟩ := bottom_casoratian_small hU hp0 hp1 ht0 ht1 r s hη0
  refine ⟨max M₁ M₂, fun M hM => ?_⟩
  obtain ⟨n₂, hn₂⟩ := hM₂ M (le_of_max_le_right hM)
  obtain ⟨n₃, hn₃⟩ := null_latticeBox_window hU hp0 hp1 t r s (-(M : ℤ)) (2 * M) η hη0
  refine ⟨max (max n₂ n₃) 1, fun n hn => ?_⟩
  have htop := hM₁ M (le_of_max_le_left hM) n (by omega)
  have hbot := hn₂ n (by omega)
  have hwin := hn₃ n (by omega)
  have ea : -(M : ℤ) + ((2 * M : ℕ) : ℤ) - 1 = (M : ℤ) - 1 := by push_cast; ring
  rw [ea] at hwin
  set W := ((((p ^ 2) ^ s : Kˣ) : K) - (((p ^ 2) ^ r : Kˣ) : K)) *
    ∑ i ∈ range (2 * M), (((p ^ 2) ^ (-(M : ℤ) + i) : Kˣ) : K) *
      latticeBox p t (-(M : ℤ) + i + r) n * latticeBox p t (-(M : ℤ) + i + s) n
  set Ct := casoratian (fun k => latticeBox p t (k + r) n) (fun k => latticeBox p t (k + s) n)
    ((M : ℤ) - 1)
  set Cb := casoratian (fun k => latticeBox p t (k + r) n) (fun k => latticeBox p t (k + s) n)
    (-(M : ℤ) - 1)
  have hW : W = (W - (t : K) * (Ct - Cb)) + (t : K) * Ct - (t : K) * Cb := by ring
  have hct : |(t : K) * Ct| ≤ η := by
    rw [abs_mul, abs_of_pos ht0]
    nlinarith [abs_nonneg Ct]
  have hcb : |(t : K) * Cb| ≤ η := by
    rw [abs_mul, abs_of_pos ht0]
    nlinarith [abs_nonneg Cb]
  rw [hW]
  calc |W - (t : K) * (Ct - Cb) + (t : K) * Ct - (t : K) * Cb|
      ≤ |W - (t : K) * (Ct - Cb)| + |(t : K) * Ct| + |(t : K) * Cb| := by
        refine (abs_sub _ _).trans ?_
        exact add_le_add_right (abs_add_le _ _) _
    _ ≤ η + η + η := by linarith
    _ = ε := by rw [hη]; linear_combination ε * e3

/-! ## Dropping the eigenvalue gap -/

/-- Integer powers of a positive unit are positive. -/
theorem units_zpow_pos {u : Kˣ} (hu : 0 < (u : K)) (k : ℤ) : 0 < ((u ^ k : Kˣ) : K) := by
  have hinv : 0 < ((u⁻¹ : Kˣ) : K) := by
    have e : ((u⁻¹ : Kˣ) : K) * (u : K) = 1 := by
      rw [← Units.val_mul, inv_mul_cancel, Units.val_one]
    by_contra h
    push_neg at h
    nlinarith
  rcases Int.eq_nat_or_neg k with ⟨m, rfl | rfl⟩
  · rw [zpow_natCast, Units.val_pow_eq_pow_val]; exact pow_pos hu m
  · rw [zpow_neg, zpow_natCast, ← inv_pow, Units.val_pow_eq_pow_val]; exact pow_pos hinv m

/-- For `0 < u < 1` and `r < s`, `u^s < u^r`. -/
theorem units_zpow_lt_of_lt {u : Kˣ} (hu0 : 0 < (u : K)) (hu1 : (u : K) < 1) {r s : ℤ}
    (hrs : r < s) : ((u ^ s : Kˣ) : K) < ((u ^ r : Kˣ) : K) := by
  obtain ⟨k, hk⟩ : ∃ k : ℕ, s = r + ((k + 1 : ℕ) : ℤ) := ⟨(s - r - 1).toNat, by omega⟩
  rw [hk, zpow_add, Units.val_mul, zpow_natCast, Units.val_pow_eq_pow_val]
  have h1 : (u : K) ^ (k + 1) < 1 := pow_lt_one₀ hu0.le hu1 (Nat.succ_ne_zero k)
  have h0 := units_zpow_pos hu0 r
  nlinarith

/-- **q-Hankel orthogonality on cuts, gap dropped.** For distinct dilates `r ≠ s` and every
`ε > 0`, past some window width, eventually in the stage, the weighted inner product of the
dilates over `[−M, M)` is below `ε`. -/
theorem latticeBox_orthogonality_cut' [Archimedean K] (hU : ∀ x : K, 0 < x → IsUnit x)
    {p : Kˣ} (hp0 : 0 < (p : K)) (hp1 : (p : K) < 1) {t : Kˣ} (ht0 : 0 < (t : K))
    (ht1 : (t : K) ≤ 1) {r s : ℤ} (hrs : r ≠ s) {ε : K} (hε : 0 < ε) :
    ∃ M₀ : ℕ, ∀ M : ℕ, M₀ ≤ M → ∃ n₀ : ℕ, ∀ n : ℕ, n₀ ≤ n →
      |∑ i ∈ range (2 * M), (((p ^ 2) ^ (-(M : ℤ) + i) : Kˣ) : K) *
          latticeBox p t (-(M : ℤ) + i + r) n * latticeBox p t (-(M : ℤ) + i + s) n| ≤ ε := by
  have hQ0 : 0 < ((p ^ 2 : Kˣ) : K) := by rw [Units.val_pow_eq_pow_val]; positivity
  have hQ1 : ((p ^ 2 : Kˣ) : K) < 1 := by rw [Units.val_pow_eq_pow_val]; nlinarith
  set δ := (((p ^ 2) ^ s : Kˣ) : K) - (((p ^ 2) ^ r : Kˣ) : K) with hδ
  have hδ0 : 0 < |δ| := by
    rcases lt_or_gt_of_ne hrs with h | h
    · have := units_zpow_lt_of_lt hQ0 hQ1 h; exact abs_pos.mpr (by rw [hδ]; linarith)
    · have := units_zpow_lt_of_lt hQ0 hQ1 h; exact abs_pos.mpr (by rw [hδ]; linarith)
  obtain ⟨M₀, hM₀⟩ := latticeBox_orthogonality_cut hU hp0 hp1 ht0 ht1 r s (mul_pos hδ0 hε)
  refine ⟨M₀, fun M hM => ?_⟩
  obtain ⟨n₀, hn₀⟩ := hM₀ M hM
  refine ⟨n₀, fun n hn => ?_⟩
  have h := hn₀ n hn
  rw [abs_mul] at h
  exact le_of_mul_le_mul_left h hδ0

end QOU.Core.QHankelOrthogonalityCut
