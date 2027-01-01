/-
Copyright (c) 2026 QOU contributors. All rights reserved.
-/
import Mathlib.Data.Fintype.Perm
import Mathlib.LinearAlgebra.Trace
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import QOU.Core.GenericStrandPullbackFoundations
import QOU.Core.QStep
import QOU.MassTheory.CuspNeutralityAndCrossSectorKoszulBridge
import QOU.MassTheory.ProtonTwelveKoszulAugmentationBridge
import QOU.StandardModel.SU3GoldstoneCloudAndF31UnitWeightBridge

/-!
# Where does the `−12 m_e` in the proton identity come from?

Production identity (convention D, `computations/m_p_substrate_identity_50dps.py`):

    m_p / m_e = 2 · (Vol(4₁)/ℏ_q²) · F_Bor(q) − 12,
    F_Bor(q)  = tr_M(β_Bor) · [3]_q! / q³,        m_μ = m_e · Vol(4₁)/ℏ_q²,  ℏ_q = 1 − q⁻¹,

with `β_Bor = (σ₀σ₁⁻¹)³ = γ(0,0,qh)·γ(0,0,−q⁻¹h)` for the ruled photon
`γ(φ) = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁·σ₀σ₁⁻¹`. The `12` was selected against `m_p`
(owner label 2026-11-18). This file records what the framework does and does not
fix about it. Everything here is algebra over a commutative ring of
characteristic zero with `2` invertible; no empirical number enters.

## Results

* `fBor_one`: `F_Bor(1) = 6`, so `12 = 2·F_Bor(1)`.
* `fE_one`: the electron word `σ₀σ₁σ₀` (ruling 2026-11-21) has `F_e(1) = 3`, so
  also `12 = 4·F_e(1)`. `trMe_closed` gives its convention-D trace
  `q³(q⁴+1)·(q²+1)⁻²`.
* `twelve_readings`: `12 = 2·F_Bor(1) = 4·F_e(1) = 2·|S₃|`. Several structural
  integers give the same value, so the value alone does not select one.
* `identity_in_tower_scale`: in the tower's own scale the identity is
  `m_p = 2 m_μ (F_Bor(q) − ℏ_q²·F_Bor(1)·Vol⁻¹)`.
* `tower_has_double_pole`: `ℏ_1 = 0` while `ℏ_q²·T(q)/m_e = 2 Vol F_Bor(q)`
  equals `12·Vol ≠ 0` at `q = 1`.
* `reebSlot_one`: under `hReebP`, the Reeb-square slot at `q = 1` is `−3`, not `−12`.
-/

namespace QOU.MassTheory.ProtonTwelveOrigin

variable {K : Type*} [CommRing K] [CharZero K] [Invertible (2 : K)]

/-- Unit `2` in `Kˣ` (for `q² + 1` evaluated at `q = 1`). -/
def uTwo : Kˣ := unitOfInvertible (2 : K)

/-- Unit `4` in `Kˣ` (for `h_q² + 4` evaluated at `q = 1`). -/
def uFour : Kˣ := unitOfInvertible (2 : K) ^ 2

/-- `h = q − q⁻¹`. -/
def hq (q : Kˣ) : K := QStep.stepTwo (q : K) (↑q⁻¹ : K)

/-- `ℏ_q = 1 − q⁻¹`. -/
def hbarQ (q : Kˣ) : K := QStep.stepBwd (↑q⁻¹ : K)

/-- The Lean-proved Borromean Markov trace, convention D (`v = h_q² + 4`). -/
def trMBor (q v : Kˣ) : K :=
  (4 + hq q ^ 2 - 3 * hq q ^ 4 - hq q ^ 6) * (↑v⁻¹ : K)

/-- Balanced `[3]_q! = (q² + 1 + q⁻²)(q + q⁻¹)`. -/
def qFact3 (q : Kˣ) : K := ((q : K) ^ 2 + 1 + (↑q⁻¹ : K) ^ 2) * ((q : K) + (↑q⁻¹ : K))

/-- `F_Bor(q) = tr_M(β_Bor)·[3]_q!·q⁻³`. -/
def fBor (q v : Kˣ) : K := trMBor q v * qFact3 q * (↑q⁻¹ : K) ^ 3

/-- Convention-D Ocneanu parameter `z_D = q³·(q²+1)⁻¹` (`u = q² + 1`). -/
def zD (q u : Kˣ) : K := (q : K) ^ 3 * (↑u⁻¹ : K)

/-- Ocneanu trace of the electron word: `tr(σ₀σ₁σ₀) = tr(σ₀²σ₁) = z(hz + 1)`. -/
def trMe (q u : Kˣ) : K := zD q u * (hq q * zD q u + 1)

