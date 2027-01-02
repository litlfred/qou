/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.WenzlRingTransfer

/-!
# The Borromean braid under the level-`r` Markov traces

`β_Bor = (σ₁ σ₂⁻¹)³ ∈ H₃(q)`.  This file computes `tr(β_Bor)` for **every** Markov trace family on
the Hecke tower, as an explicit quadratic polynomial in the Markov parameter `z`, and specialises it
to the level-`2` and level-`3` Wenzl traces.

## Results

* `borromean_eq_nf` — the normal form of `β_Bor` in the basis `1, σ₁, σ₂, σ₁σ₂, σ₂σ₁, σ₁σ₂σ₁` of
  `H₃(q)`, over any commutative ring with `q · qi = 1`.  The `σ₁σ₂σ₁` coefficient is `0`.
* `tr_borromean` — for any Markov trace family with parameter `z`, `h = q − qi`,
  `tr(β_Bor) = 1 − h⁴ − h⁵ z + h⁴ z²`.
  Level-free: no weight, no seminormal matrix.
* `wenzl_borromean_three_sub_two` — over a field, with `q` not a root of unity,
  `tr⁽³⁾(β_Bor) − tr⁽²⁾(β_Bor) = −(q−1)⁴(q+1)⁴ Φ₁₀ Φ₅ / (q² (q²+1)² Φ₆² Φ₃²)`,
  where `tr⁽ʳ⁾` is the level-`r` Wenzl trace `wenzlMarkovTrace`.  Together with
  `wenzl_borromean_two` and `wenzl_borromean_three` (the two values separately).

## Scope

This is a statement about the single element `β_Bor`.  It is the exact identity of
`docs/audits/2026-10-10-level3-su3-channel-test.md` §5.2, now proved from the trace objects rather
than evaluated in sympy.  It says nothing about the order in `h = q − q⁻¹` at which the level-3
(three-row) weights differ from zero: `y_{(1³)}` at level 3 is `1/27` at `q = 1`, so the three-row
block is present at order zero; it is the *Borromean* trace difference that starts at `(q−1)⁴`.

-- Ref: [wenzl1988] https://doi.org/10.1007/BF01404457
-- Ref: [leitner2026] docs/audits/2026-10-10-level3-su3-channel-test.md §5.2; bean qou-qs4c
-/

namespace QOU.SchurWeyl.BorromeanLevelTrace

open QOU.SchurWeyl QOU.SchurWeyl.HeckeInclusion

section NormalForm

variable {K : Type*} [CommRing K] (q qi : K)

local notation "s0" => Hecke.σ K q qi 2 0
local notation "s1" => Hecke.σ K q qi 2 1

/-- `σ₂⁻¹ = σ₂ − (q − qi)` in `H₃`. -/
noncomputable def s1inv : Hecke K q qi 2 := s1 - (q - qi) • 1

/-- **The Borromean braid** `β_Bor = (σ₁ σ₂⁻¹)³` in `H₃(q)` (generators indexed `0, 1`). -/
noncomputable def betaBor : Hecke K q qi 2 :=
  (s0 * s1inv q qi) * (s0 * s1inv q qi) * (s0 * s1inv q qi)

/-- An element of `H₃` written in the basis `1, σ₁, σ₂, σ₁σ₂, σ₂σ₁, σ₁σ₂σ₁`. -/
noncomputable def nf (a b c d e f : K) : Hecke K q qi 2 :=
  a • 1 + b • s0 + c • s1 + d • (s0 * s1) + e • (s1 * s0) + f • (s0 * s1 * s0)

variable {q qi}

theorem sq0 (hqi : q * qi = 1) : s0 * s0 = (q - qi) • s0 + 1 :=
  Hecke.σ_quadratic_qou K q qi 2 hqi 0

theorem sq1 (hqi : q * qi = 1) : s1 * s1 = (q - qi) • s1 + 1 :=
  Hecke.σ_quadratic_qou K q qi 2 hqi 1

