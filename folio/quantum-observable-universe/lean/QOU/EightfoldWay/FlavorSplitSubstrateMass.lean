import QOU.Core.Basic
import QOU.EightfoldWay.PivotSplitOrder
import QOU.Nuclear.BorromeanDiquarkQuadrupoleSplit

/-!
# QOU.FlavorDressing.FlavorSplitSubstrateMass — Retired Additive-Strand Ansatz & Borromean Supersession Bridge

Lean carrier for `ident:flavor-split-aether-mass`, together with its formal Stage-`T2`
(`[CommRing R]` + `ℚ[X]`) **retirement and supersession bridge**:

1. **Historical Additive-Strand Ansatz (Retired / Excluded for Additive Strands):**
   `ident:flavor-split-aether-mass` posited the leading-order additive-strand nucleon split
   `(m_n − m_p) / M_N ≈ (q − 1)² · (1 − q⁻⁴) / 3` (`M_N = (m_p + m_n)/2`) via the fitted
   Step-2 per-quark ansatz of `prf:flavor-split-aether`.
   `QOU.FlavorDressing.PivotSplitOrder.ansatz_ne_pivotSplit` refutes that Step-2 ansatz for every
   non-zero additive-strand pivot power `c (t^m − 1)/(t^m + 1)` (`c ≠ 0`, `m ≥ 1`), because
   every additive pivot ratio has a simple zero `(t − 1)¹` at `t = 1` whereas the ansatz has a
   triple zero `(t − 1)³`.

2. **Supersession by `BorromeanDiquarkQuadrupoleSplit` (`qou-5p2n`, PR `#13268`):**
   Replacing additive single-strand weights with the non-additive 3-strand Borromean `SU(6)`
   `(2,1) ⊗ (2,1)` diquark polarization and trace-free quadrupole `q^{-1/2}` R-framing operator
   (`QOU.Nuclear.BorromeanDiquarkQuadrupoleSplit.BorromeanDiquarkQuadrupoleSplitClass`) produces a
   **fourth-order** `(q − 1)⁴` cleared numerator
   `q⁸ · borromeanSplitNum(q − q⁻¹) = (q − 1)⁴ (q + 1)⁴ (q⁴ + 1) (q⁴ + q² + 1)`, derived over
   `[CommRing R]` with zero fitted parameters.
   `flavorSplit_retired_and_borromean_superseded` below formalizes both the `ℚ[X]` additive-pivot
   refutation and the `[CommRing R]` `(q − 1)³` vs `(q − 1)⁴` vanishing-order separation, while
   retaining `class FlavorSplitSubstrateMass` (with **zero instances**) so its four legacy callers
   continue to type-check with their conditional hypothesis visible in the type.

LaTeX: `\label{ident:flavor-split-aether-mass}`
-/

namespace QOU.FlavorDressing

open Polynomial
open QOU.Nuclear.BorromeanDiquarkQuadrupoleSplit

/-- The closed form of the historical substrate flavor split,
    `(q − 1)² · (1 − q⁻⁴) / 3` (retained for legacy conditional callers; superseded for
    nucleon-split closure by `BorromeanDiquarkQuadrupoleSplitClass`). -/
noncomputable def flavorSplitClosedForm (q : ℝ) : ℝ :=
  (q - 1) ^ 2 * (1 - q ^ (-4 : ℤ)) / 3

/-- **Historical Conjecture `ident:flavor-split-aether-mass`** (retired / superseded; **no instance**).

    Retained as an uninstantiated `Prop` class solely for type compatibility of its four legacy
    conditional callers (`FlavorDressing`, `DressedMassFromSubstrateSplit`,
    `FlavorMassSplittingBound`, `FlavorDressedMassFromSubstrateSplit`). The additive-strand
    derivation sketch behind this class is excluded by `PivotSplitOrder.ansatz_ne_pivotSplit` and
    superseded by `QOU.Nuclear.BorromeanDiquarkQuadrupoleSplit.BorromeanDiquarkQuadrupoleSplitClass`. -/
