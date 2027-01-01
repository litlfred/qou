import QOU.FluidDynamics.q_ns_qlegendre_norm

/-!
# QOU.FluidDynamics.q_ns_qlegendre_classical_limit — the triad coupling at `q = 1`

Part A of `conj:regularity-breakdown` (beans `qou-pa7n`, `qou-q3dc`). The norm factor
written in `z = P^k` as `nf P z` is `0/0` at `P = 1`. Each difference `P^n − 1` equals
`(P − 1)[n]_P`, so the four factors of `P − 1` cancel and the factor equals a rational function
`nfc P k` (`q_ns_qlegendre_norm`) whose denominator is a product of q-integers. That denominator does not vanish at `P = 1`.
The value at `q = 1` is therefore an evaluation, not a limit. No ε–δ argument is used.

## Results

* `nf_eq_nfc`: `nf P (P^k) = P^{2k+2}[k+1]⁴ / ([2k+1][2k+2]²[2k+3])` over a field
  when `P ≠ 1`.
* `coupling_raise_sq_eq_nfc`: the squared raising coupling of `q_ns_triad_raising_coupling`,
  divided by the two Haar norms, equals, over a commutative ring, `Rc q s := (κ_s q⁻¹)² · nfc(q², s+1)`. That rational
  function is defined at every `q`, including `q = 1`.
* `Rc_one`: `Rc 1 s = (s+1)²(s+2)⁴ / ((2s+3)(2s+4)²(2s+5))`, the classical value.
* `Rc_one_ge`: over an ordered field, `Rc 1 s ≥ (s+1)²/16`. At `q = 1` the normalised squared
  coupling is unbounded in `s` (the amplitude grows linearly). At fixed `q > 1` it decays
  like `q^{−4s}` (closed form in `q_ns_qlegendre_norm`). So the triad transfer from mode `s+1`
  to `s+2` is not uniform in `q` as `q → 1⁺`.
* `Rc_ge`: for every `q ≥ 1`, `Rc q s · q^{4(5s+7)} ≥ (s+1)²/16`. So every mode with
  `q^{20s+28} ≤ 2` keeps a normalised squared coupling `≥ (s+1)²/32`. That window holds
  `s ≈ ln 2/(20 ln q)` modes, and it grows without bound as `q → 1⁺`.
* `Rc_le`: for `q² > 1`, `Rc q s · q^{4s} · (q² − 1)³(q⁴ − 1)²(q⁶ − 1) ≤ q⁸`, so `Rc` decays
  like `q^{−4s}` with a prefactor of order `(q² − 1)^{−6}`.

## Surreal reading: where the triad transfer lives

Put `q² = 1 + δ` with `δ` a positive infinitesimal (`q = 1 + ε`, `δ ≈ 2ε`). The two bounds pin
the band of modes that carry a non-negligible raising coupling:

* if `s·δ` is at most a small standard constant (`(1 + δ)^{10s+14} ≤ 2`), then
  `Rc ≥ (s+1)²/32`, which is infinite once `s` is infinite;
* if `s·δ ≥ 3.5·log(1/δ)` (roughly), then `(1 + δ)^{2s} ≥ δ^{−7}` and `Rc ≤ 12⁻¹δ·(1 + O(δ))`,
  which is infinitesimal.

So the edge `s*` of the coupled band has ω-grade exactly `1` (between `c/δ` and
`C·log(1/δ)/δ`). This is the triad-level counterpart of the grade-1 cap in
`qou_ns_surreal_bridge` (`enstrophy_grade_one_of_dissipation_closure`): above ω-grade `1` (up to the log) the raising
coupling is infinitesimal. Whether infinitely many infinitesimal steps can still move a finite
amount of energy is not decided here; that needs the other velocity modes and the dissipation.

All algebraic. No empirical value enters. Sorry-free.

## Not established

* The sharp location of the peak in `s` for fixed `q`, and a Lean statement of the surreal
  window reading below (it is read off `Rc_ge` and `Rc_le`, not proved as a surreal theorem).
* The factor `1/‖βδ‖²` of `C̃(r)²`, other velocity modes, and Part A itself.
-/

namespace QOU.FluidDynamics.QLegendreClassical

open Finset
open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2
open QOU.FluidDynamics.TriadRaising QOU.FluidDynamics.QLegendreNorm

section Ring

variable {K : Type*} [CommRing K] (q : Kˣ)

local notation "qi" => (((q⁻¹ : Kˣ) : K))
local notation "PP" => ((q : K) * q)

