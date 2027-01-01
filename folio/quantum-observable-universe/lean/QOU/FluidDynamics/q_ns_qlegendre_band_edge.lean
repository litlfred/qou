import QOU.FluidDynamics.q_ns_qlegendre_classical_limit
import QOU.FluidDynamics.surreal_enstrophy_finite_modes

/-!
# QOU.FluidDynamics.q_ns_qlegendre_band_edge — where the coupled band ends

The normalised squared raising coupling `Rc q s` depends on the mode index `s` only through
`z = P^{s+1}`, `P = q²`. Written in `(P, z)` it is the rational function
`Rcz P z = (z-1)² P² (Pz-1)⁴ / ((P-1)² (Pz²-1)(P²z²-1)²(P³z²-1))`
(`Rcz_pow_eq_Rc`). In `Rcz` the index is a field element, so an *infinite* index (a
hypernatural `s`, `z = P^{s+1}`) is simply a large `z`. No exponent ranging over the field is
needed, and everything stays algebraic.

**Band-edge theorem** (`Rcz_infinitesimal_iff`). Over a linearly ordered field `K` (possibly a
surreal line), with `P = 1 + δ`, `0 < δ ≤ 1` and `z ≥ 2`:
`Rcz P z` is infinitesimal **iff** `δ·z` is not finite.
The proof is the two-sided estimate `1/(16384 (δz)²) ≤ Rcz P z ≤ 256/(δz)²` (`Rcz_bounds`).

**Reading at `δ` infinitesimal.** The triad coupling of mode `z` is infinitesimal exactly beyond
`z ~ 1/δ`, i.e. `s ~ log(1/δ)/δ`. Every standard mode, and every mode with `δz` finite, stays
coupled (compare `Rc_ge_of_infinitesimal`). This locates the edge of the band of modes the
nonlinearity can reach through this coupling. It says nothing about how much energy actually
reaches the edge, about the `N → ∞` limit, or about the classical PDE. On an archimedean `K`
every element is finite, so the coupling is never infinitesimal there and the statement is
the estimate alone.

## References
- [leitner2026] fluid-dynamics/regularity-breakdown (Part A); appendix-surreals/
  surreal-blowup-calculus; QOU/FluidDynamics/q_ns_qlegendre_classical_limit;
  QOU/FluidDynamics/surreal_enstrophy_finite_modes (infinitesimal calculus).
-/

namespace QOU.FluidDynamics.QLegendreClassical

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2
open QOU.FluidDynamics QOU.FluidDynamics.TriadRaising QOU.FluidDynamics.QLegendreNorm

variable {K : Type*} [CommRing K]

/-- The coupling in the index-free variable `z = P^{s+1}`. -/
noncomputable def Rcz (P z : K) : K :=
  (z - 1) ^ 2 * P ^ 2 * (P * z - 1) ^ 4 *
    Ring.inverse ((P - 1) ^ 2 * (P * z ^ 2 - 1) * (P ^ 2 * z ^ 2 - 1) ^ 2 * (P ^ 3 * z ^ 2 - 1))

theorem ring_inverse_mul_eq {a b c d : K} (hb : IsUnit b) (hd : IsUnit d)
    (h : a * d = c * b) : a * Ring.inverse b = c * Ring.inverse d := by
  have hb' : b * Ring.inverse b = 1 := Ring.mul_inverse_cancel _ hb
  have hd' : d * Ring.inverse d = 1 := Ring.mul_inverse_cancel _ hd
  calc a * Ring.inverse b
      = (a * d) * (Ring.inverse b * Ring.inverse d) := by
          linear_combination -a * Ring.inverse b * hd'
    _ = (c * b) * (Ring.inverse b * Ring.inverse d) := by rw [h]
    _ = c * Ring.inverse d := by
          linear_combination c * Ring.inverse d * hb'

