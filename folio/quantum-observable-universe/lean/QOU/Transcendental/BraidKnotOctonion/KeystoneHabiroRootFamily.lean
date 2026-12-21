/-
Copyright (c) 2026 litlfred. All rights reserved.

# The Habiro root family supplies the interpolation points for `bwS0_eq_hecke`

Archimedean companion to
[`KeystoneGaugeRowRigidity.lean`](KeystoneGaugeRowRigidity.lean).  The rigidity
reduction `bwS0_eq_hecke_of_rigidity` needs the gauge row and the value-map
polynomial to agree at **more distinct fold points than their degree** — then they
are equal, and the continuation to `q₀` is forced.  This file supplies those points
from the **root-of-unity family** (the WRT / Habiro data): the fold values
`t_k = ζ + ζ⁻¹ = 2cos(kπ/N)` at level `N` are **all distinct** (`cos` is strictly
antitone on `[0, π]`), so the fibre roots up to level `N` give `N − 1` distinct
interpolation points.

Hence the antecedent of the rigidity reduction is met by **agreement of the gauge
row with the value map across the fibre roots up to any level `N > deg + 1`** — a
*concrete physical* condition (the WRT invariant equals the modular datum at each
root), replacing the abstract "enough points."  `KeystoneLRAmplitudeReal` (#4365)
supplies the `Σ(2,3,5)` slice of that agreement; the full antecedent is the Habiro
root-family agreement (Habiro-injectivity, #3681).

## Results (sorry-free)

* `foldValue_injOn` — `k ↦ 2cos(kπ/N)` is injective on `[1, N−1]` (distinct roots).
* `foldPoints_card` — the finset of fold values has `N − 1` elements.
* `eq_of_root_family_agreement` — if the gauge row and value-map polynomials agree
  on the level-`N` fold points and both have degree `< N − 1`, they are equal (hence
  agree at the substrate `t₀`).

**Honest scope (STRICT).** This proves the *interpolation-points* half of the
Habiro root-family agreement — that enough distinct points exist and that agreement
on them forces equality.  It does **not** prove that the gauge row `bwS0` actually
agrees with the value map at those roots (that is the WRT = modular-data content,
of which #4365 is the `Σ(2,3,5)` case) nor that `bwS0` is a bounded-degree
polynomial (Habiro rigidity, cited).  No `c_k`; no fit; nothing wired.

-- Ref: [leitner2026] docs/coordination/s5-so3-keystone.md
-- Ref: [habiro2004] https://doi.org/10.1007/s00222-007-0071-0
-/
import BraidKnotOctonion.KeystoneGaugeRowRigidity
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

namespace QOU.BraidKnot.KeystoneHabiroRootFamily

/-! Archimedean step: T3 `angle_mem_Icc`. The remaining 3 statement(s) of this file are one per module in the `KeystoneHabiroRootFamily/` chain; import `QOU.Transcendental.BraidKnotOctonion.KeystoneHabiroRootFamily.EqOfRootFamilyAgreement` for all of them. -/

open Polynomial Real

/-- The fold value of the level-`N`, index-`k` fibre root: `t_k = ζ + ζ⁻¹ =
2cos(kπ/N)`. -/
noncomputable def foldValue (N k : ℕ) : ℝ := 2 * Real.cos ((k : ℝ) * π / N)

/-- The angle `kπ/N` lies in `[0, π]` when `k ≤ N` (and `0 < N`). -/
theorem angle_mem_Icc {N k : ℕ} (hN : 0 < N) (hk : k ≤ N) :
    (k : ℝ) * π / N ∈ Set.Icc (0 : ℝ) π := by
  have hNpos : (0 : ℝ) < N := by exact_mod_cast hN
  refine ⟨by positivity, ?_⟩
  rw [div_le_iff₀ hNpos]
  have hkN : (k : ℝ) ≤ N := by exact_mod_cast hk
  nlinarith [Real.pi_pos, hkN]


end QOU.BraidKnot.KeystoneHabiroRootFamily