theorem braid01 : s0 * s1 * s0 = s1 * s0 * s1 :=
  Hecke.σ_braid K q qi 2 0 (by norm_num)

theorem nf_mul_s0 (hqi : q * qi = 1) (a b c d e f : K) :
    nf q qi a b c d e f * s0
      = nf q qi b (a + (q - qi) * b) e f (c + (q - qi) * e) (d + (q - qi) * f) := by
  have h1 : s1 * s0 * s0 = (q - qi) • (s1 * s0) + s1 := by
    rw [mul_assoc, sq0 hqi, mul_add, mul_smul_comm, mul_one]
  have h2 : s0 * s1 * s0 * s0 = (q - qi) • (s0 * s1 * s0) + s0 * s1 := by
    rw [mul_assoc, sq0 hqi, mul_add, mul_smul_comm, mul_one]
  simp only [nf, add_mul, smul_mul_assoc, one_mul, sq0 hqi, h1, h2]
  module

theorem nf_mul_s1 (hqi : q * qi = 1) (a b c d e f : K) :
    nf q qi a b c d e f * s1
      = nf q qi c d (a + (q - qi) * c) (b + (q - qi) * d) f (e + (q - qi) * f) := by
  have h1 : s0 * s1 * s1 = (q - qi) • (s0 * s1) + s0 := by
    rw [mul_assoc, sq1 hqi, mul_add, mul_smul_comm, mul_one]
  have h2 : s1 * s0 * s1 = s0 * s1 * s0 := braid01.symm
  have h3 : s0 * s1 * s0 * s1 = (q - qi) • (s0 * s1 * s0) + s1 * s0 := by
    calc s0 * s1 * s0 * s1 = s0 * (s1 * s0 * s1) := by simp only [mul_assoc]
      _ = s0 * (s0 * s1 * s0) := by rw [braid01]
      _ = (s0 * s0) * (s1 * s0) := by simp only [mul_assoc]
      _ = _ := by rw [sq0 hqi, add_mul, smul_mul_assoc, one_mul, ← mul_assoc]
  simp only [nf, add_mul, smul_mul_assoc, one_mul, sq1 hqi, h1, h2, h3]
  module

theorem nf_mul_s1inv (hqi : q * qi = 1) (a b c d e f : K) :
    nf q qi a b c d e f * s1inv q qi
      = nf q qi (c - (q - qi) * a) (d - (q - qi) * b) a b (f - (q - qi) * e) e := by
  rw [s1inv, mul_sub, nf_mul_s1 hqi, mul_smul_comm, mul_one]
  simp only [nf]
  module

/-- **Normal form of the Borromean braid.**  Over any commutative ring with `q · qi = 1`, writing
`h = q − qi`:
`β_Bor = (1 − h⁴) − (h⁵ + h³) σ₁ + h³ σ₂ + (h⁴ + h²) σ₁σ₂ − h² σ₂σ₁ + 0 · σ₁σ₂σ₁`. -/
theorem borromean_eq_nf (hqi : q * qi = 1) :
    betaBor q qi = nf q qi (1 - (q - qi) ^ 4) (-(q - qi) ^ 5 - (q - qi) ^ 3) ((q - qi) ^ 3)
      ((q - qi) ^ 4 + (q - qi) ^ 2) (-(q - qi) ^ 2) 0 := by
  have e0 : s0 = nf q qi 0 1 0 0 0 0 := by simp only [nf]; module
  have e : betaBor q qi =
      nf q qi 0 1 0 0 0 0 * s1inv q qi * s0 * s1inv q qi * s0 * s1inv q qi := by
    rw [betaBor, ← e0]; simp only [mul_assoc]
  rw [e, nf_mul_s1inv hqi, nf_mul_s0 hqi, nf_mul_s1inv hqi, nf_mul_s0 hqi, nf_mul_s1inv hqi]
  congr 1 <;> ring

end NormalForm

section Trace

variable {K : Type*} [CommRing K] {q qi z : K}

theorem tr2_one (T : HeckeCoset.MarkovTraceFamily K q qi z) : T.tr 2 1 = 1 := T.tr_one 2