/-- **`Rcz` is `Rc` at `z = P^{s+1}`.** -/
theorem Rcz_pow_eq_Rc (q : Kˣ) (h1 : IsUnit ((q : K) * q - 1)) (s : ℕ)
    (hden : IsUnit (((q : K) * q * (((q : K) * q) ^ (s + 1)) ^ 2 - 1) *
      (((q : K) * q) ^ 2 * (((q : K) * q) ^ (s + 1)) ^ 2 - 1) ^ 2 *
      (((q : K) * q) ^ 3 * (((q : K) * q) ^ (s + 1)) ^ 2 - 1))) :
    Rcz ((q : K) * q) (((q : K) * q) ^ (s + 1)) = Rc q s := by
  have hqU : IsUnit (q : K) := q.isUnit
  have hPU : IsUnit ((q : K) * q) := hqU.mul hqU
  have hzU : IsUnit (((q : K) * q) ^ (s + 1)) := hPU.pow (s + 1)
  have hqq : (((q⁻¹ : Kˣ) : K)) * (q : K) = 1 := by simp
  have hk : kap q s * (((q⁻¹ : Kˣ) : K)) * ((q : K) * q) ^ (s + 1) =
      jk ((q : K) * q) (s + 1) := by
    unfold kap
    rw [show (((q⁻¹ : Kˣ) : K)) * jk ((q : K) * q) (s + 1) *
          ((((q⁻¹ : Kˣ) : K)) * (((q⁻¹ : Kˣ) : K))) ^ s * (((q⁻¹ : Kˣ) : K)) *
          ((q : K) * q) ^ (s + 1) =
        jk ((q : K) * q) (s + 1) * ((((q⁻¹ : Kˣ) : K)) * (q : K)) ^ (2 * s + 2) by ring,
      hqq, one_pow, mul_one]
  have hkap : kap q s * (((q⁻¹ : Kˣ) : K)) =
      jk ((q : K) * q) (s + 1) * Ring.inverse (((q : K) * q) ^ (s + 1)) := by
    calc kap q s * (((q⁻¹ : Kˣ) : K))
        = (kap q s * (((q⁻¹ : Kˣ) : K)) * ((q : K) * q) ^ (s + 1)) *
            Ring.inverse (((q : K) * q) ^ (s + 1)) := by
              rw [mul_assoc, Ring.mul_inverse_cancel _ hzU, mul_one]
      _ = jk ((q : K) * q) (s + 1) * Ring.inverse (((q : K) * q) ^ (s + 1)) := by rw [hk]
  have hj : jk ((q : K) * q) (s + 1) =
      (((q : K) * q) ^ (s + 1) - 1) * Ring.inverse ((q : K) * q - 1) := by
    calc jk ((q : K) * q) (s + 1)
        = (jk ((q : K) * q) (s + 1) * ((q : K) * q - 1)) * Ring.inverse ((q : K) * q - 1) := by
            rw [mul_assoc, Ring.mul_inverse_cancel _ h1, mul_one]
      _ = (((q : K) * q) ^ (s + 1) - 1) * Ring.inverse ((q : K) * q - 1) := by
            rw [← pow_sub_one_eq]
  unfold Rc
  rw [hkap, ← nf_eq_nfc h1 (s + 1), hj]
  unfold nf Rcz
  set Z : K := ((q : K) * q) ^ (s + 1)
  set x : K := (q : K) * q
  have hD1 : IsUnit ((x - 1) ^ 2 * (x * Z ^ 2 - 1) * (x ^ 2 * Z ^ 2 - 1) ^ 2 *
      (x ^ 3 * Z ^ 2 - 1)) := by
    have : (x - 1) ^ 2 * (x * Z ^ 2 - 1) * (x ^ 2 * Z ^ 2 - 1) ^ 2 * (x ^ 3 * Z ^ 2 - 1) =
        (x - 1) ^ 2 * ((x * Z ^ 2 - 1) * (x ^ 2 * Z ^ 2 - 1) ^ 2 * (x ^ 3 * Z ^ 2 - 1)) := by ring
    rw [this]; exact (h1.pow 2).mul hden
  have hD2 : IsUnit ((x - 1) ^ 2 * Z ^ 2 *
      ((x * Z ^ 2 - 1) * (x ^ 2 * Z ^ 2 - 1) ^ 2 * (x ^ 3 * Z ^ 2 - 1))) :=
    ((h1.pow 2).mul (hzU.pow 2)).mul hden
  have hinv_prod : Ring.inverse (x - 1) ^ 2 * Ring.inverse Z ^ 2 *
      Ring.inverse ((x * Z ^ 2 - 1) * (x ^ 2 * Z ^ 2 - 1) ^ 2 * (x ^ 3 * Z ^ 2 - 1)) =
      Ring.inverse ((x - 1) ^ 2 * Z ^ 2 *
        ((x * Z ^ 2 - 1) * (x ^ 2 * Z ^ 2 - 1) ^ 2 * (x ^ 3 * Z ^ 2 - 1))) := by
    apply hD2.mul_left_cancel
    rw [Ring.mul_inverse_cancel _ hD2]
    have e1 : (x - 1) * Ring.inverse (x - 1) = 1 := Ring.mul_inverse_cancel _ h1
    have e2 : Z * Ring.inverse Z = 1 := Ring.mul_inverse_cancel _ hzU
    have e3 : ((x * Z ^ 2 - 1) * (x ^ 2 * Z ^ 2 - 1) ^ 2 * (x ^ 3 * Z ^ 2 - 1)) *
        Ring.inverse ((x * Z ^ 2 - 1) * (x ^ 2 * Z ^ 2 - 1) ^ 2 * (x ^ 3 * Z ^ 2 - 1)) = 1 :=
      Ring.mul_inverse_cancel _ hden
    calc (x - 1) ^ 2 * Z ^ 2 * ((x * Z ^ 2 - 1) * (x ^ 2 * Z ^ 2 - 1) ^ 2 * (x ^ 3 * Z ^ 2 - 1)) *
          (Ring.inverse (x - 1) ^ 2 * Ring.inverse Z ^ 2 *
            Ring.inverse ((x * Z ^ 2 - 1) * (x ^ 2 * Z ^ 2 - 1) ^ 2 * (x ^ 3 * Z ^ 2 - 1)))
        = ((x - 1) * Ring.inverse (x - 1)) ^ 2 * (Z * Ring.inverse Z) ^ 2 *
            (((x * Z ^ 2 - 1) * (x ^ 2 * Z ^ 2 - 1) ^ 2 * (x ^ 3 * Z ^ 2 - 1)) *
              Ring.inverse ((x * Z ^ 2 - 1) * (x ^ 2 * Z ^ 2 - 1) ^ 2 * (x ^ 3 * Z ^ 2 - 1))) := by ring
      _ = 1 := by rw [e1, e2, e3]; ring
  have hrhs : ((Z - 1) * Ring.inverse (x - 1) * Ring.inverse Z) ^ 2 *
      (x ^ 2 * Z ^ 2 * (x * Z - 1) ^ 4 *
        Ring.inverse ((x * Z ^ 2 - 1) * (x ^ 2 * Z ^ 2 - 1) ^ 2 * (x ^ 3 * Z ^ 2 - 1))) =
      ((Z - 1) ^ 2 * (x ^ 2 * Z ^ 2 * (x * Z - 1) ^ 4)) *
        Ring.inverse ((x - 1) ^ 2 * Z ^ 2 *
          ((x * Z ^ 2 - 1) * (x ^ 2 * Z ^ 2 - 1) ^ 2 * (x ^ 3 * Z ^ 2 - 1))) := by
    rw [← hinv_prod]; ring
  rw [hrhs]
  exact ring_inverse_mul_eq hD1 hD2 (by ring)