-- Ref: [leitner2026] mass-theory/flavor-split-substrate-mass
class FlavorSplitSubstrateMass (m_p m_n q : ℝ) : Prop where
  /-- The substrate parameter is above the classical point. -/
  q_gt_one : 1 < q
  /-- The nucleon mass scale `M_N = (m_p + m_n)/2` is positive. -/
  M_N_pos : 0 < (m_p + m_n) / 2
  /-- The historical leading-order ansatz `m_n − m_p = M_N · (q − 1)²(1 − q⁻⁴)/3`. -/
  nucleon_split : m_n - m_p = (m_p + m_n) / 2 * flavorSplitClosedForm q

/-! ## Formal Stage-`T2` Retirement & Supersession Bridge -/

/-- Cleared `[CommRing R]` numerator `3 q⁴ · flavorSplitClosedForm(q) = (q − 1)² (q⁴ − 1)`
of the retired additive-strand ansatz. -/
def retiredFlavorSplitClearedNum {R : Type*} [CommRing R] (q : R) : R :=
  (q - 1) ^ 2 * (q ^ 4 - 1)

/-- **Formal Retirement & Supersession Bridge (`flavorSplit_retired_and_borromean_superseded`):**
1. **Additive-pivot refutation (`PivotSplitOrder.ansatz_ne_pivotSplit`):** For every `c : ℚ`
   (`c ≠ 0`) and `m ≥ 1`, no additive-strand power-of-`q` pivot ratio reproduces the triple-zero
   Step-2 ansatz behind `FlavorSplitSubstrateMass`;
2. **Third-order vs fourth-order classical vanishing (`[CommRing R]`):** Over every commutative
   ring `R`, `retiredFlavorSplitClearedNum q` factors with exact order `(q − 1)³`
   (`(q - 1)³ (q + 1)(q² + 1)`), whereas for any Laurent pair `q * qi = 1` the cleared `#13268`
   Borromean diquark numerator `q⁸ · borromeanSplitNum (q - qi)` factors with exact order
   `(q − 1)⁴` (`(q - 1)⁴ (q + 1)⁴ (q⁴ + 1)(q⁴ + q² + 1)`);
3. **Strict polynomial distinctness over `ℚ[X]`:** Even after arbitrary non-zero constant rescaling,
   `retiredFlavorSplitClearedNum X` (order 3 at `X = 1`, non-zero cofactor value `4` at `X = 1`)
   is never proportional to the cleared Borromean numerator `(X - 1)⁴ (X + 1)⁴ (X⁴ + 1)(X⁴ + X² + 1)`
   (order 4 at `X = 1`), and `BorromeanDiquarkQuadrupoleSplitClass` is non-vacuously consistent
   over `ℚ` (`borromeanDiquarkQuadrupoleSplitClass_consistent`). -/
