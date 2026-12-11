/-
  q-Borel transform — the q-deformed Borel coefficient algebra.

  Extends `QOU/Mathlib/BorelResummation.lean` with the q-analogue of the
  Borel transform: dividing by `[n]_q!` instead of `n!`.

  Per-theorem strangler (owner 2026-12-04): every finite statement about the
  division (`aₙ/[n]_q! · [n]_q! = aₙ`, linearity, the change of weight
  `aₙ/[n]_q! = (aₙ/n!)(n!/[n]_q!)`, the geometric bound under a q-Gevrey-1
  hypothesis) holds for any positive unit weight over any ordered commutative
  ring (division = `Ring.inverse`, the field inverse over `ℝ`) and lives
  in `QOU.Core.WeightedBorelCoeff`. This file specialises the weight to the
  q-factorial `[n]_q! = qFactReal q n` (positive for `q > 1`) and keeps the
  one archimedean statement: the geometric majorant is summable.

    * `qBorelCoeff q a n = aₙ / [n]_q!`, `partialQBorel`, `QGevrey1`:
      the weight-`[n]_q!` instances of `coeff`, `partialSum`, `Gevrey`.
    * `qFactReal_pos`: `[k]_q! > 0` for `q > 1`.
    * `summable_abs_qBorel_of_qGevrey1`, `summable_qBorel_of_qGevrey1`:
      q-Gevrey-1 ⇒ the q-Borel series converges on the disc `A·|z| < 1`.

  Archimedean step: T2 summable_abs_qBorel_of_qGevrey1

  Why QOU needs it: The $Q_\beta$ precision ladder extracts coefficients
  $c_k$ via q-factorial ratios on the substrate interval $q \in (1, 3/2)$.
  The q-Borel transform provides the analytic framework: the $c_k$
  extraction is exactly the q-Borel coefficient of the mass generating
  function. Connecting to the classical Borel engine (which feeds Watson
  uniqueness) goes through q→1 specialization (`coeff_eq_mul_ratio` with
  `v = n!`, `w = [n]_q!`).

  -- Ref: [leitner2026] q-borel-resummation, 1ppQ gap-closure
-/

import HeckeTemperleyLieb.QHookBound
import Mathlib.Analysis.SpecificLimits.Basic
import QOU.Core.WeightedBorelCoeff

namespace QOU.Mathlib.QBorel

open scoped Nat
open QOU.Archimedean.QHookBound QOU.Core.WeightedBorelCoeff

/-- `[k]_q! > 0` for `q > 1`: the q-factorial is a product of positive
    q-integers. The positivity anchor for the q-Borel weight. -/
theorem qFactReal_pos (q : ℝ) (hq : q > 1) (k : ℕ) :
    qFactReal q k > 0 := by
  unfold qFactReal
  apply Finset.prod_pos
  intro i _
  exact qInt_pos q hq (i + 1) (by omega)

/-- The q-Borel transform coefficient `aₙ / [n]_q!` (`Ring.inverse` = `⁻¹` over `ℝ`): weight `[n]_q!` in
    `QOU.Core.WeightedBorelCoeff.coeff`. -/
noncomputable abbrev qBorelCoeff (q : ℝ) (a : ℕ → ℝ) (n : ℕ) : ℝ :=
  coeff (qFactReal q) a n

/-- The partial q-Borel transform `Σ_{k=0}^{N} (aₖ/[k]_q!) zᵏ`. -/
noncomputable abbrev partialQBorel (q : ℝ) (a : ℕ → ℝ) (N : ℕ) (z : ℝ) : ℝ :=
  partialSum (qFactReal q) a N z

/-- q-Gevrey-1 bound `|aₙ| ≤ C · Aⁿ · [n]_q!`. -/
abbrev QGevrey1 (q : ℝ) (a : ℕ → ℝ) (C A : ℝ) : Prop :=
  Gevrey (qFactReal q) a C A

/-- **q-Gevrey-1 ⇒ absolute summability** of the q-Borel series on the
    disc `A·|z| < 1`: the geometric majorant `C (A|z|)ⁿ` of
    `abs_coeff_mul_pow_le` is summable. -/
theorem summable_abs_qBorel_of_qGevrey1 {q : ℝ} (hq : q > 1)
    {a : ℕ → ℝ} {C A z : ℝ} (h : QGevrey1 q a C A)
    (hA : 0 ≤ A) (hz : A * |z| < 1) :
    Summable (fun n => |qBorelCoeff q a n * z ^ n|) := by
  have hr : 0 ≤ A * |z| := mul_nonneg hA (abs_nonneg z)
  refine Summable.of_nonneg_of_le (fun n => abs_nonneg _)
    (fun n => abs_coeff_mul_pow_le (qFactReal_pos q hq)
      (fun n => (qFactReal_pos q hq n).ne'.isUnit) h z n) ?_
  exact (summable_geometric_of_lt_one hr hz).mul_left C

/-- q-Gevrey-1 ⇒ summability of the q-Borel series on the disc. -/
theorem summable_qBorel_of_qGevrey1 {q : ℝ} (hq : q > 1)
    {a : ℕ → ℝ} {C A z : ℝ} (h : QGevrey1 q a C A)
    (hA : 0 ≤ A) (hz : A * |z| < 1) :
    Summable (fun n => qBorelCoeff q a n * z ^ n) :=
  (summable_abs_qBorel_of_qGevrey1 hq h hA hz).of_abs

end QOU.Mathlib.QBorel
