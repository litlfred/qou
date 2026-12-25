/-
Copyright (c) 2026 litlfred. All rights reserved.

# The colored Lawrence–Rozansky bare amplitude, as a real trigonometric theorem

Archimedean companion to
[`KeystoneLRModulusFold.lean`](KeystoneLRModulusFold.lean) (PR #3822), the W_λ
keystone's last open piece (targets m_p / m_μ, Subgoal-2). That file proves the
**algebraic core** of the modulus identity over a generic field, carrying the
trigonometric value `sin²(mπ/5) = (10∓2√5)/16` only as a *rational-in-`s`
surrogate* (`(10−2s)/16`, `s² = 5`) — the real amplitude
`A_m(1) = (2/√5)·sin(mπ/5)` was explicitly "not a Lean theorem" (machine-evidence
only).

This file discharges exactly that gap — the step flagged **Lean-ready** in
[`docs/audits/2026-07-18-lr-modulus-bare-amplitude-exact.md`](../../../../../docs/audits/2026-07-18-lr-modulus-bare-amplitude-exact.md):
promote the bare-amplitude identity from a comment to a proved theorem about the
actual `Real.sin`. It closes the `loc_matches` / `bwS0_eq_hecke` gate's
bare-amplitude *precondition* (not the keystone; the archimedean q₀-continuation
of the folded root identity, #3652/#3681, remains open).

Genuinely archimedean (`Real.sin`, `Real.sqrt`, `Real.pi`) ⇒ base ring `ℝ`
(§7c: the archimedean specialisation lives in a separate file from the
generic-field algebraic core).

## Results (sorry-free)

* `sin_sq_pi_div_five` : `sin²(π/5) = (10 − 2√5)/16` — the first flat connection.
* `sin_sq_two_pi_div_five` : `sin²(2π/5) = (10 + 2√5)/16` — the Galois conjugate.
* `amplitude_first` : `A₁(1)² = ((2/√5)·sin(π/5))² = 4/(10 + 2√5) = 4/D²(ζ¹)`.
* `amplitude_second` : `A₂(1)² = ((2/√5)·sin(2π/5))² = 4/(10 − 2√5) = 4/D²(ζ²)`.
* `sin_sq_three_pi_div_five`, `sin_sq_four_pi_div_five` : the reflected node values
  (`sin(3π/5)=sin(2π/5)`, `sin(4π/5)=sin(π/5)`).
* `colored_modulus_phi_node` : the **colored (α ≥ 2)** amplitude at a `[α]=φ` Ê₈ node
  (marks 2, 3), `A₁(α)²·D²(ζ¹) = 4·φ²`, `φ = (1+√5)/2` — with `amplitude_first`
  (`[α]=1` nodes) and `qi φ 5 = 0` this closes `A₁(α)²·D²(ζ¹) = 4·[α]²` at every
  Ê₈ node, i.e. `W_λ ∝ [mark λ]²`.
* `phi_node_is_qi_two` : the `φ`-node value is the companion's fold integer `qi φ 2`.

The `4/(10 ± 2√5)` right-hand sides are `4/D²(ζ^m)` for the Ê₈ fold normalizers
`D²(ζ¹) = 10 + 2√5`, `D²(ζ²) = 10 − 2√5` proved in the companion
(`D2_E8_first_fold`, `D2_E8_second_fold` at `φ = (1+√5)/2`). So `A_m(1)` is the
vacuum modular-S element `S_{00}(ζ^m) = 2/D(ζ^m)` — derived from established exact
quantities, not extracted.

**Honest scope.** Closes the bare-amplitude precondition only. No `c_k` value; no
fit; nothing wired; L2 unchanged (2/7); the q₀-continuation gate stays open.

-- Ref: [leitner2026] docs/audits/2026-07-18-lr-modulus-bare-amplitude-exact.md
-- Ref: [hikami2005brieskorn] https://doi.org/10.1142/S0129167X05003004 (eqs. 2.11–2.12, 3.1, 3.8, Thm. 10)
-/
import QOU.Transcendental.BraidKnotOctonion.KeystoneLRAmplitudeReal.PhiNodeIsQiTwo
import BraidKnotOctonion.KeystoneLRModulusFold
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!

This file is split into a chain under `KeystoneLRAmplitudeReal/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; it is the chain end.
Names and namespaces are unchanged.

-/