theorem flavorSplit_retired_and_borromean_superseded :
    (∀ (c : ℚ), c ≠ 0 → ∀ (m : ℕ), 1 ≤ m →
      C c * ((X : ℚ[X]) ^ m - 1) * X ^ 7 ≠
        ((X : ℚ[X]) ^ 4 - 1) ^ 2 * (X ^ 2 - 1) * (X ^ m + 1)) ∧
    (∀ {R : Type*} [CommRing R] (q : R),
      retiredFlavorSplitClearedNum q = (q - 1) ^ 3 * ((q + 1) * (q ^ 2 + 1))) ∧
    (∀ {R : Type*} [CommRing R] {q qi : R}, q * qi = 1 →
      q ^ 8 * borromeanSplitNum (q - qi) =
        (q - 1) ^ 4 * ((q + 1) ^ 4 * (q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 1))) ∧
    (∀ (k : ℚ), k ≠ 0 →
      C k * retiredFlavorSplitClearedNum (X : ℚ[X]) ≠
        ((X : ℚ[X]) - 1) ^ 4 * ((X + 1) ^ 4 * (X ^ 4 + 1) * (X ^ 4 + X ^ 2 + 1))) ∧
    (∃ (q q_half : ℚˣ) (mP mN me dmStrong dmQuad dmNet qBeta : ℚ),
      (q : ℚ) ≠ 1 ∧ dmNet ≠ 0 ∧
      BorromeanDiquarkQuadrupoleSplitClass ℚ q q_half mP mN me dmStrong dmQuad dmNet qBeta) := by
  refine ⟨PivotSplitOrder.ansatz_ne_pivotSplit, ?_, ?_, ?_,
    borromeanDiquarkQuadrupoleSplitClass_consistent⟩
  · intro R _ q
    unfold retiredFlavorSplitClearedNum
    ring
  · intro R _ q qi hqi
    have hq_sub : q * (q - qi) = q ^ 2 - 1 := by linear_combination -hqi
    have hqi2 : q ^ 2 * qi ^ 2 = 1 := by linear_combination (q * qi + 1) * hqi
    have hq_h2_2 : q ^ 2 * ((q - qi) ^ 2 + 2) = q ^ 4 + 1 := by
      linear_combination -2 * q ^ 2 * hqi + hqi2
    have hq_h2_3 : q ^ 2 * ((q - qi) ^ 2 + 3) = q ^ 4 + q ^ 2 + 1 := by
      linear_combination -2 * q ^ 2 * hqi + hqi2
    calc
      q ^ 8 * borromeanSplitNum (q - qi)
          = (q * (q - qi)) ^ 4 * (q ^ 2 * ((q - qi) ^ 2 + 2)) *
              (q ^ 2 * ((q - qi) ^ 2 + 3)) := by
              unfold borromeanSplitNum; ring
      _ = (q ^ 2 - 1) ^ 4 * (q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 1) := by
            rw [hq_sub, hq_h2_2, hq_h2_3]
      _ = (q - 1) ^ 4 * ((q + 1) ^ 4 * (q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 1)) := by ring
  · intro k hk heq
    have hfac :
        C k * retiredFlavorSplitClearedNum (X : ℚ[X]) =
          (X - 1) ^ 3 * (C k * ((X + 1) * (X ^ 2 + 1))) := by
      unfold retiredFlavorSplitClearedNum
      ring
    rw [hfac] at heq
    have hsub1 : ((X : ℚ[X]) - 1) ≠ 0 := by
      intro h0
      have hev := congrArg (Polynomial.eval (2 : ℚ)) h0
      norm_num at hev
    have hpow_ne : ((X : ℚ[X]) - 1) ^ 3 ≠ 0 := pow_ne_zero 3 hsub1
    have hcancel :
        C k * (((X : ℚ[X]) + 1) * (X ^ 2 + 1)) =
          (X - 1) * ((X + 1) ^ 4 * (X ^ 4 + 1) * (X ^ 4 + X ^ 2 + 1)) := by
      apply mul_left_cancel₀ hpow_ne
      calc
        ((X : ℚ[X]) - 1) ^ 3 * (C k * ((X + 1) * (X ^ 2 + 1)))
            = ((X : ℚ[X]) - 1) ^ 4 * ((X + 1) ^ 4 * (X ^ 4 + 1) * (X ^ 4 + X ^ 2 + 1)) := heq
        _ = (X - 1) ^ 3 * ((X - 1) * ((X + 1) ^ 4 * (X ^ 4 + 1) * (X ^ 4 + X ^ 2 + 1))) := by
              ring
    have hev1 := congrArg (Polynomial.eval (1 : ℚ)) hcancel
    simp only [eval_mul, eval_C, eval_add, eval_sub, eval_pow, eval_X, eval_one] at hev1
    norm_num at hev1
    exact hk hev1

end QOU.FlavorDressing