theorem tr2_s0 (T : HeckeCoset.MarkovTraceFamily K q qi z) : T.tr 2 (Hecke.σ K q qi 2 0) = z := by
  have h := T.tr_incl 1 (Hecke.σ K q qi 1 0)
  rw [heckeIncl_σ] at h
  rw [show (0 : Fin 2) = (0 : Fin 1).castSucc from rfl, h]
  exact T.param_eq

theorem tr2_s1 (T : HeckeCoset.MarkovTraceFamily K q qi z) : T.tr 2 (Hecke.σ K q qi 2 1) = z := by
  have h := T.tr_markov 1 1
  rw [map_one, one_mul, T.tr_one, mul_one] at h
  exact h

theorem tr2_s0s1 (T : HeckeCoset.MarkovTraceFamily K q qi z) :
    T.tr 2 (Hecke.σ K q qi 2 0 * Hecke.σ K q qi 2 1) = z ^ 2 := by
  have hp : T.tr 1 (Hecke.σ K q qi 1 0) = z := T.param_eq
  have h := T.tr_markov 1 (Hecke.σ K q qi 1 0)
  rw [heckeIncl_σ, hp] at h
  rw [sq, ← h]
  rfl

theorem tr2_s1s0 (T : HeckeCoset.MarkovTraceFamily K q qi z) :
    T.tr 2 (Hecke.σ K q qi 2 1 * Hecke.σ K q qi 2 0) = z ^ 2 := by
  rw [T.tr_cyclic, tr2_s0s1]

/-- The trace of a normal-form element whose `σ₁σ₂σ₁` coefficient vanishes. -/
theorem tr_nf (T : HeckeCoset.MarkovTraceFamily K q qi z) (a b c d e : K) :
    T.tr 2 (nf q qi a b c d e 0) = a + (b + c) * z + (d + e) * z ^ 2 := by
  simp only [nf, zero_smul, add_zero, map_add, map_smul, smul_eq_mul, tr2_one, tr2_s0, tr2_s1,
    tr2_s0s1, tr2_s1s0]
  ring

/-- **The trace of the Borromean braid under any Markov trace family**, as a polynomial in the
Markov parameter `z`, `h = q − qi`:  `tr(β_Bor) = 1 − h⁴ − h⁵ z + h⁴ z²`. -/
theorem tr_borromean (hqi : q * qi = 1) (T : HeckeCoset.MarkovTraceFamily K q qi z) :
    T.tr 2 (betaBor q qi) = 1 - (q - qi) ^ 4 - (q - qi) ^ 5 * z + (q - qi) ^ 4 * z ^ 2 := by
  rw [borromean_eq_nf hqi, tr_nf]
  ring

end Trace

section Levels

open SeminormalRep

variable {K : Type*} [CommRing K]

/-- The level-`r` Wenzl trace of `β_Bor`, over any commutative ring with `q * qi = 1` and
`GenericUnits q`. -/
noncomputable def trLevel (q qi : K) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (r : ℕ) : K :=
  WenzlRingTransfer.SeminormalRep.wtraceWOf q qi hqi hq2 (wenzlWeight r (q ^ 2)) 2 (betaBor q qi)

theorem trLevel_eq (q qi : K) (hqi : q * qi = 1) (hq2 : GenericParameter.GenericUnits q) {r : ℕ}
    (hr : r ≠ 0) :
    trLevel q qi hqi hq2 r
      = 1 - (q - qi) ^ 4
        - (q - qi) ^ 5 * ((q ^ 2) ^ r * Ring.inverse (q * levelBracket r (q ^ 2)))
        + (q - qi) ^ 4 * ((q ^ 2) ^ r * Ring.inverse (q * levelBracket r (q ^ 2))) ^ 2 := by
  exact tr_borromean hqi (WenzlRingTransfer.SeminormalRep.wenzlMarkovTraceOf q qi hqi hq2 hr)

