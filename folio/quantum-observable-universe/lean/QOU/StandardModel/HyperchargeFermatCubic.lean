/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.NumberTheory.FLT.Three
import QOU.StandardModel.AnomalyFreeHyperchargeUniqueness

/-!
# Gauge anomalies alone force the hypercharges, via Fermat's cubic

Lead: row 5 of `docs/coordination/2026-12-07-open-questions-literature-leads.md`.
Source: Lohitsiri–Tong, *Hypercharge Quantisation and Fermat's Last Theorem*,
SciPost Phys. 8 (2020) 009, arXiv:1907.00514 (`lohitsiri-tong2020-hypercharge-flt`).

`AnomalyFreeHyperchargeUniqueness.anomalyFree_iff` uses all four perturbative anomalies,
including the mixed gravitational one `Tr Y = 0`. This file drops `Tr Y = 0` and keeps only
the three gauge anomalies. Over `ℚ` (quantised, that is rational, charges) the same two
families remain, and `Tr Y = 0` then follows.

## The reduction

With `[SU(3)]² U(1)` and `[SU(2)]² U(1)` imposed, `yd = -2 yQ - yu` and `yL = -3 yQ`, and
`U(1)³` becomes

  `ye³ + (yu - 2 yQ)³ = (yu + 4 yQ)³`  (`cubic_eq_fermat`),

an identity of polynomials. Over `ℚ`, Fermat's Last Theorem for exponent 3
(`fermatLastTheoremThree`, in Mathlib) says one of `ye`, `yu - 2 yQ`, `yu + 4 yQ` is zero.
Each case gives a chiral or vector-like solution.

Inputs: the one-generation `SU(3) × SU(2)` representation content (as in the parent file)
and rationality of the charges. No measured value enters. Over `ℝ` the statement is false:
`x³ + y³ = z³` has real solutions with `xyz ≠ 0`, which is why rationality is a hypothesis.
-/

namespace QOU.StandardModel.AnomalyFreeHypercharge

/-- The three gauge anomalies vanish; the gravitational one is not assumed. -/
def GaugeAnomalyFree {K : Type*} [CommRing K] (c : Charges K) : Prop :=
  anomSU3 c = 0 ∧ anomSU2 c = 0 ∧ anomCubic c = 0

/-- With the two linear gauge anomalies imposed, the cubic anomaly is Fermat's cubic. -/
theorem cubic_eq_fermat {K : Type*} [CommRing K] (c : Charges K) (h3 : anomSU3 c = 0)
    (h2 : anomSU2 c = 0) :
    anomCubic c = c.ye ^ 3 + (c.yu - 2 * c.yQ) ^ 3 - (c.yu + 4 * c.yQ) ^ 3 := by
  unfold anomSU3 at h3
  unfold anomSU2 at h2
  have hL : c.yL = -3 * c.yQ := by linear_combination h2
  have hd : c.yd = -2 * c.yQ - c.yu := by linear_combination h3
  unfold anomCubic
  rw [hL, hd]
  ring

/-- Cubing is injective on `ℚ`. -/
private theorem rat_cube_inj {a b : ℚ} (h : a ^ 3 = b ^ 3) : a = b :=
  (Odd.pow_inj (by decide : Odd 3)).mp h

