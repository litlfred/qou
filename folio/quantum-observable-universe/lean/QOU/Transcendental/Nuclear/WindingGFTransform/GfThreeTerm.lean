import QOU.Transcendental.Nuclear.WindingGFTransform.Reindexed
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Topology.Algebra.InfiniteSum.Basic
import Mathlib.Topology.Algebra.InfiniteSum.Field
import Mathlib.Topology.Algebra.InfiniteSum.NatInt
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import QOU.Transcendental.Nuclear.PhiBSArgumentIdentificationReal
import QOU.Transcendental.Nuclear.PhiBSArgumentIdentificationReal.ExistsCsVanishing

/-!
# `WindingGFTransform`, step 2 of 8: `gf_three_term`

Split from `QOU.Transcendental.Nuclear.WindingGFTransform` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 gf_three_term
-/

namespace QOU.QBeta.WindingGFTransform
open Complex

/-- **The winding generating-function three-term functional equation**
(conditional on the annihilator class). For `s > 0`, `w ≠ 0`, and `HasSum`
hypotheses for the three rows at their arguments — row `m` at `w`, row
`m−1` at `w/s`, row `m+1` at `s·w` — the sums satisfy

  `c₋ · F_{m−1}(w/s) + P_m(w) · F_m(w) + c₊ · F_{m+1}(s·w) = 0`

with `c₋ = −s^{m+1}w + s^{−m−1}w⁻¹`, `c₊ = −s^{m−1}w + s^{−m+1}w⁻¹`, and
`P_m` the middle Laurent polynomial. Since `|1/s| > 1` at the substrate,
solving for `F_{m−1}(w/s)` is the exact outward continuation step. -/
theorem gf_three_term {s : ℝ} (hs : 0 < s) {I : ℤ → ℤ → ℝ}
    [A : FourOneIndexAnnihilated s I] {m : ℤ} {w : ℂ} (hw : w ≠ 0)
    {Fm Fdn Fup : ℂ}
    (hFm : HasSum (fun e : ℤ => (I m e : ℂ) * w ^ e) Fm)
    (hFdn : HasSum (fun e : ℤ => (I (m - 1) e : ℂ) * (w / (s : ℂ)) ^ e) Fdn)
    (hFup : HasSum (fun e : ℤ => (I (m + 1) e : ℂ) * ((s : ℂ) * w) ^ e) Fup) :
    (-(s : ℂ) ^ (m + 1) * w + (s : ℂ) ^ (-m - 1) * w⁻¹) * Fdn
      + (-(s : ℂ) ^ (3 * m) * w ^ (3 : ℤ) + (s : ℂ) ^ (2 * m) * w ^ (2 : ℤ)
          + (s : ℂ) ^ (m - 2) * ((s : ℂ) ^ (4 : ℤ) + (s : ℂ) ^ (2 : ℤ) + 1) * w
          - (s : ℂ) ^ (-m - 2) * ((s : ℂ) ^ (4 : ℤ) + (s : ℂ) ^ (2 : ℤ) + 1) * w⁻¹
          - (s : ℂ) ^ (-(2 * m)) * w ^ (-2 : ℤ)
          + (s : ℂ) ^ (-(3 * m)) * w ^ (-3 : ℤ)) * Fm
      + (-(s : ℂ) ^ (m - 1) * w + (s : ℂ) ^ (-m + 1) * w⁻¹) * Fup = 0 := by
  have hs0 : (s : ℂ) ≠ 0 := by
    exact_mod_cast (ne_of_gt hs)
  -- the ten reindexed-and-scaled HasSum instances (one per expanded term)
  have h1 := reindexed hFdn (-1) (-(s : ℂ) ^ (m + 1) * w)
  have h2 := reindexed hFdn 1 ((s : ℂ) ^ (-m - 1) * w⁻¹)
  have h3 := reindexed hFm (-3) (-(s : ℂ) ^ (3 * m) * w ^ (3 : ℤ))
  have h4 := reindexed hFm (-2) ((s : ℂ) ^ (2 * m) * w ^ (2 : ℤ))
  have h5 := reindexed hFm (-1)
    ((s : ℂ) ^ (m - 2) * ((s : ℂ) ^ (4 : ℤ) + (s : ℂ) ^ (2 : ℤ) + 1) * w)
  have h6 := reindexed hFm 1
    (-(s : ℂ) ^ (-m - 2) * ((s : ℂ) ^ (4 : ℤ) + (s : ℂ) ^ (2 : ℤ) + 1) * w⁻¹)
  have h7 := reindexed hFm 2 (-(s : ℂ) ^ (-(2 * m)) * w ^ (-2 : ℤ))
  have h8 := reindexed hFm 3 ((s : ℂ) ^ (-(3 * m)) * w ^ (-3 : ℤ))
  have h9 := reindexed hFup (-1) (-(s : ℂ) ^ (m - 1) * w)
  have h10 := reindexed hFup 1 ((s : ℂ) ^ (-m + 1) * w⁻¹)
  -- total: HasSum of the pointwise ten-term family (nested adds)
  have htot := ((((((((h1.add h2).add h3).add h4).add h5).add h6).add
    h7).add h8).add h9).add h10
  -- the family is pointwise zero: each summand collection is w^e times the
  -- (cast) annihilator relation
  have h0 := htot.unique (a₂ := 0) ?_
  · linear_combination h0
  · convert (hasSum_zero : HasSum (fun _ : ℤ => (0 : ℂ)) 0) using 2
    rename_i e
    have hrel := A.rel m e
    have hrelC : ((
        -s ^ (m - e + 2) * I (m - 1) (e - 1) + s ^ (-m - e - 2) * I (m - 1) (e + 1)
        - s ^ (3 * m) * I m (e - 3) + s ^ (2 * m) * I m (e - 2)
        + s ^ (m - 2) * (s ^ (4 : ℤ) + s ^ (2 : ℤ) + 1) * I m (e - 1)
        - s ^ (-m - 2) * (s ^ (4 : ℤ) + s ^ (2 : ℤ) + 1) * I m (e + 1)
        - s ^ (-(2 * m)) * I m (e + 2) + s ^ (-(3 * m)) * I m (e + 3)
        - s ^ (e + m - 2) * I (m + 1) (e - 1) + s ^ (e - m + 2) * I (m + 1) (e + 1) : ℝ) : ℂ)
        = 0 := by
      exact_mod_cast congrArg (fun x : ℝ => (x : ℂ)) hrel
    -- cast to ℂ first, then normalize every variable-exponent power to the
    -- atoms (↑s)^m, (↑s)^e, w^e on BOTH sides (2m/3m exponents commuted so
    -- zpow_mul lands on powers of the s^m atom), clear inverses with the
    -- atom-nonzero facts, and close: the family is exactly w^e · (relation).
    push_cast at hrelC
    have hXne : (s : ℂ) ^ m ≠ 0 := zpow_ne_zero _ hs0
    have hYne : (s : ℂ) ^ e ≠ 0 := zpow_ne_zero _ hs0
    have hWne : w ^ e ≠ 0 := zpow_ne_zero _ hw
    simp only [div_zpow, mul_zpow, sub_eq_add_neg, zpow_add₀ hs0,
      zpow_add₀ hw, zpow_neg, zpow_one,
      show (2 : ℤ) * m = m * 2 from mul_comm _ _,
      show (3 : ℤ) * m = m * 3 from mul_comm _ _,
      zpow_mul] at hrelC ⊢
    field_simp at hrelC ⊢
    linear_combination (w ^ e : ℂ) * hrelC
end QOU.QBeta.WindingGFTransform
