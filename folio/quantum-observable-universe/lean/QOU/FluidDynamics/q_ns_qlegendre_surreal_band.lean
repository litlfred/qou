import QOU.FluidDynamics.q_ns_qlegendre_recurrence
import QOU.FluidDynamics.q_ns_qlegendre_band_edge
import QOU.FluidDynamics.q_ns_qlegendre_classical_limit
import QOU.FluidDynamics.surreal_enstrophy_finite_modes

/-!
# QOU.FluidDynamics.q_ns_qlegendre_surreal_band — the coupled band at an infinitesimal `q − 1`

Work over a linearly ordered field `K` that may be non-archimedean (a surreal line), with
`q = 1 + δ` and `δ` a positive infinitesimal in the sense of
`QOU.FluidDynamics.Infinitesimal` (`n·|δ| < 1` for every natural `n`).

**Main result** (`Rc_ge_of_infinitesimal`). For **every** mode `s : ℕ`,
`Rc q s ≥ (s+1)²/32`. So no standard mode is decoupled: the normalised squared raising
coupling at `q = 1 + δ` is bounded below, mode by mode, by half of the bound that holds at
`q = 1` (`Rc_one_ge`), and in particular it is never infinitesimal
(`Rc_not_infinitesimal`) and is unbounded in `s`.

**What this means for the surreal blowup picture.** Over the standard indices `s : ℕ` the
`q = 1 + δ` coupling behaves classically. Any cutoff of the coupled band (where the coupling
becomes infinitesimal) therefore sits at an *infinite* index, of order `log(1/δ)/δ`; that index
is not a natural number and is not reachable by `s : ℕ`. Locating it needs hypernatural
indices, which this file does not introduce. The file asserts nothing about the
`N → ∞` limit, about energy transfer, or about the classical PDE.

On an archimedean `K` (e.g. `ℝ`) the only infinitesimal is `0`, so `q = 1` and the theorem
reduces to a weakening of `Rc_one_ge`.

## References
- [leitner2026] fluid-dynamics/regularity-breakdown (Part A); appendix-surreals/
  surreal-blowup-calculus; QOU/FluidDynamics/q_ns_qlegendre_classical_limit (`Rc_ge`);
  QOU/FluidDynamics/surreal_enstrophy_finite_modes (infinitesimal calculus).
-/

namespace QOU.FluidDynamics.QLegendreClassical

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

open QOU.FluidDynamics

/-- Powers of `1 + δ` deviate from `1` by an infinitesimal (fixed exponent). -/
theorem pow_one_add_infinitesimal {δ : K} (hδ : Infinitesimal δ) (j : ℕ) :
    Infinitesimal ((1 + δ) ^ j - 1) := by
  have h := pow_one_sub_infinitesimal hδ.neg j
  simpa [sub_neg_eq_add] using h

omit [IsStrictOrderedRing K] in
/-- An infinitesimal is below `1` in absolute value. -/
theorem abs_lt_one_of_infinitesimal {x : K} (hx : Infinitesimal x) : |x| < 1 := by
  simpa using hx 1

/-- **Every standard mode stays coupled at `q = 1 + δ`.** If `q − 1` is infinitesimal and
`q ≥ 1`, then `32 · Rc q s ≥ (s+1)²` for every `s : ℕ`. -/
theorem Rc_ge_of_infinitesimal (q : Kˣ) (hq : 1 ≤ (q : K))
    (hδ : Infinitesimal ((q : K) - 1)) (s : ℕ)
    (hu : IsUnit (QOU.AlgebraicSubstrate.OqSU2.jk ((q : K) * q) (2 * (s + 1) + 1) *
      QOU.AlgebraicSubstrate.OqSU2.jk ((q : K) * q) (2 * (s + 1) + 2) ^ 2 *
      QOU.AlgebraicSubstrate.OqSU2.jk ((q : K) * q) (2 * (s + 1) + 3))) :
    ((s : K) + 1) ^ 2 ≤ 32 * Rc q s := by
  have h : ((s : K) + 1) ^ 2 ≤ 16 * (Rc q s * ((q : K) * q) ^ (10 * s + 14)) := by
    linarith [Rc_ge_cleared q hq s hu]
  set X : K := ((q : K) * q) ^ (10 * s + 14) with hX
  have hXeq : X = (1 + ((q : K) - 1)) ^ (2 * (10 * s + 14)) := by
    rw [hX, ← sq, ← pow_mul]; ring_nf
  have hX1 : |X - 1| < 1 := by
    rw [hXeq]; exact abs_lt_one_of_infinitesimal (pow_one_add_infinitesimal hδ _)
  have hXlt : X < 2 := by linarith [le_abs_self (X - 1)]
  have hP : 1 ≤ (q : K) * q := one_le_mul_of_one_le_of_one_le hq hq
  have hXpos : 0 < X := by rw [hX]; exact pow_pos (by linarith) _
  have hpos : (0 : K) < ((s : K) + 1) ^ 2 := by positivity
  have hRpos : 0 < Rc q s := by
    by_contra hc
    push_neg at hc
    have : Rc q s * X ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hc hXpos.le
    linarith
  have : Rc q s * X ≤ Rc q s * 2 := mul_le_mul_of_nonneg_left hXlt.le hRpos.le
  linarith