/-- The normalised squared raising coupling, as a rational function of `q` defined at `q = 1`. -/
noncomputable def Rc (s : ℕ) : K := (kap q s * qi) ^ 2 * nfc PP (s + 1)

open QOU.FluidDynamics.HaarFieldInvariance in
/-- **The normalised squared raising coupling equals `Rc`**, over a commutative ring in which
every `[n]_{q²}`, `n ≥ 1`, is a unit: `C_s² = Rc q s · ‖p_{s+2}‖² ‖p_{s+1}‖²`. -/
theorem coupling_raise_sq_eq_nfc (hu : ∀ n : ℕ, IsUnit (jk PP (n + 1))) (s : ℕ) :
    haarState q (ev q (jacobiPoly q (s + 2)) *
        ((β q * δ q) * fieldPlus q (ev q (jacobiPoly q (s + 1))))) ^ 2 =
      Rc q s *
        haarState q (ev q (jacobiPoly q (s + 2)) * ev q (jacobiPoly q (s + 2))) *
        haarState q (ev q (jacobiPoly q (s + 1)) * ev q (jacobiPoly q (s + 1))) := by
  rw [coupling_raise_sq q hu, Rc]

theorem jk_one_eq (n : ℕ) : jk (1 : K) n = n := by simp [jk]

/-- **The classical value**, over a commutative ring:
`Rc 1 s = (s+1)²(s+2)⁴ / ((2s+3)(2s+4)²(2s+5))`. -/
theorem Rc_one_ring (s : ℕ) :
    Rc (1 : Kˣ) s = ((s : K) + 1) ^ 2 * ((s : K) + 2) ^ 4 *
      Ring.inverse ((2 * (s : K) + 3) * (2 * (s : K) + 4) ^ 2 * (2 * (s : K) + 5)) := by
  simp only [Rc, nfc, kap, Units.val_one, inv_one, one_mul, one_pow, mul_one, jk_one_eq]
  push_cast
  rw [show (2 * ((s : K) + 1) + 1) * (2 * ((s : K) + 1) + 2) ^ 2 * (2 * ((s : K) + 1) + 3) =
    (2 * (s : K) + 3) * (2 * (s : K) + 4) ^ 2 * (2 * (s : K) + 5) by ring]
  ring

end Ring

variable {K : Type*} [CommRing K]

private theorem inverse_pos_of_pos_unit [LinearOrder K] [IsStrictOrderedRing K]
    {a : K} (hu : IsUnit a) (ha : 0 < a) : 0 < Ring.inverse a := by
  have h1 : a * Ring.inverse a = 1 := Ring.mul_inverse_cancel a hu
  by_contra h
  push_neg at h
  have : a * Ring.inverse a ≤ 0 := mul_nonpos_of_nonneg_of_nonpos ha.le h
  linarith

private theorem le_mul_inverse_iff [LinearOrder K] [IsStrictOrderedRing K]
    {a b d : K} (hu : IsUnit d) (hd : 0 < d) :
    a ≤ b * Ring.inverse d ↔ a * d ≤ b := by
  have h1 : d * Ring.inverse d = 1 := Ring.mul_inverse_cancel d hu
  constructor
  · intro h
    have hm := mul_le_mul_of_nonneg_right h hd.le
    calc a * d ≤ b * Ring.inverse d * d := hm
      _ = b * (d * Ring.inverse d) := by ring
      _ = b := by rw [h1, mul_one]
  · intro h
    have hinv : 0 < Ring.inverse d := inverse_pos_of_pos_unit hu hd
    have hm := mul_le_mul_of_nonneg_right h hinv.le
    calc a = a * (d * Ring.inverse d) := by rw [h1, mul_one]
      _ = a * d * Ring.inverse d := by ring
      _ ≤ b * Ring.inverse d := hm

private theorem mul_inverse_le_iff [LinearOrder K] [IsStrictOrderedRing K]
    {a b d : K} (hu : IsUnit d) (hd : 0 < d) :
    a * Ring.inverse d ≤ b ↔ a ≤ b * d := by
  have h1 : d * Ring.inverse d = 1 := Ring.mul_inverse_cancel d hu
  constructor
  · intro h
    have hm := mul_le_mul_of_nonneg_right h hd.le
    calc a = a * (d * Ring.inverse d) := by rw [h1, mul_one]
      _ = a * Ring.inverse d * d := by ring
      _ ≤ b * d := hm
  · intro h
    have hinv : 0 < Ring.inverse d := inverse_pos_of_pos_unit hu hd
    have hm := mul_le_mul_of_nonneg_right h hinv.le
    calc a * Ring.inverse d ≤ b * d * Ring.inverse d := hm
      _ = b * (d * Ring.inverse d) := by ring
      _ = b := by rw [h1, mul_one]