theorem q21_isUnit {q : K} (hq2 : GenericParameter.GenericUnits q) : IsUnit (q ^ 2 + 1) :=
  isUnit_sq_add_one_of_genericUnits hq2

theorem levelBracket_two_sq (q : K) : levelBracket 2 (q ^ 2) = q ^ 2 + 1 := by
  rw [levelBracket_two, add_comm]

theorem levelBracket_three_sq (q : K) : levelBracket 3 (q ^ 2) = q ^ 4 + q ^ 2 + 1 := by
  simp only [levelBracket, Finset.sum_range_succ, Finset.sum_range_zero]; ring

theorem q421_isUnit {q : K} (hq2 : GenericParameter.GenericUnits q) : IsUnit (q ^ 4 + q ^ 2 + 1) := by
  have h := isUnit_levelBracket_of_gen (gen_of_genericUnits hq2) (r := 3) (by norm_num)
  rwa [levelBracket_three_sq] at h

/-- **Level 2** (convention D): `tr⁽²⁾(β_Bor) = −(q¹² − 3q¹⁰ + 2q⁸ − 4q⁶ + 2q⁴ − 3q² + 1) ·
(q⁴ (q² + 1)²)⁻¹`. -/
theorem wenzl_borromean_two (q qi : K) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) :
    trLevel q qi hqi hq2 2
      = -(q ^ 12 - 3 * q ^ 10 + 2 * q ^ 8 - 4 * q ^ 6 + 2 * q ^ 4 - 3 * q ^ 2 + 1)
          * Ring.inverse (q ^ 4 * (q ^ 2 + 1) ^ 2) := by
  have h1 := q21_isUnit hq2
  have hqi_eq : Ring.inverse q = qi := by
    rw [← mul_one (Ring.inverse q), ← hqi, ← mul_assoc,
      Ring.inverse_mul_cancel q (IsUnit.of_mul_eq_one qi hqi), one_mul]
  rw [trLevel_eq q qi hqi hq2 (by norm_num), levelBracket_two_sq,
    Ring.mul_inverse_rev, Ring.mul_inverse_rev]
  simp only [← Ring.inverse_pow, hqi_eq]
  have eE : (q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ h1
  generalize Ring.inverse (q ^ 2 + 1) = iE at eE ⊢
  linear_combination (-q^16*qi^6*iE^2 + 5*q^15*qi^7*iE^2 - q^15*qi^5*iE^2 - 10*q^14*qi^8*iE^2 + 4*q^14*qi^6*iE^2
      + q^14*qi^6*iE - q^14*qi^4*iE^2 + 10*q^13*qi^9*iE^2 - 5*q^13*qi^7*iE^2 - 5*q^13*qi^7*iE + 3*q^13*qi^5*iE^2
      + q^13*qi^5*iE - q^13*qi^3*iE^2 - 5*q^12*qi^10*iE^2 + 10*q^12*qi^8*iE - q^12*qi^6*iE^2 - 5*q^12*qi^6*iE
      + 3*q^12*qi^4*iE^2 + q^12*qi^4*iE - q^12*qi^2*iE^2 + q^11*qi^11*iE^2 + 5*q^11*qi^9*iE^2
      - 10*q^11*qi^9*iE - 6*q^11*qi^7*iE^2 + 10*q^11*qi^7*iE - 3*q^11*qi^5*iE^2 - 5*q^11*qi^5*iE
      + 4*q^11*qi^3*iE^2 + q^11*qi^3*iE - 4*q^10*qi^10*iE^2 + 5*q^10*qi^10*iE + 9*q^10*qi^8*iE^2
      - 10*q^10*qi^8*iE + 2*q^10*qi^6*iE^2 + 10*q^10*qi^6*iE - 3*q^10*qi^4*iE^2 - 5*q^10*qi^4*iE
      + q^10*qi^2*iE + q^9*qi^11*iE^2 - q^9*qi^11*iE - 5*q^9*qi^9*iE^2 + 5*q^9*qi^9*iE - 3*q^9*qi^7*iE^2
      - 10*q^9*qi^7*iE + 2*q^9*qi^5*iE^2 + 10*q^9*qi^5*iE + q^9*qi^5 - 5*q^9*qi^3*iE + q^9*qi*iE
      + q^8*qi^10*iE^2 - q^8*qi^10*iE + 3*q^8*qi^8*iE^2 + 5*q^8*qi^8*iE + q^8*qi^6*iE^2 - 10*q^8*qi^6*iE
      - 4*q^8*qi^6 - 2*q^8*qi^4*iE^2 + 10*q^8*qi^4*iE + q^8*qi^4 - 5*q^8*qi^2*iE - q^7*qi^9*iE^2
      - q^7*qi^9*iE - 3*q^7*qi^7*iE^2 + 5*q^7*qi^7*iE + 6*q^7*qi^7 + 4*q^7*qi^5*iE^2 - 10*q^7*qi^5*iE
      - 4*q^7*qi^5 + 10*q^7*qi^3*iE + q^7*qi^3 + 3*q^6*qi^8*iE^2 - q^6*qi^8*iE - 4*q^6*qi^8
      - 3*q^6*qi^6*iE^2 + 5*q^6*qi^6*iE + 6*q^6*qi^6 + 4*q^6*qi^4*iE^2 - 10*q^6*qi^4*iE - 4*q^6*qi^4
      + q^6*qi^2 - q^5*qi^9*iE^2 + q^5*qi^9 + 3*q^5*qi^7*iE^2 - q^5*qi^7*iE - 4*q^5*qi^7 - 2*q^5*qi^5*iE^2
      + 5*q^5*qi^5*iE + 5*q^5*qi^5 - 4*q^5*qi^3 + q^5*qi - q^4*qi^8*iE^2 + q^4*qi^8 + 3*q^4*qi^6*iE^2
      - q^4*qi^6*iE - 4*q^4*qi^6 - 2*q^4*qi^4*iE^2 + 5*q^4*qi^4 - 4*q^4*qi^2 + q^4 - q^3*qi^7*iE^2
      + q^3*qi^7 + 3*q^3*qi^5*iE^2 - 4*q^3*qi^5 + 5*q^3*qi^3 - 4*q^3*qi - q^2*qi^6*iE^2 + q^2*qi^6
      + 3*q^2*qi^4*iE^2 - 4*q^2*qi^4 + 5*q^2*qi^2 - q*qi^5*iE^2 + q*qi^5 - 4*q*qi^3 - q*qi - qi^4*iE^2
      + qi^4 - 1) * hqi + (q^6*qi^6*(q^9*qi*iE - 5*q^8*qi^2*iE + 10*q^7*qi^3*iE - 10*q^6*qi^4*iE
      + q^6*iE + 5*q^5*qi^5*iE - 4*q^5*qi*iE - q^4*qi^6*iE + 6*q^4*qi^2*iE + q^4*iE + q^4 - 4*q^3*qi^3*iE
      - 4*q^3*qi*iE - 4*q^3*qi + q^2*qi^4*iE + 6*q^2*qi^2*iE + 6*q^2*qi^2 - q^2*iE - 4*q*qi^3*iE
      - 4*q*qi^3 + qi^4*iE + qi^4 - iE - 1)) * eE

/-- **Level 3**: `tr⁽³⁾(β_Bor) = −(q¹⁶ − 2q¹⁴ − q¹² − 5q⁸ − q⁴ − 2q² + 1) · (q⁴ Φ₆² Φ₃²)⁻¹`,
`Φ₃ = q² + q + 1`, `Φ₆ = q² − q + 1`. -/
theorem wenzl_borromean_three (q qi : K) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) :
    trLevel q qi hqi hq2 3
      = -(q ^ 16 - 2 * q ^ 14 - q ^ 12 - 5 * q ^ 8 - q ^ 4 - 2 * q ^ 2 + 1)
          * Ring.inverse (q ^ 4 * (q ^ 2 - q + 1) ^ 2 * (q ^ 2 + q + 1) ^ 2) := by
  have h3 := q421_isUnit hq2
  have h63 : (q ^ 2 - q + 1) * (q ^ 2 + q + 1) = q ^ 4 + q ^ 2 + 1 := by ring
  have hqi_eq : Ring.inverse q = qi := by
    rw [← mul_one (Ring.inverse q), ← hqi, ← mul_assoc,
      Ring.inverse_mul_cancel q (IsUnit.of_mul_eq_one qi hqi), one_mul]
  rw [trLevel_eq q qi hqi hq2 (by norm_num), levelBracket_three_sq, mul_assoc, ← mul_pow, h63,
    Ring.mul_inverse_rev, Ring.mul_inverse_rev]
  simp only [← Ring.inverse_pow, hqi_eq]
  have eD : (q ^ 4 + q ^ 2 + 1) * Ring.inverse (q ^ 4 + q ^ 2 + 1) = 1 :=
    Ring.mul_inverse_cancel _ h3
  generalize Ring.inverse (q ^ 4 + q ^ 2 + 1) = iD at eD ⊢
  linear_combination (-iD^2*q^19*qi^5 - iD^2*q^18*qi^4 + 3*iD^2*q^17*qi^5 - iD^2*q^17*qi^3 + 3*iD^2*q^16*qi^4 - iD^2*q^16*qi^2 - 4*iD^2*q^15*qi^5 + 4*iD^2*q^15*qi^3 - 4*iD^2*q^14*qi^4 + 5*iD^2*q^13*qi^5 + iD^2*q^12*qi^4 + 5*iD^2*q^9*qi^5 + 5*iD^2*q^8*qi^4 + iD^2*q^5*qi^5 + iD^2*q^4*qi^4 + 2*iD^2*q^3*qi^5 + 2*iD^2*q^2*qi^4 - iD^2*q*qi^5 - iD^2*qi^4 + iD*q^15*qi^5 + iD*q^14*qi^4 - 5*iD*q^13*qi^5 + iD*q^13*qi^3 - 5*iD*q^12*qi^4 + iD*q^12*qi^2 + 10*iD*q^11*qi^5 - 5*iD*q^11*qi^3 + iD*q^11*qi + 10*iD*q^10*qi^4 - 5*iD*q^10*qi^2 - 10*iD*q^9*qi^5 + 10*iD*q^9*qi^3 - 10*iD*q^8*qi^4 + 5*iD*q^7*qi^5 + q^9*qi^5 + q^8*qi^4 - 4*q^7*qi^5 + q^7*qi^3 - 4*q^6*qi^4 + q^6*qi^2 + 5*q^5*qi^5 - 4*q^5*qi^3 + q^5*qi + 5*q^4*qi^4 - 4*q^4*qi^2 + q^4 - 4*q^3*qi^5 + 5*q^3*qi^3 - 4*q^3*qi - 4*q^2*qi^4 + 5*q^2*qi^2 + q*qi^5 - 4*q*qi^3 - q*qi + qi^4 - 1) * hqi + (iD*q^16*qi^6 - 4*iD*q^14*qi^6 + 7*iD*q^12*qi^6 - 8*iD*q^10*qi^6 + 2*iD*q^8*qi^6 + iD*q^6*qi^6 - 3*iD*q^4*qi^6 + iD*q^2*qi^6 + q^10*qi^6 - 4*q^8*qi^6 + 5*q^6*qi^6 - 4*q^4*qi^6 + q^2*qi^6) * eD