/-- **Lohitsiri–Tong.** For rational charges, the three gauge anomalies alone force a chiral
or a vector-like solution. The proof uses Fermat's Last Theorem for exponent 3. -/
theorem gaugeAnomalyFree_iff_rat (c : Charges ℚ) :
    GaugeAnomalyFree c ↔ IsChiralSolution c ∨ IsVectorLikeSolution c := by
  constructor
  · rintro ⟨h3, h2, hc⟩
    have hF := cubic_eq_fermat c h3 h2
    rw [hc] at hF
    have hcube : c.ye ^ 3 + (c.yu - 2 * c.yQ) ^ 3 = (c.yu + 4 * c.yQ) ^ 3 := by
      linear_combination -hF
    have hL : c.yL = -3 * c.yQ := by unfold anomSU2 at h2; linear_combination h2
    have hd : c.yd = -2 * c.yQ - c.yu := by unfold anomSU3 at h3; linear_combination h3
    -- Fermat for exponent 3 over ℚ: one of the three terms vanishes.
    have hflt : FermatLastTheoremWith ℚ 3 :=
      fermatLastTheoremFor_iff_rat.mp fermatLastTheoremThree
    by_cases he : c.ye = 0
    · -- `A³ = B³`, so `A = B`, so `6 yQ = 0`: vector-like.
      rw [he] at hcube
      have hAB : c.yu - 2 * c.yQ = c.yu + 4 * c.yQ :=
        rat_cube_inj (by linear_combination hcube)
      have hQ : c.yQ = 0 := by linarith
      right
      exact ⟨hQ, by rw [hL, hQ]; ring, he, by rw [hd, hQ]; ring⟩
    by_cases hB : c.yu - 2 * c.yQ = 0
    · -- `ye³ = A³`, so `ye = A = 6 yQ`, `yu = 2 yQ`.
      have hu : c.yu = 2 * c.yQ := by linear_combination hB
      rw [hB] at hcube
      have hE : c.ye = c.yu + 4 * c.yQ := rat_cube_inj (by linear_combination hcube)
      left
      refine ⟨hL, by rw [hE, hu]; ring, Or.inr ⟨hu, by rw [hd, hu]; ring⟩⟩
    by_cases hA : c.yu + 4 * c.yQ = 0
    · -- `ye³ = -B³ = (-B)³`, so `ye = -B = 6 yQ`, `yu = -4 yQ`.
      have hu : c.yu = -4 * c.yQ := by linear_combination hA
      rw [hA] at hcube
      have hE : c.ye = -(c.yu - 2 * c.yQ) := rat_cube_inj (by linear_combination hcube)
      left
      refine ⟨hL, by rw [hE, hu]; ring, Or.inl ⟨hu, by rw [hd, hu]; ring⟩⟩
    exact absurd hcube (hflt _ _ _ he hB hA)
  · intro h
    have hfree := (anomalyFree_iff (K := ℚ) (by norm_num) c).mpr h
    exact ⟨hfree.1, hfree.2.1, hfree.2.2.2⟩

/-- For rational charges, the mixed gravitational anomaly is implied by the gauge anomalies. -/
theorem anomGrav_of_gaugeAnomalyFree_rat (c : Charges ℚ) (h : GaugeAnomalyFree c) :
    anomGrav c = 0 :=
  ((anomalyFree_iff (K := ℚ) (by norm_num) c).mpr ((gaugeAnomalyFree_iff_rat c).mp h)).2.2.1

/-- **The gauge anomalies and Fermat's cubic.**
1. Over every commutative ring, when the two linear conditions hold, the cubic condition is
   `ye³ + (yu - 2 yQ)³ = (yu + 4 yQ)³`.
2. Over `ℚ` the three conditions hold exactly for the chiral and the vector-like charges.
3. Over `ℚ` the three conditions imply that the mixed gravitational anomaly vanishes. -/
theorem hypercharge_fermat_cubic :
    (∀ {K : Type*} [CommRing K] (c : Charges K), anomSU3 c = 0 → anomSU2 c = 0 →
      (anomCubic c = 0 ↔ c.ye ^ 3 + (c.yu - 2 * c.yQ) ^ 3 = (c.yu + 4 * c.yQ) ^ 3)) ∧
    (∀ c : Charges ℚ, GaugeAnomalyFree c ↔ IsChiralSolution c ∨ IsVectorLikeSolution c) ∧
    (∀ c : Charges ℚ, GaugeAnomalyFree c → anomGrav c = 0) :=
  ⟨fun c h3 h2 => by rw [cubic_eq_fermat c h3 h2, sub_eq_zero], gaugeAnomalyFree_iff_rat,
    anomGrav_of_gaugeAnomalyFree_rat⟩

end QOU.StandardModel.AnomalyFreeHypercharge