theorem pow_sub_one_eq (P : K) (n : ℕ) : P ^ n - 1 = jk P n * (P - 1) :=
  (geom_sum_mul P n).symm

/-- The norm ratio in terms of `z = P^k`, using `Ring.inverse`:
`P² z² (P z − 1)⁴ · ((P z² − 1)(P² z² − 1)²(P³ z² − 1))⁻¹`. -/
noncomputable def nf (P z : K) : K :=
  P ^ 2 * z ^ 2 * (P * z - 1) ^ 4 *
    Ring.inverse ((P * z ^ 2 - 1) * (P ^ 2 * z ^ 2 - 1) ^ 2 * (P ^ 3 * z ^ 2 - 1))

theorem nf_eq_nfc {P : K} (h1 : IsUnit (P - 1)) (k : ℕ) : nf P (P ^ k) = nfc P k := by
  have e1 : P * P ^ k - 1 = jk P (k + 1) * (P - 1) := by
    rw [← pow_sub_one_eq, pow_succ, mul_comm]
  have e2 : P * (P ^ k) ^ 2 - 1 = jk P (2 * k + 1) * (P - 1) := by
    rw [← pow_sub_one_eq]; ring
  have e3 : P ^ 2 * (P ^ k) ^ 2 - 1 = jk P (2 * k + 2) * (P - 1) := by
    rw [← pow_sub_one_eq]; ring
  have e4 : P ^ 3 * (P ^ k) ^ 2 - 1 = jk P (2 * k + 3) * (P - 1) := by
    rw [← pow_sub_one_eq]; ring
  obtain ⟨u, hu⟩ := h1
  have hpow : (P - 1) ^ 4 = ((u ^ 4 : Kˣ) : K) := by rw [← hu, Units.val_pow_eq_pow_val]
  have hden : (P * (P ^ k) ^ 2 - 1) * (P ^ 2 * (P ^ k) ^ 2 - 1) ^ 2 * (P ^ 3 * (P ^ k) ^ 2 - 1) =
      (jk P (2 * k + 1) * jk P (2 * k + 2) ^ 2 * jk P (2 * k + 3)) * ((u ^ 4 : Kˣ) : K) := by
    rw [e2, e3, e4, ← hpow]; ring
  have hnum : P ^ 2 * (P ^ k) ^ 2 * (P * P ^ k - 1) ^ 4 =
      (P ^ (2 * k + 2) * jk P (k + 1) ^ 4) * ((u ^ 4 : Kˣ) : K) := by
    rw [e1, ← hpow]; ring
  rw [nf, nfc, hden, hnum]
  by_cases hD : IsUnit (jk P (2 * k + 1) * jk P (2 * k + 2) ^ 2 * jk P (2 * k + 3))
  · obtain ⟨v, hv⟩ := hD
    rw [← hv, ← Units.val_mul, Ring.inverse_unit, Ring.inverse_unit, mul_inv_rev, Units.val_mul]
    have hu4 : ((u ^ 4 : Kˣ) : K) * (((u ^ 4)⁻¹ : Kˣ) : K) = 1 := Units.mul_inv (u ^ 4)
    linear_combination (P ^ (2 * k + 2) * jk P (k + 1) ^ 4 * ((v⁻¹ : Kˣ) : K)) * hu4
  · have hD' : ¬ IsUnit ((jk P (2 * k + 1) * jk P (2 * k + 2) ^ 2 * jk P (2 * k + 3)) * ((u ^ 4 : Kˣ) : K)) := by
      intro h
      exact hD (isUnit_of_mul_isUnit_left h)
    rw [Ring.inverse_non_unit _ hD, Ring.inverse_non_unit _ hD', mul_zero, mul_zero]

variable (q : Kˣ)

local notation "qi" => (((q⁻¹ : Kˣ) : K))
local notation "PP" => ((q : K) * q)

section Ordered

variable [LinearOrder K] [IsStrictOrderedRing K]

/-- **At `q = 1` the normalised squared coupling is unbounded (cleared):**
`(s+1)² ≤ 16 · Rc 1 s`, over any strictly ordered commutative ring where the denominator
`(2s+3)(2s+4)²(2s+5)` is a unit. -/
theorem Rc_one_ge_cleared (s : ℕ)
    (hu : IsUnit ((2 * (s : K) + 3) * (2 * (s : K) + 4) ^ 2 * (2 * (s : K) + 5))) :
    ((s : K) + 1) ^ 2 ≤ 16 * Rc (1 : Kˣ) s := by
  rw [Rc_one_ring]
  have hs : (0 : K) ≤ s := Nat.cast_nonneg s
  have d1 : 0 < 2 * (s : K) + 3 := by linarith
  have d2 : 0 < 2 * (s : K) + 4 := by linarith
  have d3 : 0 < 2 * (s : K) + 5 := by linarith
  have hd : 0 < (2 * (s : K) + 3) * (2 * (s : K) + 4) ^ 2 * (2 * (s : K) + 5) := by positivity
  rw [← mul_assoc, le_mul_inverse_iff hu hd]
  have key : (2 * (s : K) + 3) * (2 * (s : K) + 5) ≤ 4 * ((s : K) + 2) ^ 2 := by nlinarith
  have hA : 0 ≤ ((s : K) + 1) ^ 2 * (2 * (s : K) + 4) ^ 2 := by positivity
  have : (2 * (s : K) + 4) ^ 2 = 4 * ((s : K) + 2) ^ 2 := by ring
  nlinarith [mul_le_mul_of_nonneg_left key hA]

/-! ## A lower bound uniform in `q ≥ 1` -/

theorem jk_ge_of_one_le {P : K} (hP : 1 ≤ P) (n : ℕ) : (n : K) ≤ jk P n := by
  induction n with
  | zero => simp
  | succ n ih => rw [jk_succ]; push_cast; linarith [one_le_pow₀ (n := n) hP]

theorem jk_le_of_one_le {P : K} (hP : 1 ≤ P) (n : ℕ) :
    jk P (n + 1) ≤ ((n : K) + 1) * P ^ n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [jk_succ]; push_cast
    have h1 : P ^ n ≤ P ^ (n + 1) := pow_le_pow_right₀ hP (Nat.le_succ n)
    have h0 : (0 : K) ≤ (n : K) + 1 := by positivity
    nlinarith [mul_le_mul_of_nonneg_left h1 h0]

theorem nfc_ge_cleared {P : K} (hP : 1 ≤ P) (k : ℕ)
    (hu : IsUnit (jk P (2 * k + 1) * jk P (2 * k + 2) ^ 2 * jk P (2 * k + 3))) :
    ((k : K) + 1) ^ 4 ≤
      ((2 * (k : K) + 1) * (2 * (k : K) + 2) ^ 2 * (2 * (k : K) + 3)) * (nfc P k * P ^ (8 * k + 4)) := by
  have hP0 : 0 < P := lt_of_lt_of_le one_pos hP
  have hk : (0 : K) ≤ k := Nat.cast_nonneg k
  have c1 : jk P (2 * k + 1) ≤ (2 * (k : K) + 1) * P ^ (2 * k) := by
    have := jk_le_of_one_le hP (2 * k); push_cast at this; exact this
  have c2 : jk P (2 * k + 2) ≤ (2 * (k : K) + 2) * P ^ (2 * k + 1) := by
    have := jk_le_of_one_le hP (2 * k + 1); push_cast at this
    rw [show 2 * k + 1 + 1 = 2 * k + 2 by ring] at this; linarith
  have c3 : jk P (2 * k + 3) ≤ (2 * (k : K) + 3) * P ^ (2 * k + 2) := by
    have := jk_le_of_one_le hP (2 * k + 2); push_cast at this
    rw [show 2 * k + 2 + 1 = 2 * k + 3 by ring] at this; linarith
  have l1 : (2 * (k : K) + 1) ≤ jk P (2 * k + 1) := by
    have := jk_ge_of_one_le hP (2 * k + 1); push_cast at this; exact this
  have l2 : (2 * (k : K) + 2) ≤ jk P (2 * k + 2) := by
    have := jk_ge_of_one_le hP (2 * k + 2); push_cast at this; exact this
  have l3 : (2 * (k : K) + 3) ≤ jk P (2 * k + 3) := by
    have := jk_ge_of_one_le hP (2 * k + 3); push_cast at this; exact this
  have b : (k : K) + 1 ≤ jk P (k + 1) := by
    have := jk_ge_of_one_le hP (k + 1); push_cast at this; exact this
  have e : 1 ≤ P ^ (2 * k + 2) := one_le_pow₀ hP
  set C1 := jk P (2 * k + 1); set C2 := jk P (2 * k + 2); set C3 := jk P (2 * k + 3)
  set B := jk P (k + 1)
  have hC1 : 0 < C1 := by linarith
  have hC2 : 0 < C2 := by linarith
  have hC3 : 0 < C3 := by linarith
  have hDpos : 0 < C1 * C2 ^ 2 * C3 := by positivity
  rw [nfc, show ((2 * (k : K) + 1) * (2 * (k : K) + 2) ^ 2 * (2 * (k : K) + 3)) *
        (P ^ (2 * k + 2) * B ^ 4 * Ring.inverse (C1 * C2 ^ 2 * C3) * P ^ (8 * k + 4)) =
      (((2 * (k : K) + 1) * (2 * (k : K) + 2) ^ 2 * (2 * (k : K) + 3)) * P ^ (2 * k + 2) * B ^ 4 *
        P ^ (8 * k + 4)) * Ring.inverse (C1 * C2 ^ 2 * C3) by ring,
    le_mul_inverse_iff hu hDpos]
  have hC : C1 * C2 ^ 2 * C3 ≤
      (2 * (k : K) + 1) * (2 * (k : K) + 2) ^ 2 * (2 * (k : K) + 3) * P ^ (8 * k + 4) := by
    calc C1 * C2 ^ 2 * C3
        ≤ ((2 * (k : K) + 1) * P ^ (2 * k)) * ((2 * (k : K) + 2) * P ^ (2 * k + 1)) ^ 2 *
            ((2 * (k : K) + 3) * P ^ (2 * k + 2)) := by gcongr
      _ = _ := by ring
  calc ((k : K) + 1) ^ 4 * (C1 * C2 ^ 2 * C3)
      ≤ ((k : K) + 1) ^ 4 *
          ((2 * (k : K) + 1) * (2 * (k : K) + 2) ^ 2 * (2 * (k : K) + 3) * P ^ (8 * k + 4)) := by
        gcongr
    _ ≤ B ^ 4 *
          ((2 * (k : K) + 1) * (2 * (k : K) + 2) ^ 2 * (2 * (k : K) + 3) * P ^ (8 * k + 4)) := by
        gcongr
    _ ≤ (2 * (k : K) + 1) * (2 * (k : K) + 2) ^ 2 * (2 * (k : K) + 3) * P ^ (2 * k + 2) * B ^ 4 *
          P ^ (8 * k + 4) := by
        have h0 : 0 ≤ B ^ 4 *
            ((2 * (k : K) + 1) * (2 * (k : K) + 2) ^ 2 * (2 * (k : K) + 3) * P ^ (8 * k + 4)) := by
          positivity
        nlinarith [mul_le_mul_of_nonneg_right e h0]

/-- **Uniform lower bound for `q ≥ 1` (cleared):**
`(s+1)² ≤ 16 · Rc q s · q^{4(5s+7)}`, over any strictly ordered commutative ring where the
three `q`-integer factors in the denominator of `nfc (q²) (s+1)` are units. -/
theorem Rc_ge_cleared (hq : 1 ≤ (q : K)) (s : ℕ)
    (hu : IsUnit (jk PP (2 * (s + 1) + 1) * jk PP (2 * (s + 1) + 2) ^ 2 * jk PP (2 * (s + 1) + 3))) :
    ((s : K) + 1) ^ 2 ≤ 16 * (Rc q s * ((q : K) * q) ^ (10 * s + 14)) := by
  have hP : 1 ≤ (q : K) * q := one_le_mul_of_one_le_of_one_le hq hq
  have hqq : qi * (q : K) = 1 := by simp
  have hA : (kap q s * qi) ^ 2 * ((q : K) * q) ^ (2 * s + 2) = jk ((q : K) * q) (s + 1) ^ 2 := by
    unfold kap
    rw [show (qi * jk ((q : K) * q) (s + 1) * (qi * qi) ^ s * qi) ^ 2 * ((q : K) * q) ^ (2 * s + 2)
        = jk ((q : K) * q) (s + 1) ^ 2 * (qi * q) ^ (4 * s + 4) by ring, hqq, one_pow, mul_one]
  have hsplit : Rc q s * ((q : K) * q) ^ (10 * s + 14) =
      jk ((q : K) * q) (s + 1) ^ 2 * (nfc PP (s + 1) * PP ^ (8 * (s + 1) + 4)) := by
    rw [← hA, Rc, show 10 * s + 14 = (2 * s + 2) + (8 * (s + 1) + 4) by ring, pow_add]; ring
  rw [hsplit]
  have hb := jk_ge_of_one_le hP (s + 1); push_cast at hb
  have hn := nfc_ge_cleared hP (s + 1) hu; push_cast at hn
  have hs : (0 : K) ≤ s := Nat.cast_nonneg s
  set D : K := (2 * ((s : K) + 1) + 1) * (2 * ((s : K) + 1) + 2) ^ 2 * (2 * ((s : K) + 1) + 3)
  have hD : 0 < D := by positivity
  have hD_le : D ≤ 16 * ((s : K) + 1 + 1) ^ 4 := by
    have h1 : (2 * ((s : K) + 1) + 1) * (2 * ((s : K) + 1) + 3) ≤ 4 * ((s : K) + 1 + 1) ^ 2 := by nlinarith
    have h2 : (2 * ((s : K) + 1) + 2) ^ 2 = 4 * ((s : K) + 1 + 1) ^ 2 := by ring
    have h3 : 0 ≤ (2 * ((s : K) + 1) + 2) ^ 2 := by positivity
    nlinarith [mul_le_mul_of_nonneg_right h1 h3]
  have hsq : ((s : K) + 1) ^ 2 ≤ jk PP (s + 1) ^ 2 := pow_le_pow_left₀ (by linarith) hb 2
  have hn0 : 0 ≤ nfc PP (s + 1) * PP ^ (8 * (s + 1) + 4) := by
    have h1 : 0 < ((s : K) + 1 + 1) ^ 4 := by positivity
    have h2 : 0 < D * (nfc PP (s + 1) * PP ^ (8 * (s + 1) + 4)) := lt_of_lt_of_le h1 hn
    exact (pos_of_mul_pos_right h2 hD.le).le
  have hstep : D * ((s : K) + 1) ^ 2 ≤ D * (16 * (jk PP (s + 1) ^ 2 * (nfc PP (s + 1) * PP ^ (8 * (s + 1) + 4)))) := by
    calc D * ((s : K) + 1) ^ 2
        ≤ (16 * ((s : K) + 1 + 1) ^ 4) * ((s : K) + 1) ^ 2 := by gcongr
      _ = 16 * (((s : K) + 1) ^ 2 * ((s : K) + 1 + 1) ^ 4) := by ring
      _ ≤ 16 * (jk PP (s + 1) ^ 2 * (D * (nfc PP (s + 1) * PP ^ (8 * (s + 1) + 4)))) := by gcongr
      _ = D * (16 * (jk PP (s + 1) ^ 2 * (nfc PP (s + 1) * PP ^ (8 * (s + 1) + 4)))) := by ring
  exact le_of_mul_le_mul_left hstep hD

/-! ## A matching upper bound for `q² > 1` -/

theorem sq_sub_one_ge (a : K) {z : K} (hz : 1 ≤ z) : (a - 1) * z ^ 2 ≤ a * z ^ 2 - 1 := by
  have : 1 ≤ z ^ 2 := one_le_pow₀ hz
  nlinarith

theorem nf_pos_of_one_lt {P z : K} (hP : 1 < P) (hz : 1 ≤ z)
    (hu : IsUnit ((P * z ^ 2 - 1) * (P ^ 2 * z ^ 2 - 1) ^ 2 * (P ^ 3 * z ^ 2 - 1))) :
    0 < nf P z := by
  have hP0 : 0 < P := lt_trans one_pos hP
  have hz0 : 0 < z := lt_of_lt_of_le one_pos hz
  have hz2 : 1 ≤ z ^ 2 := one_le_pow₀ hz
  have hP2 : 1 < P ^ 2 := one_lt_pow₀ hP (by norm_num)
  have hP3 : 1 < P ^ 3 := one_lt_pow₀ hP (by norm_num)
  have a1 : 0 < P * z - 1 := by nlinarith
  have a2 : 0 < P * z ^ 2 - 1 := by nlinarith
  have a3 : 0 < P ^ 2 * z ^ 2 - 1 := by nlinarith
  have a4 : 0 < P ^ 3 * z ^ 2 - 1 := by nlinarith
  have hD : 0 < (P * z ^ 2 - 1) * (P ^ 2 * z ^ 2 - 1) ^ 2 * (P ^ 3 * z ^ 2 - 1) := by positivity
  have hinv := inverse_pos_of_pos_unit hu hD
  unfold nf
  positivity

theorem nf_le {P z : K} (hP : 1 < P) (hz : 1 ≤ z)
    (hu : IsUnit ((P * z ^ 2 - 1) * (P ^ 2 * z ^ 2 - 1) ^ 2 * (P ^ 3 * z ^ 2 - 1))) :
    nf P z * ((P - 1) * (P ^ 2 - 1) ^ 2 * (P ^ 3 - 1)) * z ^ 2 ≤ P ^ 6 := by
  have hP0 : 0 < P := lt_trans one_pos hP
  have hz0 : 0 < z := lt_of_lt_of_le one_pos hz
  have hP2 : 1 < P ^ 2 := one_lt_pow₀ hP (by norm_num)
  have hP3 : 1 < P ^ 3 := one_lt_pow₀ hP (by norm_num)
  have g1 := sq_sub_one_ge P hz
  have g2 := sq_sub_one_ge (P ^ 2) hz
  have g3 := sq_sub_one_ge (P ^ 3) hz
  have p1 : 0 < (P - 1) * z ^ 2 := by have := sub_pos.mpr hP; positivity
  have p2 : 0 < (P ^ 2 - 1) * z ^ 2 := by have := sub_pos.mpr hP2; positivity
  have p3 : 0 < (P ^ 3 - 1) * z ^ 2 := by have := sub_pos.mpr hP3; positivity
  have a1 : 0 ≤ P * z - 1 := by nlinarith
  have hnum : P ^ 2 * z ^ 2 * (P * z - 1) ^ 4 ≤ P ^ 6 * z ^ 6 := by
    have : (P * z - 1) ^ 4 ≤ (P * z) ^ 4 := pow_le_pow_left₀ a1 (by linarith) 4
    have h0 : 0 ≤ P ^ 2 * z ^ 2 := by positivity
    nlinarith [mul_le_mul_of_nonneg_left this h0]
  have hden : ((P - 1) * z ^ 2) * ((P ^ 2 - 1) * z ^ 2) ^ 2 * ((P ^ 3 - 1) * z ^ 2) ≤
      (P * z ^ 2 - 1) * (P ^ 2 * z ^ 2 - 1) ^ 2 * (P ^ 3 * z ^ 2 - 1) := by
    have n1 : 0 ≤ P * z ^ 2 - 1 := by linarith
    have n2 : 0 ≤ P ^ 2 * z ^ 2 - 1 := by linarith
    have n3 : 0 ≤ P ^ 3 * z ^ 2 - 1 := by linarith
    gcongr
  have hD : 0 < (P * z ^ 2 - 1) * (P ^ 2 * z ^ 2 - 1) ^ 2 * (P ^ 3 * z ^ 2 - 1) :=
    lt_of_lt_of_le (by positivity) hden
  have hc : 0 < (P - 1) * (P ^ 2 - 1) ^ 2 * (P ^ 3 - 1) := by
    have := sub_pos.mpr hP; have := sub_pos.mpr hP2; have := sub_pos.mpr hP3; positivity
  unfold nf
  rw [show P ^ 2 * z ^ 2 * (P * z - 1) ^ 4 *
        Ring.inverse ((P * z ^ 2 - 1) * (P ^ 2 * z ^ 2 - 1) ^ 2 * (P ^ 3 * z ^ 2 - 1)) *
        ((P - 1) * (P ^ 2 - 1) ^ 2 * (P ^ 3 - 1)) * z ^ 2 =
      (P ^ 2 * z ^ 2 * (P * z - 1) ^ 4 * ((P - 1) * (P ^ 2 - 1) ^ 2 * (P ^ 3 - 1)) * z ^ 2) *
        Ring.inverse ((P * z ^ 2 - 1) * (P ^ 2 * z ^ 2 - 1) ^ 2 * (P ^ 3 * z ^ 2 - 1)) by ring,
    mul_inverse_le_iff hu hD]
  calc P ^ 2 * z ^ 2 * (P * z - 1) ^ 4 * ((P - 1) * (P ^ 2 - 1) ^ 2 * (P ^ 3 - 1)) * z ^ 2
      ≤ P ^ 6 * z ^ 6 * ((P - 1) * (P ^ 2 - 1) ^ 2 * (P ^ 3 - 1)) * z ^ 2 := by gcongr
    _ = P ^ 6 * (((P - 1) * z ^ 2) * ((P ^ 2 - 1) * z ^ 2) ^ 2 * ((P ^ 3 - 1) * z ^ 2)) := by
        ring
    _ ≤ P ^ 6 * ((P * z ^ 2 - 1) * (P ^ 2 * z ^ 2 - 1) ^ 2 * (P ^ 3 * z ^ 2 - 1)) := by
        gcongr

/-- **Upper bound for `q² > 1`:**
`Rc q s · q^{4s} · (q² − 1)³(q⁴ − 1)²(q⁶ − 1) ≤ q⁸`, over any strictly ordered commutative ring
where `q² - 1` and the denominator of `nf (q²) ((q²)^{s+1})` are units. -/
theorem Rc_le (hq : 1 < (q : K) * q) (h1 : IsUnit (PP - 1)) (s : ℕ)
    (hu : IsUnit ((PP * (PP ^ (s + 1)) ^ 2 - 1) * (PP ^ 2 * (PP ^ (s + 1)) ^ 2 - 1) ^ 2 *
      (PP ^ 3 * (PP ^ (s + 1)) ^ 2 - 1))) :
    Rc q s * ((q : K) * q) ^ (2 * s) *
        ((PP - 1) ^ 3 * (PP ^ 2 - 1) ^ 2 * (PP ^ 3 - 1)) ≤ PP ^ 4 := by
  have hP0 : 0 < PP := lt_trans one_pos hq
  have hqq : qi * (q : K) = 1 := by simp
  have hA : (kap q s * qi) ^ 2 * PP ^ (2 * s + 2) = jk PP (s + 1) ^ 2 := by
    unfold kap
    rw [show (qi * jk PP (s + 1) * (qi * qi) ^ s * qi) ^ 2 * PP ^ (2 * s + 2)
        = jk PP (s + 1) ^ 2 * (qi * q) ^ (4 * s + 4) by ring, hqq, one_pow, mul_one]
  set z := PP ^ (s + 1) with hzdef
  have hz : 1 ≤ z := one_le_pow₀ hq.le
  have hj : jk PP (s + 1) * (PP - 1) ≤ z := by
    rw [← pow_sub_one_eq]; linarith
  have hj0 : 0 ≤ jk PP (s + 1) := le_trans (Nat.cast_nonneg _) (jk_ge_of_one_le hq.le (s + 1))
  have hn := nf_le hq hz hu
  have hnf0 : 0 ≤ nf PP z := (nf_pos_of_one_lt hq hz hu).le
  have hc0 : 0 ≤ (PP - 1) * (PP ^ 2 - 1) ^ 2 * (PP ^ 3 - 1) := by
    have := sub_pos.mpr hq
    have := sub_pos.mpr (one_lt_pow₀ hq (n := 2) (by norm_num))
    have := sub_pos.mpr (one_lt_pow₀ hq (n := 3) (by norm_num)); positivity
  have key : Rc q s * PP ^ (2 * s) * ((PP - 1) ^ 3 * (PP ^ 2 - 1) ^ 2 * (PP ^ 3 - 1)) * PP ^ 2 =
      (jk PP (s + 1) * (PP - 1)) ^ 2 *
        (nf PP z * ((PP - 1) * (PP ^ 2 - 1) ^ 2 * (PP ^ 3 - 1))) := by
    rw [Rc, ← nf_eq_nfc h1 (s + 1), ← hzdef,
      show (jk PP (s + 1) * (PP - 1)) ^ 2 = jk PP (s + 1) ^ 2 * (PP - 1) ^ 2 by ring, ← hA]
    ring
  have hsq : (jk PP (s + 1) * (PP - 1)) ^ 2 ≤ z ^ 2 :=
    pow_le_pow_left₀ (mul_nonneg hj0 (sub_pos.mpr hq).le) hj 2
  have hzP : z ^ 2 = PP ^ (2 * s) * PP ^ 2 := by rw [hzdef]; ring
  have hfin : Rc q s * PP ^ (2 * s) * ((PP - 1) ^ 3 * (PP ^ 2 - 1) ^ 2 * (PP ^ 3 - 1)) * PP ^ 2
      ≤ PP ^ 4 * PP ^ 2 := by
    rw [key]
    calc (jk PP (s + 1) * (PP - 1)) ^ 2 * (nf PP z * ((PP - 1) * (PP ^ 2 - 1) ^ 2 * (PP ^ 3 - 1)))
        ≤ z ^ 2 * (nf PP z * ((PP - 1) * (PP ^ 2 - 1) ^ 2 * (PP ^ 3 - 1))) := by
          gcongr
      _ = nf PP z * ((PP - 1) * (PP ^ 2 - 1) ^ 2 * (PP ^ 3 - 1)) * z ^ 2 := by ring
      _ ≤ PP ^ 6 := hn
      _ = PP ^ 4 * PP ^ 2 := by ring
  exact le_of_mul_le_mul_right hfin (by positivity)

end Ordered

end QOU.FluidDynamics.QLegendreClassical