/-- **No standard mode is infinitesimally coupled.** Under the same hypotheses, `Rc q s` is
not infinitesimal for any `s : ℕ`. -/
theorem Rc_not_infinitesimal (q : Kˣ) (hq : 1 ≤ (q : K))
    (hδ : Infinitesimal ((q : K) - 1)) (s : ℕ)
    (hu : IsUnit (QOU.AlgebraicSubstrate.OqSU2.jk ((q : K) * q) (2 * (s + 1) + 1) *
      QOU.AlgebraicSubstrate.OqSU2.jk ((q : K) * q) (2 * (s + 1) + 2) ^ 2 *
      QOU.AlgebraicSubstrate.OqSU2.jk ((q : K) * q) (2 * (s + 1) + 3))) :
    ¬ Infinitesimal (Rc q s) := by
  intro hR
  have hge := Rc_ge_of_infinitesimal q hq hδ s hu
  have hs : (1 : K) ≤ ((s : K) + 1) ^ 2 := by
    have : (1 : K) ≤ (s : K) + 1 := by linarith [(Nat.cast_nonneg s : (0 : K) ≤ s)]
    nlinarith
  have h32 := hR 32
  have hab : Rc q s ≤ |Rc q s| := le_abs_self _
  push_cast at h32
  nlinarith

section Statement

open Polynomial QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2
open QOU.FluidDynamics.HaarFieldInvariance QOU.FluidDynamics.TriadRaising
open QOU.FluidDynamics.QLegendreNorm

