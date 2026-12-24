import Mathlib.Algebra.Group.Units.Defs
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic

/-!
# Traced-Volume Product vs. Strand-Tracked Positive Half-Twist (`qou-jwl8`)

Bean `qou-jwl8` (`computations/probes/traced_volume_and_delta_models_audit_probe.py`).
Proves the universal algebraic obstructions separating `P_A` and `Δ_A` over
`[CommRing R]` / strictly ordered `[CommRing K] [LinearOrder K] [IsStrictOrderedRing K]` (§7c):

1. `trTracedVolumeA3_sub_trHalfTwistA3`: `tr_M(P_3) - tr_M(Δ_3) = (b - c) * (z^2 - h * z - 1)`.
2. `heckeQuadFactor_eq_roots` / `heckeQuadFactor_at_zD` / `heckeQuadFactor_at_zD_neg` /
   `trTracedVolumeA3_eq_trHalfTwistA3_at_zD_iff` / `udd_tracedVolume_ne_halfTwist_at_zD`.
3. `trTracedVolumeA4Uniform_sub_trHalfTwistA4Uniform` /
   `trTracedVolumeA4Uniform_gt_trHalfTwistA4Uniform_at_zD`.

-- Ref: [leitner2026] bean qou-jwl8; computations/probes/traced_volume_and_delta_models_audit_probe.py
-/

namespace QOU.BraidsAndKnots.TracedVolumeVsHalfTwist

/-- Ocneanu Markov trace on `H_2` of the two-crossing product `(σ_1 + a)(σ_1 + c)`. -/
def trH2Pair {R : Type*} [CommRing R] (h z a c : R) : R :=
  (a + c + h) * z + (1 + a * c)

/-- Ocneanu Markov trace of the `A = 3` traced-volume product `P_3(a, b, c)`. -/
def trTracedVolumeA3 {R : Type*} [CommRing R] (h z a b c : R) : R :=
  trH2Pair h z a b * (z + c)

/-- Ocneanu Markov trace of the `A = 3` strand-tracked positive half-twist `Δ_3(a, b, c)`. -/
def trHalfTwistA3 {R : Type*} [CommRing R] (h z a b c : R) : R :=
  (z + b) * trH2Pair h z a c

/-- The quadratic Hecke-Markov factor `z^2 - h * z - 1`. -/
def heckeQuadFactor {R : Type*} [CommRing R] (h z : R) : R :=
  z ^ 2 - h * z - 1

/-- **Universal `A = 3` trace discrepancy (`§7c`, arbitrary `CommRing`).** -/
theorem trTracedVolumeA3_sub_trHalfTwistA3 {R : Type*} [CommRing R] (h z a b c : R) :
    trTracedVolumeA3 h z a b c - trHalfTwistA3 h z a b c =
      (b - c) * heckeQuadFactor h z := by
  unfold trTracedVolumeA3 trHalfTwistA3 trH2Pair heckeQuadFactor
  ring

/-- When `b = c` (`d_{02} = d_{12}`, as for `uud`), `P_3` and `Δ_3` have identical Markov trace. -/
theorem trTracedVolumeA3_eq_of_eq {R : Type*} [CommRing R] (h z a b : R) :
    trTracedVolumeA3 h z a b b = trHalfTwistA3 h z a b b := by
  have hsub := trTracedVolumeA3_sub_trHalfTwistA3 h z a b b
  rw [sub_self, zero_mul] at hsub
  exact sub_eq_zero.mp hsub

/-- Over any commutative ring with unit `q : Kˣ`, `z^2 - (q - q⁻¹)z - 1 = (z - q)(z + q⁻¹)`. -/
theorem heckeQuadFactor_eq_roots {K : Type*} [CommRing K] (q : Kˣ) (z : K) :
    heckeQuadFactor ((q : K) - (↑q⁻¹ : K)) z = (z - (q : K)) * (z + (↑q⁻¹ : K)) := by
  unfold heckeQuadFactor
  linear_combination q.mul_inv

/-- Over any integral domain with unit `q : Kˣ`, `heckeQuadFactor (q - q⁻¹) z = 0` iff
`z = q` or `z = -q⁻¹`. -/
theorem heckeQuadFactor_eq_zero_iff {K : Type*} [CommRing K] [IsDomain K] (q : Kˣ) (z : K) :
    heckeQuadFactor ((q : K) - (↑q⁻¹ : K)) z = 0 ↔ z = (q : K) ∨ z = -(↑q⁻¹ : K) := by
  rw [heckeQuadFactor_eq_roots q z, mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg]

/-- Convention-D Markov parameter `z_D(q) = q^3 · u⁻¹` for `(u : K) = q^2 + 1`. -/
def zD {K : Type*} [CommRing K] (q u : Kˣ) : K :=
  (q : K) ^ 3 * (↑u⁻¹ : K)