section Ordered

variable [LinearOrder K] [IsStrictOrderedRing K]

theorem ring_inverse_pos {x : K} (hx : 0 < x) (hu : IsUnit x) : 0 < Ring.inverse x := by
  by_contra h
  push_neg at h
  have : x * Ring.inverse x ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hx.le h
  rw [Ring.mul_inverse_cancel _ hu] at this
  linarith

/-- The three `z²`-factors of the denominator, bounded for `1 ≤ P ≤ 2`, `z ≥ 2`. -/
theorem den_factors {P z : K} (hP1 : 1 ≤ P) (hP2 : P ≤ 2) (hz : 2 ≤ z) :
    (3 * z ^ 2 ≤ 4 * (P * z ^ 2 - 1) ∧ 3 * z ^ 2 ≤ 4 * (P ^ 2 * z ^ 2 - 1) ∧
      3 * z ^ 2 ≤ 4 * (P ^ 3 * z ^ 2 - 1)) ∧
    (P * z ^ 2 - 1 ≤ 2 * z ^ 2 ∧ P ^ 2 * z ^ 2 - 1 ≤ 4 * z ^ 2 ∧
      P ^ 3 * z ^ 2 - 1 ≤ 8 * z ^ 2) := by
  have hz4 : 4 ≤ z ^ 2 := by nlinarith
  have p2l : 1 ≤ P ^ 2 := one_le_pow₀ hP1
  have p3l : 1 ≤ P ^ 3 := one_le_pow₀ hP1
  have p2u : P ^ 2 ≤ 4 := by nlinarith
  have p3u : P ^ 3 ≤ 8 := by nlinarith
  have hz2 : 0 ≤ z ^ 2 := sq_nonneg z
  refine ⟨⟨?_, ?_, ?_⟩, ?_, ?_, ?_⟩
  · nlinarith [mul_le_mul_of_nonneg_right hP1 hz2]
  · nlinarith [mul_le_mul_of_nonneg_right p2l hz2]
  · nlinarith [mul_le_mul_of_nonneg_right p3l hz2]
  · nlinarith [mul_le_mul_of_nonneg_right hP2 hz2]
  · nlinarith [mul_le_mul_of_nonneg_right p2u hz2]
  · nlinarith [mul_le_mul_of_nonneg_right p3u hz2]

