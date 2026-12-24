import QOU.Transcendental.Nuclear.FiveTwoPairSaddle.ArgMemIcoOfReNonpos

/-!
# `FiveTwoPairSaddle`, step 10 of 13: `conj_ne_pi_aux`

Split from `QOU.Transcendental.Nuclear.FiveTwoPairSaddle` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoPairSaddle.lean`.

Archimedean step: T1 conj_ne_pi_aux
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Complex Real QOU.MathlibExt

/-! ## The four regime bounds: moved to Core

Owner card 2026-12-07, *"Yes, retire to fsh-guts and rewire"*. The regime bounds
`abs_argSum_lt_of_re_pos`, `abs_argSum_lt_of_im_mul_nonpos`, `abs_argSum_lt_of_re_mul_nonpos`,
`abs_argSum_lt_of_re_div_nonpos`, `abs_argSum_lt_of_re_mul_or_div_nonpos` and
`abs_argSum_lt_of_real_neg` were order arithmetic on `arg`. They now live in Core over an abstract
argument, `QOU.QuantumGroup.CayleyBranchCuts.argSumθ_bound_*` (`QOU/QuantumGroup/CayleyArgWrap.lean`),
and are used here through the single archimedean step `arg_argLike`. With
`wraps_cancel_iff_bound`, each bound is exactly the cancellation of the three integer wraps
of `argSum_eq_wraps`. The file before the move is on the fsh-guts branch at
`fsh-guts/deprecated/lean/QOU/Transcendental/Nuclear/FiveTwoPairSaddle.lean` (2c7743b10). -/

/-! ## The conjugate branch, for free

`Ypair.2 = conj Ypair.1`, and on `|x| = 1` conjugation **swaps** `x·y` with
`y/x` — because `conj x = x⁻¹` there. So `argSum x (conj y) = −argSum x y`: the
two middle terms exchange places and every term flips sign.

⚠ This is the ONLY correct symmetry between the branches. Route 38's first draft
of the regime gates tried to mirror each inequality separately with a sign
factor and failed: `Im(x·y)` for one branch pairs with `Im(y/x)` for the
**other**, not with itself.

⚠ And the four `arg ≠ π` side conditions are not decoration. `arg_conj` is
`if arg x = π then π else -arg x`, so a term sitting on `log`'s cut does **not**
flip — it would break the identity by `2π`, which is exactly the size of the
error that matters here. Each is discharged from `notCut` at the call site:
`w ∈ notCut` with `Im w = 0` forces `Re w < 1`, hence `Re (1 − w) > 0`, hence
`arg (1 − w) = 0`. -/

theorem conj_ne_pi_aux {z : ℂ} (h : z.arg ≠ Real.pi) :
    ((starRingEnd ℂ) z).arg = -z.arg := by
  rw [Complex.arg_conj, if_neg h]

end QOU.QBeta.FiveTwoDeformedSaddle