/-- **Exact Convention-D evaluation of `heckeQuadFactor` (`§7c`, generic `CommRing`).** -/
theorem heckeQuadFactor_at_zD {K : Type*} [CommRing K] (q u : Kˣ)
    (hu : (u : K) = (q : K) ^ 2 + 1) :
    heckeQuadFactor ((q : K) - (↑q⁻¹ : K)) (zD q u) =
      -((q : K) ^ 4 + (q : K) ^ 2 + 1) * (↑u⁻¹ : K) ^ 2 := by
  unfold heckeQuadFactor zD
  have hq3 : ((q : K) - (↑q⁻¹ : K)) * (q : K) ^ 3 = (q : K) ^ 4 - (q : K) ^ 2 := by
    linear_combination (-(q : K) ^ 2) * q.mul_inv
  have hu2 : (u : K) ^ 2 * (↑u⁻¹ : K) ^ 2 = 1 := by
    calc (u : K) ^ 2 * (↑u⁻¹ : K) ^ 2 = ((u : K) * (↑u⁻¹ : K)) ^ 2 := by ring
      _ = 1 := by rw [u.mul_inv, one_pow]
  calc ((q : K) ^ 3 * (↑u⁻¹ : K)) ^ 2 - ((q : K) - (↑q⁻¹ : K)) * ((q : K) ^ 3 * (↑u⁻¹ : K)) - 1
      = (q : K) ^ 6 * (↑u⁻¹ : K) ^ 2 -
          (((q : K) - (↑q⁻¹ : K)) * (q : K) ^ 3) * (↑u⁻¹ : K) * ((u : K) * (↑u⁻¹ : K)) -
          (u : K) ^ 2 * (↑u⁻¹ : K) ^ 2 := by
          rw [u.mul_inv, hu2]; ring
    _ = -((q : K) ^ 4 + (q : K) ^ 2 + 1) * (↑u⁻¹ : K) ^ 2 := by
          rw [hq3, hu]; ring

