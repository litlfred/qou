/-
Copyright (c) 2026 Quantum Observable Universe. All rights reserved.
Licensed under CC BY 4.0.
-/
import QOU.StandardModel.AlphaEmFormBMonotonicityAndTwoLoop

set_option autoImplicit false

/-!
# Proof Witness for `prf:alpha-em-specht-exclusion-and-two-loop-monotone`

Packages the auxiliary step-by-step lemmas invoked in
[`prf:alpha-em-specht-exclusion-and-two-loop-monotone`](alpha-em-specht-exclusion-and-two-loop-monotone-proof.md)
from [`QOU.StandardModel.AlphaEmSpechtHookExclusion90`](../../quantum-observable-universe/lean/QOU/StandardModel/AlphaEmSpechtHookExclusion90.lean)
and [`QOU.StandardModel.AlphaEmFormBMonotonicityAndTwoLoop`](../../quantum-observable-universe/lean/QOU/StandardModel/AlphaEmFormBMonotonicityAndTwoLoop.lean)
with zero transcendental imports.

-- Ref: [leitner2026] prf:alpha-em-specht-exclusion-and-two-loop-monotone — proof block
-/

namespace QOU.StandardModel.AlphaEmSpechtAndTwoLoopProofBlock

open QOU.StandardModel.AlphaEmSpechtHookExclusion90
open QOU.StandardModel.AlphaEmFormBMonotonicityAndTwoLoop

/-- Auxiliary step-by-step witness bundle for `prf:alpha-em-specht-exclusion-and-two-loop-monotone`. -/
theorem prf_alpha_em_specht_exclusion_and_two_loop_monotone_steps
    {R : Type*} [CommRing R] (q : Rˣ) (A : R)
    {T0 q2 h μ₁ A_B A_q : ℚ}
    (hq2 : 0 < q2) (hμ : 0 < μ₁) (hT : T0 ≤ 147) (hH : q2 * μ₁ ≤ 1)
    (hAB : 125 ≤ A_B) (hAq : 125 ≤ A_q)
    (hrootB : emClearedCubic T0 (q2 * μ₁) (q2 * μ₁ * h ^ 2) A_B = 0) :
    (∀ lam : List ℕ, IsPartition 9 lam →
      ¬ (∀ (R' : Type) [CommRing R'] (q' : R'ˣ),
          qFactBalU q' 9 = (qIntBalU q' 9 * qIntBalU q' 10) * qHookProdU q' lam)) ∧
    (∀ lam : List ℕ, IsPartition 10 lam →
      ¬ (∀ (R' : Type) [CommRing R'] (q' : R'ˣ),
          qFactBalU q' 10 = (qIntBalU q' 9 * qIntBalU q' 10) * qHookProdU q' lam)) ∧
    qIntBalU q 2 * (A - ((q : R) - (↑q⁻¹ : R)) ^ 2) =
      (A + 4) * qIntBalU q 2 - (qIntBalU q 2) ^ 3 ∧
    (((∃ δ : ℚ, 0 ≤ δ ∧ IsAlgebraicTwoLoopBringRoot T0 q2 h μ₁ δ A_q) ↔ A_B ≤ A_q) ∧
      (IsAlgebraicTwoLoopBringRoot T0 q2 h μ₁ 0 A_q ↔ A_q = A_B)) :=
  ⟨no_specht_nine_or_ten_matches_tree_identically.1,
   no_specht_nine_or_ten_matches_tree_identically.2,
   formB_loop_chord_identity q A,
   unpinned_twoLoop_envelope_iff_ge_formB_rat hq2 hμ hT hH hAB hAq hrootB⟩

end QOU.StandardModel.AlphaEmSpechtAndTwoLoopProofBlock