/-- **How far up the spectrum the raising coupling reaches, all parts.** `Rc q s = R_s(q)`.
(a) Over a commutative ring in which every `[n]_x`, `n ≥ 1`, `x = q²`, is a unit: the closed
form of `R_s(q)`; the norms of the monic modes `P_n = mp q n` are units and `R_s(q)` is the
normalised square of the raising coupling. If the ring contains `ℚ`, the hypothesis holds at
`q = 1` and `R_s(1)` is the stated rational number.
Over an ordered field with `q > 0` every `[n]_x` is a unit, and:
(b) the three size estimates;
(c) the two-sided bound by `(δ z)⁻²` for `x = 1 + δ`, `0 < δ ≤ 1` and `z = x^{s+1} ≥ 2`;
(d) if `q ≥ 1` and `q - 1` is infinitesimal, `R_s(q) ≥ (s+1)²/32`, so it is not
infinitesimal. -/
theorem raising_coupling_range {R : Type*} [CommRing R]
    (hpos_unit : ∀ x : K, 0 < x → IsUnit x) :
    (∀ (q : Rˣ) (s : ℕ), Rc q s =
        ((q⁻¹ : Rˣ) : R) ^ 4 * (((q⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R)) ^ (2 * s) *
          jk ((q : R) * q) (s + 1) ^ 2 *
          (((q : R) * q) ^ (2 * s + 4) * jk ((q : R) * q) (s + 2) ^ 4 *
            Ring.inverse (jk ((q : R) * q) (2 * s + 3) * jk ((q : R) * q) (2 * s + 4) ^ 2 *
              jk ((q : R) * q) (2 * s + 5)))) ∧
    (∀ q : Rˣ, (∀ n : ℕ, IsUnit (jk ((q : R) * q) (n + 1))) →
      (∀ n : ℕ, IsUnit (haarState q (ev q (mp q n) * ev q (mp q n)))) ∧
      ∀ s : ℕ, haarState q (ev q (mp q (s + 2)) *
          ((β q * δ q) * fieldPlus q (ev q (mp q (s + 1))))) ^ 2 =
        Rc q s * (haarState q (ev q (mp q (s + 2)) * ev q (mp q (s + 2))) *
          haarState q (ev q (mp q (s + 1)) * ev q (mp q (s + 1))))) ∧
    (∀ [Algebra ℚ R], (∀ n : ℕ, IsUnit (jk (((1 : Rˣ) : R) * ((1 : Rˣ) : R)) (n + 1))) ∧
      ∀ s : ℕ, Rc (1 : Rˣ) s = ((s : R) + 1) ^ 2 * ((s : R) + 2) ^ 4 *
        Ring.inverse ((2 * (s : R) + 3) * (2 * (s : R) + 4) ^ 2 * (2 * (s : R) + 5))) ∧
    (∀ q : Kˣ, 0 < (q : K) →
      (∀ n : ℕ, IsUnit (jk ((q : K) * q) (n + 1))) ∧
      ((∀ s : ℕ, ((s : K) + 1) ^ 2 ≤ 16 * Rc (1 : Kˣ) s) ∧
        (1 ≤ (q : K) → ∀ s : ℕ,
          ((s : K) + 1) ^ 2 ≤ 16 * (Rc q s * ((q : K) * q) ^ (10 * s + 14))) ∧
        (1 < (q : K) → ∀ s : ℕ, Rc q s * ((q : K) * q) ^ (2 * s) *
          (((q : K) * q - 1) ^ 3 * (((q : K) * q) ^ 2 - 1) ^ 2 * (((q : K) * q) ^ 3 - 1)) ≤
            ((q : K) * q) ^ 4)) ∧
      (∀ δ : K, (q : K) * q = 1 + δ → 0 < δ → δ ≤ 1 → ∀ s : ℕ,
        2 ≤ ((q : K) * q) ^ (s + 1) →
          1 ≤ 16384 * (δ * ((q : K) * q) ^ (s + 1)) ^ 2 * Rc q s ∧
            (δ * ((q : K) * q) ^ (s + 1)) ^ 2 * Rc q s ≤ 256) ∧
      (1 ≤ (q : K) → (∀ n : ℕ, (n : K) * |(q : K) - 1| < 1) → ∀ s : ℕ,
        ((s : K) + 1) ^ 2 ≤ 32 * Rc q s ∧ ¬ ∀ n : ℕ, (n : K) * |Rc q s| < 1)) := by
  refine ⟨fun q s => ?_, fun q hu => ⟨H_isUnit q hu, fun s => ?_⟩, ?_, fun q hq => ⟨?_,
    ⟨fun s => by
      have hd : (0 : K) < (2 * (s : K) + 3) * (2 * (s : K) + 4) ^ 2 * (2 * (s : K) + 5) := by positivity
      linarith [Rc_one_ge_cleared (K := K) s (hpos_unit _ hd)],
     fun h1 s => by
      have hP : 0 < (q : K) * q := mul_pos hq hq
      have h1' : 0 < jk ((q : K) * q) (2 * (s + 1) + 1) := QLegendreNorm.jk_pos hP _
      have h2' : 0 < jk ((q : K) * q) (2 * (s + 1) + 2) := QLegendreNorm.jk_pos hP _
      have h3' : 0 < jk ((q : K) * q) (2 * (s + 1) + 3) := QLegendreNorm.jk_pos hP _
      have hu : IsUnit (jk ((q : K) * q) (2 * (s + 1) + 1) * jk ((q : K) * q) (2 * (s + 1) + 2) ^ 2 *
        jk ((q : K) * q) (2 * (s + 1) + 3)) := hpos_unit _ (mul_pos (mul_pos h1' (pow_pos h2' 2)) h3')
      linarith [Rc_ge_cleared q h1 s hu],
     fun h s => by
      have hP : 1 < (q : K) * q := by nlinarith
      have h1 : IsUnit ((q : K) * q - 1) := hpos_unit _ (sub_pos.mpr hP)
      have hz : 1 ≤ ((q : K) * q) ^ (s + 1) := one_le_pow₀ hP.le
      have hz2 : 1 ≤ (((q : K) * q) ^ (s + 1)) ^ 2 := one_le_pow₀ hz
      have hP2 : 1 < ((q : K) * q) ^ 2 := one_lt_pow₀ hP (by norm_num)
      have hP3 : 1 < ((q : K) * q) ^ 3 := one_lt_pow₀ hP (by norm_num)
      have a1 : 0 < (q : K) * q * (((q : K) * q) ^ (s + 1)) ^ 2 - 1 := by nlinarith
      have a2 : 0 < ((q : K) * q) ^ 2 * (((q : K) * q) ^ (s + 1)) ^ 2 - 1 := by nlinarith
      have a3 : 0 < ((q : K) * q) ^ 3 * (((q : K) * q) ^ (s + 1)) ^ 2 - 1 := by nlinarith
      exact Rc_le q hP h1 s (hpos_unit _ (mul_pos (mul_pos a1 (pow_pos a2 2)) a3))⟩, ?_, ?_⟩⟩
  · rw [Rc, kap, nfc, show 2 * (s + 1) + 2 = 2 * s + 4 by ring,
      show 2 * (s + 1) + 1 = 2 * s + 3 by ring, show 2 * (s + 1) + 3 = 2 * s + 5 by ring]
    ring
  · rw [QLegendreRecurrence.coupling_mp_sq q hu s, Rc, H, H]; ring
  · intro _
    refine ⟨fun n => ?_, Rc_one_ring⟩
    rw [Units.val_one, mul_one, jk_one_eq]
    have h : IsUnit (((n + 1 : ℕ) : ℚ)) := isUnit_iff_ne_zero.2 (by positivity)
    simpa using h.map (algebraMap ℚ R)
  · intro n
    exact hpos_unit _ (QLegendreNorm.jk_pos (mul_pos hq hq) n)
  · intro δ hδ h0 h1 s hz
    have hP1 : 1 < 1 + δ := by linarith
    have hz' : 2 ≤ (1 + δ) ^ (s + 1) := by rwa [← hδ]
    have hz2 : 4 ≤ ((1 + δ) ^ (s + 1)) ^ 2 := by nlinarith
    have hP2 : 1 ≤ (1 + δ) ^ 2 := one_le_pow₀ hP1.le
    have hP3 : 1 ≤ (1 + δ) ^ 3 := one_le_pow₀ hP1.le
    have a1 : 0 < (1 + δ) * ((1 + δ) ^ (s + 1)) ^ 2 - 1 := by nlinarith
    have a2 : 0 < (1 + δ) ^ 2 * ((1 + δ) ^ (s + 1)) ^ 2 - 1 := by nlinarith
    have a3 : 0 < (1 + δ) ^ 3 * ((1 + δ) ^ (s + 1)) ^ 2 - 1 := by nlinarith
    have hDu : IsUnit (δ ^ 2 * ((1 + δ) * ((1 + δ) ^ (s + 1)) ^ 2 - 1) *
        ((1 + δ) ^ 2 * ((1 + δ) ^ (s + 1)) ^ 2 - 1) ^ 2 *
        ((1 + δ) ^ 3 * ((1 + δ) ^ (s + 1)) ^ 2 - 1)) :=
      hpos_unit _ (mul_pos (mul_pos (mul_pos (pow_pos h0 2) a1) (pow_pos a2 2)) a3)
    have hden : IsUnit (((q : K) * q * (((q : K) * q) ^ (s + 1)) ^ 2 - 1) *
        (((q : K) * q) ^ 2 * (((q : K) * q) ^ (s + 1)) ^ 2 - 1) ^ 2 *
        (((q : K) * q) ^ 3 * (((q : K) * q) ^ (s + 1)) ^ 2 - 1)) := by
      rw [hδ]; exact hpos_unit _ (mul_pos (mul_pos a1 (pow_pos a2 2)) a3)
    have h := Rcz_bounds h0 h1 hz' hDu
    rw [← hδ, Rcz_pow_eq_Rc q (by rw [hδ, add_sub_cancel_left]; exact hpos_unit _ h0) s hden] at h
    exact h
  · intro h1 hi s
    have hP : 0 < (q : K) * q := mul_pos hq hq
    have h1' : 0 < jk ((q : K) * q) (2 * (s + 1) + 1) := QLegendreNorm.jk_pos hP _
    have h2' : 0 < jk ((q : K) * q) (2 * (s + 1) + 2) := QLegendreNorm.jk_pos hP _
    have h3' : 0 < jk ((q : K) * q) (2 * (s + 1) + 3) := QLegendreNorm.jk_pos hP _
    have hu : IsUnit (jk ((q : K) * q) (2 * (s + 1) + 1) * jk ((q : K) * q) (2 * (s + 1) + 2) ^ 2 *
      jk ((q : K) * q) (2 * (s + 1) + 3)) := hpos_unit _ (mul_pos (mul_pos h1' (pow_pos h2' 2)) h3')
    exact ⟨Rc_ge_of_infinitesimal q h1 hi s hu, Rc_not_infinitesimal q h1 hi s hu⟩

end Statement

end QOU.FluidDynamics.QLegendreClassical