private theorem unit_inv_pos {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (u : Kˣ) (hu : (0 : K) < (u : K)) : (0 : K) < (↑u⁻¹ : K) :=
  pos_of_mul_pos_right (by rw [u.mul_inv]; exact zero_lt_one) hu.le

private theorem h_pos_of_one_lt {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (q : Kˣ) (hq1 : (1 : K) < (q : K)) : (0 : K) < (q : K) - (↑q⁻¹ : K) := by
  have hq0 : (0 : K) < (q : K) := lt_trans zero_lt_one hq1
  have hqi_pos : (0 : K) < (↑q⁻¹ : K) := unit_inv_pos q hq0
  have h1 : (↑q⁻¹ : K) * ((q : K) - 1) = 1 - (↑q⁻¹ : K) := by
    linear_combination q.inv_mul
  have h2 : (0 : K) < 1 - (↑q⁻¹ : K) := by
    rw [← h1]; exact mul_pos hqi_pos (by linarith)
  linarith

/-- Over any strictly ordered commutative ring, `heckeQuadFactor (q - q⁻¹) (zD q u) < 0`. -/
theorem heckeQuadFactor_at_zD_neg {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (q u : Kˣ) (hu : (u : K) = (q : K) ^ 2 + 1) :
    heckeQuadFactor ((q : K) - (↑q⁻¹ : K)) (zD q u) < 0 := by
  rw [heckeQuadFactor_at_zD q u hu]
  have hu_pos : (0 : K) < (u : K) := by rw [hu]; positivity
  have hui_pos : (0 : K) < (↑u⁻¹ : K) ^ 2 := pow_pos (unit_inv_pos u hu_pos) 2
  have hnum_pos : (0 : K) < (q : K) ^ 4 + (q : K) ^ 2 + 1 := by positivity
  exact mul_neg_of_neg_of_pos (neg_lt_zero.mpr hnum_pos) hui_pos

/-- **`A = 3` Convention-D characterization (`qou-jwl8`).** -/
theorem trTracedVolumeA3_eq_trHalfTwistA3_at_zD_iff
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (q u : Kˣ) (hu : (u : K) = (q : K) ^ 2 + 1) (a b c : K) :
    trTracedVolumeA3 ((q : K) - (↑q⁻¹ : K)) (zD q u) a b c =
      trHalfTwistA3 ((q : K) - (↑q⁻¹ : K)) (zD q u) a b c ↔ b = c := by
  have hfac_ne : heckeQuadFactor ((q : K) - (↑q⁻¹ : K)) (zD q u) ≠ 0 :=
    ne_of_lt (heckeQuadFactor_at_zD_neg q u hu)
  rw [← sub_eq_zero, trTracedVolumeA3_sub_trHalfTwistA3, mul_eq_zero,
    or_iff_left hfac_ne, sub_eq_zero]

/-- Specialization to `udd` under `-h · 2⁻¹` and `-h` (`q > 1`). -/
theorem udd_tracedVolume_ne_halfTwist_at_zD
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [Invertible (2 : K)]
    (q u : Kˣ) (hu : (u : K) = (q : K) ^ 2 + 1) (hq1 : (1 : K) < (q : K)) :
    let h := (q : K) - (↑q⁻¹ : K)
    trTracedVolumeA3 h (zD q u) (-h * ⅟(2 : K)) (-h * ⅟(2 : K)) (-h) ≠
      trHalfTwistA3 h (zD q u) (-h * ⅟(2 : K)) (-h * ⅟(2 : K)) (-h) := by
  intro h
  rw [ne_eq, trTracedVolumeA3_eq_trHalfTwistA3_at_zD_iff q u hu
    (-h * ⅟(2 : K)) (-h * ⅟(2 : K)) (-h)]
  have hh_pos : (0 : K) < h := h_pos_of_one_lt q hq1
  intro heq
  have h2eq : (2 : K) * (-h * ⅟(2 : K)) = (2 : K) * (-h) := congrArg ((2 : K) * ·) heq
  have h2 : (2 : K) * ⅟(2 : K) = 1 := mul_invOf_self (2 : K)
  have hh0 : h = 0 := by linear_combination h2eq + h * h2
  linarith

/-! ### Four-strand uniform (`d_{ij} = 0`) obstruction -/

/-- Ocneanu Markov trace of the `A = 4` uniform traced-volume product `P_4(0)`. -/
def trTracedVolumeA4Uniform {R : Type*} [CommRing R] (h z : R) : R :=
  ((h ^ 2 + 1) * z + h) * (h * z + 1) * z

/-- Ocneanu Markov trace of the `A = 4` uniform positive half-twist `Δ_4`. -/
def trHalfTwistA4Uniform {R : Type*} [CommRing R] (h z : R) : R :=
  z ^ 2 * ((h ^ 3 + 2 * h) * z + h ^ 2 + 1)

/-- **Universal `A = 4` uniform trace discrepancy (`§7c`, arbitrary `CommRing`).** -/
theorem trTracedVolumeA4Uniform_sub_trHalfTwistA4Uniform {R : Type*} [CommRing R] (h z : R) :
    trTracedVolumeA4Uniform h z - trHalfTwistA4Uniform h z =
      -h * z * heckeQuadFactor h z := by
  unfold trTracedVolumeA4Uniform trHalfTwistA4Uniform heckeQuadFactor
  ring

/-- At Convention D (`z = z_D(q)`), for every `q > 1` over a strictly ordered commutative ring,
`tr_D(P_4(0)) > tr_D(Δ_4)`. -/
theorem trTracedVolumeA4Uniform_gt_trHalfTwistA4Uniform_at_zD
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (q u : Kˣ) (hu : (u : K) = (q : K) ^ 2 + 1) (hq1 : (1 : K) < (q : K)) :
    trHalfTwistA4Uniform ((q : K) - (↑q⁻¹ : K)) (zD q u) <
      trTracedVolumeA4Uniform ((q : K) - (↑q⁻¹ : K)) (zD q u) := by
  have hq0 : (0 : K) < (q : K) := lt_trans zero_lt_one hq1
  have hh_pos : (0 : K) < (q : K) - (↑q⁻¹ : K) := h_pos_of_one_lt q hq1
  have hu_pos : (0 : K) < (u : K) := by rw [hu]; positivity
  have hzD_pos : (0 : K) < zD q u := mul_pos (pow_pos hq0 3) (unit_inv_pos u hu_pos)
  have hfac_neg : heckeQuadFactor ((q : K) - (↑q⁻¹ : K)) (zD q u) < 0 :=
    heckeQuadFactor_at_zD_neg q u hu
  have hsub := trTracedVolumeA4Uniform_sub_trHalfTwistA4Uniform ((q : K) - (↑q⁻¹ : K)) (zD q u)
  have hprod_pos :
      (0 : K) < -((q : K) - (↑q⁻¹ : K)) * zD q u *
        heckeQuadFactor ((q : K) - (↑q⁻¹ : K)) (zD q u) := by
    have h1 : -((q : K) - (↑q⁻¹ : K)) * zD q u < 0 := by nlinarith
    exact mul_pos_of_neg_of_neg h1 hfac_neg
  linarith

end QOU.BraidsAndKnots.TracedVolumeVsHalfTwist