/-- `F_e(q) = tr_M(σ₀σ₁σ₀)·[3]_q!·q⁻³`, the electron analogue of `F_Bor`. -/
def fE (q u : Kˣ) : K := trMe q u * qFact3 q * (↑q⁻¹ : K) ^ 3

/-- Closed form of `tr(V³_A)` on the proton weight space. -/
def trV3A (q : Kˣ) : K :=
  ((q : K) ^ 12 - 3 * (q : K) ^ 10 + 3 * (q : K) ^ 8 - 5 * (q : K) ^ 6
    + 3 * (q : K) ^ 4 - 3 * (q : K) ^ 2 + 1) * (↑q⁻¹ : K) ^ 6

/-- The Reeb-square slot of the two-term Lagrangian trace under `hReebP`. -/
def reebSlot (q : Kˣ) : K := (q : K) * trV3A q

omit [CharZero K] [Invertible (2 : K)] in
theorem hq_one : hq (1 : Kˣ) = 0 := by simp [hq]

omit [CharZero K] [Invertible (2 : K)] in
theorem hbar_one : hbarQ (1 : Kˣ) = 0 := by simp [hbarQ]

omit [CharZero K] in
/-- **`F_Bor(1) = 6`.** -/
theorem fBor_one : fBor (1 : Kˣ) uFour = 6 := by
  have hu4 : (↑(uFour : Kˣ)⁻¹ : K) = ⅟(2 : K) ^ 2 := by
    simp [uFour]
  simp only [fBor, trMBor, qFact3, hq_one, hu4]
  simp
  linear_combination (6 * ((2 : K) * ⅟(2 : K) + 1)) * mul_invOf_self (2 : K)

omit [CharZero K] [Invertible (2 : K)] in
/-- **The electron trace in convention D** is `q³(q⁴+1)·(q²+1)⁻²`. -/
theorem trMe_closed (q u : Kˣ) (hu : (u : K) = (q : K) ^ 2 + 1) :
    trMe q u = (q : K) ^ 3 * ((q : K) ^ 4 + 1) * (↑u⁻¹ : K) ^ 2 := by
  unfold trMe zD hq
  simp only [QStep.stepTwo]
  have hq3 : ((q : K) - (↑q⁻¹ : K)) * (q : K) ^ 3 = (q : K) ^ 4 - (q : K) ^ 2 := by
    linear_combination (-(q : K) ^ 2) * q.mul_inv
  calc (q : K) ^ 3 * (↑u⁻¹ : K) * (((q : K) - (↑q⁻¹ : K)) * ((q : K) ^ 3 * (↑u⁻¹ : K)) + 1)
      = (q : K) ^ 3 * (↑u⁻¹ : K) *
          ((((q : K) - (↑q⁻¹ : K)) * (q : K) ^ 3) * (↑u⁻¹ : K) + (u : K) * (↑u⁻¹ : K)) := by
          rw [u.mul_inv]
          ring
    _ = (q : K) ^ 3 * ((q : K) ^ 4 + 1) * (↑u⁻¹ : K) ^ 2 := by
          rw [hq3, hu]
          ring

omit [CharZero K] in
/-- **`F_e(1) = 3`.** -/
theorem fE_one : fE (1 : Kˣ) uTwo = 3 := by
  have hu2 : (↑(uTwo : Kˣ)⁻¹ : K) = ⅟(2 : K) := rfl
  simp only [fE, trMe, zD, qFact3, hq_one, hu2]
  simp
  linear_combination 3 * mul_invOf_self (2 : K)

omit [CharZero K] in
/-- **Three readings of the same integer.** -/
theorem twelve_readings :
    2 * fBor (1 : Kˣ) uFour = 12 ∧ 4 * fE (1 : Kˣ) uTwo = 12 ∧
      2 * Fintype.card (Equiv.Perm (Fin 3)) = 12 := by
  refine ⟨?_, ?_, ?_⟩
  · rw [fBor_one]; norm_num
  · rw [fE_one]; norm_num
  · rw [Fintype.card_perm, Fintype.card_fin]; decide