/-- Monotonicity of a product of four nonnegative factors. -/
theorem prod4_le {a b c d a' b' c' d' : K} (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (hd : 0 ≤ d) (h1 : a ≤ a') (h2 : b ≤ b') (h3 : c ≤ c') (h4 : d ≤ d') :
    a * b * c * d ≤ a' * b' * c' * d' := by
  have e1 := mul_le_mul h1 h2 hb (ha.trans h1)
  have e2 := mul_le_mul e1 h3 hc (mul_nonneg (ha.trans h1) (hb.trans h2))
  exact mul_le_mul e2 h4 hd
    (mul_nonneg (mul_nonneg (ha.trans h1) (hb.trans h2)) (hc.trans h3))

set_option maxHeartbeats 1000000 in
/-- **Two-sided estimate of the coupling** for `0 < δ ≤ 1`, `z ≥ 2` (cleared form):
`1 ≤ 16384 (δz)² Rcz (1+δ) z` and `(δz)² Rcz (1+δ) z ≤ 256`. -/
theorem Rcz_bounds {δ z : K} (hδ : 0 < δ) (hδ1 : δ ≤ 1) (hz : 2 ≤ z)
    (hDu : IsUnit (δ ^ 2 * ((1 + δ) * z ^ 2 - 1) * ((1 + δ) ^ 2 * z ^ 2 - 1) ^ 2 *
      ((1 + δ) ^ 3 * z ^ 2 - 1))) :
    1 ≤ 16384 * (δ * z) ^ 2 * Rcz (1 + δ) z ∧ (δ * z) ^ 2 * Rcz (1 + δ) z ≤ 256 := by
  have hP1 : 1 ≤ 1 + δ := by linarith
  have hP2 : 1 + δ ≤ 2 := by linarith
  obtain ⟨⟨a1, a2, a3⟩, u1, u2, u3⟩ := den_factors hP1 hP2 hz
  have hz0 : 0 < z := by linarith
  have hm0 : (0 : K) < 3 * z ^ 2 := by positivity
  have hA : 0 < (1 + δ) * z ^ 2 - 1 := by linarith
  have hB : 0 < (1 + δ) ^ 2 * z ^ 2 - 1 := by linarith
  have hC : 0 < (1 + δ) ^ 3 * z ^ 2 - 1 := by linarith
  have hn1 : z - 1 ≤ (1 + δ) * z - 1 := by nlinarith
  have hn2 : (1 + δ) * z - 1 ≤ 2 * z := by nlinarith
  have hzl : z ≤ 2 * (z - 1) := by linarith
  have hn0 : 0 ≤ (1 + δ) * z - 1 := by linarith
  set D : K := δ ^ 2 * ((1 + δ) * z ^ 2 - 1) *
      (((1 + δ) ^ 2 * z ^ 2 - 1) * ((1 + δ) ^ 2 * z ^ 2 - 1)) * ((1 + δ) ^ 3 * z ^ 2 - 1)
  have hD : (1 + δ - 1) ^ 2 * ((1 + δ) * z ^ 2 - 1) * ((1 + δ) ^ 2 * z ^ 2 - 1) ^ 2 *
      ((1 + δ) ^ 3 * z ^ 2 - 1) = D := by
    simp only [D]; ring
  have hDu' : IsUnit D := by
    convert hDu using 1; simp only [D]; ring
  have hDpos : 0 < D := by simp only [D]; positivity
  have hDinv_pos : 0 < Ring.inverse D := ring_inverse_pos hDpos hDu'
  have hDcancel : D * Ring.inverse D = 1 := Ring.mul_inverse_cancel _ hDu'
  have hw : (0 : K) < δ * z := mul_pos hδ hz0
  have hz8 : (0 : K) < δ ^ 2 * z ^ 8 := by positivity
  unfold Rcz
  rw [hD]
  constructor
  · have hup := prod4_le (sq_nonneg δ) hA.le (mul_nonneg hB.le hB.le) hC.le le_rfl u1
      (mul_le_mul u2 u2 hB.le (by positivity)) u3
    have hlo : z ^ 2 * 1 * z ^ 4 ≤
        (2 * (z - 1)) ^ 2 * (1 + δ) ^ 2 * (2 * ((1 + δ) * z - 1)) ^ 4 := by
      have e2 := pow_le_pow_left₀ hz0.le hzl 2
      have hzl2 : z ≤ 2 * ((1 + δ) * z - 1) := by linarith
      have e4 := pow_le_pow_left₀ hz0.le hzl2 4
      have hp2 : (1 : K) ≤ (1 + δ) ^ 2 := one_le_pow₀ hP1
      exact mul_le_mul (mul_le_mul e2 hp2 zero_le_one (by positivity)) e4 (by positivity)
        (by positivity)
    have hlo' : z ^ 6 ≤ 64 * ((z - 1) ^ 2 * (1 + δ) ^ 2 * ((1 + δ) * z - 1) ^ 4) := by
      calc z ^ 6 = z ^ 2 * 1 * z ^ 4 := by ring
        _ ≤ (2 * (z - 1)) ^ 2 * (1 + δ) ^ 2 * (2 * ((1 + δ) * z - 1)) ^ 4 := hlo
        _ = 64 * ((z - 1) ^ 2 * (1 + δ) ^ 2 * ((1 + δ) * z - 1) ^ 4) := by ring
    have hk : 0 ≤ 256 * (δ * z) ^ 2 := by positivity
    have hmain : D ≤ 16384 * (δ * z) ^ 2 * ((z - 1) ^ 2 * (1 + δ) ^ 2 * ((1 + δ) * z - 1) ^ 4) := by
      calc D ≤ δ ^ 2 * (2 * z ^ 2) * (4 * z ^ 2 * (4 * z ^ 2)) * (8 * z ^ 2) := hup
        _ = 256 * (δ * z) ^ 2 * z ^ 6 := by ring
        _ ≤ 256 * (δ * z) ^ 2 * (64 * ((z - 1) ^ 2 * (1 + δ) ^ 2 * ((1 + δ) * z - 1) ^ 4)) :=
            mul_le_mul_of_nonneg_left hlo' hk
        _ = 16384 * (δ * z) ^ 2 * ((z - 1) ^ 2 * (1 + δ) ^ 2 * ((1 + δ) * z - 1) ^ 4) := by ring
    have hmul := mul_le_mul_of_nonneg_right hmain hDinv_pos.le
    rw [hDcancel] at hmul
    calc (1 : K) ≤ 16384 * (δ * z) ^ 2 * ((z - 1) ^ 2 * (1 + δ) ^ 2 * ((1 + δ) * z - 1) ^ 4) *
          Ring.inverse D := hmul
      _ = 16384 * (δ * z) ^ 2 * ((z - 1) ^ 2 * (1 + δ) ^ 2 * ((1 + δ) * z - 1) ^ 4 *
          Ring.inverse D) := by ring
  · have hlo := prod4_le (sq_nonneg δ) hm0.le (mul_nonneg hm0.le hm0.le) hm0.le le_rfl a1
      (mul_le_mul a2 a2 hm0.le (by linarith)) a3
    have hup : (z - 1) ^ 2 * (1 + δ) ^ 2 * ((1 + δ) * z - 1) ^ 4 ≤
        z ^ 2 * 4 * (2 * z) ^ 4 := by
      have e2 := pow_le_pow_left₀ (show (0 : K) ≤ z - 1 by linarith only [hz])
        (sub_le_self z zero_le_one) 2
      have e4 := pow_le_pow_left₀ hn0 hn2 4
      have hp2 : (1 + δ) ^ 2 ≤ 4 := by
        have := pow_le_pow_left₀ (show (0 : K) ≤ 1 + δ by linarith only [hδ]) hP2 2
        norm_num at this ⊢; linarith only [this]
      exact mul_le_mul (mul_le_mul e2 hp2 (by positivity) (by positivity)) e4 (by positivity)
        (by positivity)
    have hk : 0 ≤ (δ * z) ^ 2 := sq_nonneg _
    have hlo' : 81 * (δ ^ 2 * z ^ 8) ≤ 256 * D := by
      calc 81 * (δ ^ 2 * z ^ 8)
          = δ ^ 2 * (3 * z ^ 2) * (3 * z ^ 2 * (3 * z ^ 2)) * (3 * z ^ 2) := by ring
        _ ≤ δ ^ 2 * (4 * ((1 + δ) * z ^ 2 - 1)) *
              (4 * ((1 + δ) ^ 2 * z ^ 2 - 1) * (4 * ((1 + δ) ^ 2 * z ^ 2 - 1))) *
              (4 * ((1 + δ) ^ 3 * z ^ 2 - 1)) := hlo
        _ = 256 * D := by simp only [D]; ring
    have hmain : (δ * z) ^ 2 * ((z - 1) ^ 2 * (1 + δ) ^ 2 * ((1 + δ) * z - 1) ^ 4) ≤ 256 * D := by
      calc (δ * z) ^ 2 * ((z - 1) ^ 2 * (1 + δ) ^ 2 * ((1 + δ) * z - 1) ^ 4)
          ≤ (δ * z) ^ 2 * (z ^ 2 * 4 * (2 * z) ^ 4) := mul_le_mul_of_nonneg_left hup hk
        _ = 64 * (δ ^ 2 * z ^ 8) := by ring
        _ ≤ 81 * (δ ^ 2 * z ^ 8) := mul_le_mul_of_nonneg_right (by norm_num) hz8.le
        _ ≤ 256 * D := hlo'
    have hmul := mul_le_mul_of_nonneg_right hmain hDinv_pos.le
    calc (δ * z) ^ 2 * ((z - 1) ^ 2 * (1 + δ) ^ 2 * ((1 + δ) * z - 1) ^ 4 * Ring.inverse D)
        = (δ * z) ^ 2 * ((z - 1) ^ 2 * (1 + δ) ^ 2 * ((1 + δ) * z - 1) ^ 4) * Ring.inverse D := by
            ring
      _ ≤ 256 * D * Ring.inverse D := hmul
      _ = 256 * (D * Ring.inverse D) := by ring
      _ = 256 := by rw [hDcancel, mul_one]

/-- A positive unit that is not finite has an infinitesimal reciprocal. -/
theorem infinitesimal_inv_of_not_finite {w : K} (hw : 0 < w) (hwu : IsUnit w) (h : ¬ IsFinite w) :
    Infinitesimal (Ring.inverse w) := by
  intro n
  have hn : ((n : K) + 1) ≤ w := by
    by_contra hc
    push_neg at hc
    exact h ⟨n + 1, by rw [abs_of_pos hw]; push_cast; exact hc⟩
  have hinv_pos : 0 < Ring.inverse w := ring_inverse_pos hw hwu
  rw [abs_of_pos hinv_pos]
  have hlt : (n : K) * Ring.inverse w < w * Ring.inverse w :=
    mul_lt_mul_of_pos_right (by linarith) hinv_pos
  rwa [Ring.mul_inverse_cancel _ hwu] at hlt

/-- **Band-edge theorem.** For `0 < δ ≤ 1` and `z ≥ 2`, the coupling `Rcz (1+δ) z` is
infinitesimal if and only if `δ·z` is not finite. -/
theorem Rcz_infinitesimal_iff {δ z : K} (hδ : 0 < δ) (hδ1 : δ ≤ 1) (hz : 2 ≤ z)
    (hDu : IsUnit (δ ^ 2 * ((1 + δ) * z ^ 2 - 1) * ((1 + δ) ^ 2 * z ^ 2 - 1) ^ 2 *
      ((1 + δ) ^ 3 * z ^ 2 - 1))) :
    Infinitesimal (Rcz (1 + δ) z) ↔ ¬ IsFinite (δ * z) := by
  obtain ⟨hlo, hup⟩ := Rcz_bounds hδ hδ1 hz hDu
  have hw : (0 : K) < δ * z := mul_pos hδ (by linarith)
  have hR0 : 0 < Rcz (1 + δ) z := by
    by_contra hc
    push_neg at hc
    have : 16384 * (δ * z) ^ 2 * Rcz (1 + δ) z ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (by positivity) hc
    linarith
  constructor
  · rintro hR ⟨n, hn⟩
    rw [abs_of_pos hw] at hn
    have hsq : (δ * z) ^ 2 ≤ (n : K) ^ 2 := pow_le_pow_left₀ hw.le hn.le 2
    have hlo' : 1 ≤ 16384 * (n : K) ^ 2 * Rcz (1 + δ) z := by
      calc (1 : K) ≤ 16384 * (δ * z) ^ 2 * Rcz (1 + δ) z := hlo
        _ ≤ 16384 * (n : K) ^ 2 * Rcz (1 + δ) z := by
            have := mul_le_mul_of_nonneg_left hsq (show (0 : K) ≤ 16384 by norm_num)
            exact mul_le_mul_of_nonneg_right this hR0.le
    have hkey := hR (16384 * n ^ 2)
    rw [abs_of_pos hR0] at hkey
    push_cast at hkey
    linarith
  · intro hnf m
    rw [abs_of_pos hR0]
    have hm1 : (256 * (m : K) + 1) ≤ δ * z := by
      by_contra hc
      push_neg at hc
      exact hnf ⟨256 * m + 1, by rw [abs_of_pos hw]; push_cast; exact hc⟩
    have hm0 : (0 : K) ≤ m := Nat.cast_nonneg m
    have h1 : (1 : K) ≤ δ * z := by linarith
    have hsq : 256 * (m : K) < (δ * z) ^ 2 := by nlinarith
    have hmul : (δ * z) ^ 2 * ((m : K) * Rcz (1 + δ) z) < (δ * z) ^ 2 * 1 := by
      calc (δ * z) ^ 2 * ((m : K) * Rcz (1 + δ) z)
          = (m : K) * ((δ * z) ^ 2 * Rcz (1 + δ) z) := by ring
        _ ≤ (m : K) * 256 := mul_le_mul_of_nonneg_left hup hm0
        _ = 256 * (m : K) := by ring
        _ < (δ * z) ^ 2 := hsq
        _ = (δ * z) ^ 2 * 1 := by ring
    exact lt_of_mul_lt_mul_left hmul (sq_nonneg _)

end Ordered

end QOU.FluidDynamics.QLegendreClassical