/-- **The level-3 minus level-2 Borromean trace**, over any commutative ring with `q * qi = 1` and
`GenericUnits q`. -/
theorem wenzl_borromean_three_sub_two (q qi : K) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) :
    trLevel q qi hqi hq2 3 - trLevel q qi hqi hq2 2
      = -((q - 1) ^ 4 * (q + 1) ^ 4 * (q ^ 4 - q ^ 3 + q ^ 2 - q + 1)
            * (q ^ 4 + q ^ 3 + q ^ 2 + q + 1))
          * Ring.inverse (q ^ 2 * (q ^ 2 + 1) ^ 2 * (q ^ 2 - q + 1) ^ 2 * (q ^ 2 + q + 1) ^ 2) := by
  have h1 := q21_isUnit hq2
  have h3 := q421_isUnit hq2
  have h63 : (q ^ 2 - q + 1) * (q ^ 2 + q + 1) = q ^ 4 + q ^ 2 + 1 := by ring
  have hqi_eq : Ring.inverse q = qi := by
    rw [← mul_one (Ring.inverse q), ← hqi, ← mul_assoc,
      Ring.inverse_mul_cancel q (IsUnit.of_mul_eq_one qi hqi), one_mul]
  rw [wenzl_borromean_three, wenzl_borromean_two,
    show q ^ 2 * (q ^ 2 + 1) ^ 2 * (q ^ 2 - q + 1) ^ 2 * (q ^ 2 + q + 1) ^ 2
      = q ^ 2 * (q ^ 2 + 1) ^ 2 * (q ^ 4 + q ^ 2 + 1) ^ 2 by rw [← h63]; ring,
    mul_assoc (q ^ 4), ← mul_pow, h63,
    Ring.mul_inverse_rev, Ring.mul_inverse_rev, Ring.mul_inverse_rev, Ring.mul_inverse_rev]
  simp only [← Ring.inverse_pow, hqi_eq]
  have eD : (q ^ 4 + q ^ 2 + 1) * Ring.inverse (q ^ 4 + q ^ 2 + 1) = 1 :=
    Ring.mul_inverse_cancel _ h3
  have eE : (q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ h1
  generalize Ring.inverse (q ^ 4 + q ^ 2 + 1) = iD at eD ⊢
  generalize Ring.inverse (q ^ 2 + 1) = iE at eE ⊢
  linear_combination (-iD^2*iE^2*q^17*qi^3 - iD^2*iE^2*q^16*qi^2 + 3*iD^2*iE^2*q^15*qi^3 + 3*iD^2*iE^2*q^14*qi^2 - 3*iD^2*iE^2*q^13*qi^3 - 3*iD^2*iE^2*q^12*qi^2 + iD^2*iE^2*q^11*qi^3 + iD^2*iE^2*q^10*qi^2 + iD^2*iE^2*q^7*qi^3 + iD^2*iE^2*q^6*qi^2 - 3*iD^2*iE^2*q^5*qi^3 - 3*iD^2*iE^2*q^4*qi^2 + 3*iD^2*iE^2*q^3*qi^3 + 3*iD^2*iE^2*q^2*qi^2 - iD^2*iE^2*q*qi^3 - iD^2*iE^2*qi^2) * hqi + (-iD*iE^2*q^16*qi^4 + 2*iD*iE^2*q^14*qi^4 + 5*iD*iE^2*q^10*qi^4 + 5*iD*iE^2*q^6*qi^4 + 2*iD*iE^2*q^2*qi^4 - iD*iE^2*qi^4 - iE^2*q^12*qi^4 + 3*iE^2*q^10*qi^4 - 2*iE^2*q^8*qi^4 + 4*iE^2*q^6*qi^4 - 2*iE^2*q^4*qi^4 + 3*iE^2*q^2*qi^4 - iE^2*qi^4) * eD + (iD^2*iE*q^18*qi^4 - iD^2*iE*q^16*qi^4 - 3*iD^2*iE*q^14*qi^4 - iD^2*iE*q^12*qi^4 - 5*iD^2*iE*q^10*qi^4 - 5*iD^2*iE*q^8*qi^4 - iD^2*iE*q^6*qi^4 - 3*iD^2*iE*q^4*qi^4 - iD^2*iE*q^2*qi^4 + iD^2*iE*qi^4 + iD^2*q^16*qi^4 - 2*iD^2*q^14*qi^4 - iD^2*q^12*qi^4 - 5*iD^2*q^8*qi^4 - iD^2*q^4*qi^4 - 2*iD^2*q^2*qi^4 + iD^2*qi^4) * eE

end Levels

end QOU.SchurWeyl.BorromeanLevelTrace