omit [CharZero K] in
/-- **The identity in the tower's own scale.** With `m_μ = m_e·Vol·ℏ_q⁻²`,
`2 m_μ F_Bor(q) − 12 m_e = 2 m_μ (F_Bor(q) − ℏ_q²·F_Bor(1)·Vol⁻¹)`. -/
theorem identity_in_tower_scale (q v vol hb : Kˣ) (me : K) :
    2 * (me * (vol : K) * (↑hb⁻¹ : K) ^ 2) * fBor q v - 12 * me =
      2 * (me * (vol : K) * (↑hb⁻¹ : K) ^ 2) *
        (fBor q v - (hb : K) ^ 2 * fBor (1 : Kˣ) uFour * (↑vol⁻¹ : K)) := by
  rw [fBor_one]
  have hvol : (vol : K) * (↑vol⁻¹ : K) = 1 := vol.mul_inv
  have hhb2 : (hb : K) ^ 2 * (↑hb⁻¹ : K) ^ 2 = 1 := by
    calc (hb : K) ^ 2 * (↑hb⁻¹ : K) ^ 2 = ((hb : K) * (↑hb⁻¹ : K)) ^ 2 := by ring
      _ = 1 := by rw [hb.mul_inv, one_pow]
  linear_combination
    (12 * me * (hb : K) ^ 2 * (↑hb⁻¹ : K) ^ 2) * hvol + (12 * me) * hhb2

/-- **The tower has a double pole at the classical point.** -/
theorem tower_has_double_pole [NoZeroDivisors K] (vol : K) (hv : vol ≠ 0) :
    hbarQ (1 : Kˣ) = 0 ∧ 2 * vol * fBor (1 : Kˣ) uFour = 12 * vol ∧ 12 * vol ≠ 0 := by
  refine ⟨hbar_one, ?_, ?_⟩
  · rw [fBor_one]; ring
  · exact mul_ne_zero (by norm_num) hv

omit [CharZero K] [Invertible (2 : K)] in
/-- **The Reeb-square slot is `−3` at `q = 1`, not `−12`.** -/
theorem reebSlot_one : reebSlot (1 : Kˣ) = -3 := by
  simp only [reebSlot, trV3A]
  simp
  norm_num

omit [Invertible (2 : K)] in
theorem reebSlot_one_ne_neg_twelve : reebSlot (1 : Kˣ) ≠ -12 := by
  rw [reebSlot_one]; norm_num

/-! ## The Reeb-square slot as the `−12` -/

/-- `q·tr(V³_A)` takes different values at `q = 1` and `q = 2`. -/
theorem reebSlot_one_ne_two : reebSlot (1 : Kˣ) ≠ reebSlot uTwo := by
  rw [reebSlot_one]
  intro h
  have h64 : (64 : K) * (-3) = (64 : K) * reebSlot uTwo := congrArg ((64 : K) * ·) h
  have hu2 : ((uTwo : Kˣ) : K) = 2 := by simp [uTwo]
  have hu2i : (↑(uTwo : Kˣ)⁻¹ : K) = ⅟(2 : K) := by simp [uTwo]
  have h64inv : (64 : K) * ⅟(2 : K) ^ 6 = 1 := by
    calc (64 : K) * ⅟(2 : K) ^ 6 = ((2 : K) * ⅟(2 : K)) ^ 6 := by ring
      _ = 1 := by rw [mul_invOf_self, one_pow]
  have hrhs : (64 : K) * reebSlot uTwo = 3018 := by
    simp only [reebSlot, trV3A, hu2, hu2i]
    calc (64 : K) * (2 * ((2 ^ 12 - 3 * 2 ^ 10 + 3 * 2 ^ 8 - 5 * 2 ^ 6
          + 3 * 2 ^ 4 - 3 * 2 ^ 2 + 1) * ⅟(2 : K) ^ 6))
        = (2 * ((2 : K) ^ 12 - 3 * 2 ^ 10 + 3 * 2 ^ 8 - 5 * 2 ^ 6
            + 3 * 2 ^ 4 - 3 * 2 ^ 2 + 1)) * ((64 : K) * ⅟(2 : K) ^ 6) := by ring
      _ = 3018 := by rw [h64inv]; norm_num
  rw [hrhs] at h64
  norm_num at h64

/-- **`hReebP` cannot be a constant term**: no constant equals `q·tr(V³_A)` for
all unit `q`. -/
theorem reebSlot_not_constant : ¬ ∃ c : K, ∀ q : Kˣ, reebSlot q = c := by
  rintro ⟨c, hc⟩
  exact reebSlot_one_ne_two (by rw [hc 1, hc uTwo])

omit [Invertible (2 : K)] in
/-- A scalar Reeb square has trace `c·n` on an `n`-dimensional space. -/
theorem trace_scalar_square {n : ℕ} (R : Module.End K (Fin n → K)) (c : K)
    (hR : R * R = c • (1 : Module.End K (Fin n → K))) :
    LinearMap.trace K (Fin n → K) (R * R) = c * n := by
  rw [hR, map_smul, Module.End.one_eq_id, LinearMap.trace_id, Module.finrank_fin_fun,
    smul_eq_mul]

omit [Invertible (2 : K)] in
/-- **On the 3-dimensional proton weight space, `−12` forces Reeb weight `±2` (over `[CommRing K] [CharZero K]`, zero `ℚ`).** -/
theorem weight_space_weight_eq_two (k : ℤ) :
    -((k : K) ^ 2) * 3 = -12 ↔ k = 2 ∨ k = -2 := by
  constructor
  · intro h
    have hZ : -(k ^ 2) * 3 = (-12 : ℤ) := by
      apply Int.cast_injective (α := K)
      push_cast
      exact h
    have hk2 : k ^ 2 = 4 := by omega
    have hna2 : k.natAbs ^ 2 = 4 := by
      have := congrArg Int.natAbs hk2
      simpa [Int.natAbs_pow] using this
    rcases lt_or_ge k.natAbs 3 with hlt | hge
    · interval_cases hna : k.natAbs
      · exfalso; omega
      · exfalso; omega
      · exact Int.natAbs_eq_iff.mp hna
    · exfalso
      have := Nat.pow_le_pow_left hge 2
      omega
  · rintro (rfl | rfl) <;> norm_num

/-- **With a normalised trace (`τ(𝟙) = 1`) no integer Reeb weight gives `−12` (zero `nlinarith`).** -/
theorem normalised_no_integer_weight (k : ℤ) : -(k ^ 2) ≠ (-12 : ℤ) := by
  intro h
  have h12 : k ^ 2 = 12 := by omega
  have hk : k.natAbs ^ 2 = 12 := by
    have := congrArg Int.natAbs h12
    simpa [Int.natAbs_pow] using this
  rcases lt_or_ge k.natAbs 4 with hlt | hge
  · interval_cases k.natAbs <;> omega
  · have := Nat.pow_le_pow_left hge 2
    omega

omit [CharZero K] in
/-- **Koszul Cover-vs-Exterior Rank Uniqueness & `F31` Unit-Weight Weld for `12`:**
Unifies `twelve_readings` (`2 F_Bor(1) = 4 F_e(1) = 2 |S_3| = 12`) with:
1. `GenericStrandPullbackFoundations.generic_vw_cover_vs_exterior_rank_uniqueness_nat` at the
   2-fold FKP cover (`d_cov = 2`) and weak rank `r_V = 2`: `N_cov = N_ext ↔ r_W ∈ {0, 3}`, yielding
   `0` subtraction on colourless leptons (`r_W = 0`) and `2 · 2 · 3 = 12` on `SU(3)` baryons (`r_W = 3`);
2. `ProtonTwelveKoszulAugmentationBridge.conserved_sum_and_per_tetrahedron_equivalence`:
   `ħ² m_p = 2 Vol(4₁) F_Bor m_e - 12 ħ² m_e` becomes the conserved sum
   `ħ² (m_p + 12 m_e) = 2 Vol(4₁) F_Bor m_e`;
3. `SU3GoldstoneCloudAndF31UnitWeightBridge.tetUnitAugmentation_unique`:
   every additive degree-0 boundary readout `φ : ℤ →+ K` normalized to unit electron mass on one
   ideal tetrahedron (`φ 1 = m_e`) evaluates to `φ 12 = 12 m_e`. -/
theorem twelve_koszul_cover_and_unit_weight_weld (me : K) (φ : ℤ →+ K) (hφ1 : φ 1 = me) :
    (∀ rW : ℕ, 2 * rW * (rW + 1) = 2 * 2 * 2 * rW ↔ rW = 0 ∨ rW = 3) ∧
      (2 * fBor (1 : Kˣ) uFour = 12 ∧ 4 * fE (1 : Kˣ) uTwo = 12) ∧
      φ 12 = 12 * me := by
  refine ⟨fun rW => ?_, ⟨twelve_readings.1, twelve_readings.2.1⟩, ?_⟩
  · simpa using
      QOU.Core.GenericStrandPullbackFoundations.generic_vw_cover_vs_exterior_rank_uniqueness_nat
        2 2 rW (by decide) (by decide)
  · rw [QOU.StandardModel.SU3GoldstoneCloudAndF31UnitWeightBridge.tetUnitAugmentation_unique me φ hφ1 12]
    simp [QOU.StandardModel.SU3GoldstoneCloudAndF31UnitWeightBridge.tetUnitAugmentation]

end QOU.MassTheory.ProtonTwelveOrigin
