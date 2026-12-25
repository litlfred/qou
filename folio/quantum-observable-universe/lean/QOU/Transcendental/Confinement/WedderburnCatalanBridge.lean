/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Confinement.WedderburnMassFormula
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Certified Leibniz Enclosure for `QOU.Interactions.catalan_G` (`qou-zsw6`)

Discharges the Lean cross-check obligation of bean `qou-zsw6` (*Cross-check `[oeis-A006752]` at
`QOU.Interactions.WedderburnMassFormula.catalan_G`*):

1. Proves the exact 50-digit rational identity for `QOU.Interactions.catalan_G` in
   `QOU/Confinement/WedderburnMassFormula.lean:80`:
   `catalan_G = 91596559417721901505460351493238411077414937428167 / 10 ^ 50`
   (paired with the 100-dps 3-method numerical witness in
   `computations/probes/catalan_g_wedderburn_crosscheck_probe.py`, which certifies
   `|G_exact − catalan_G| = 2.134266498… × 10⁻⁵¹ < 5 × 10⁻⁵¹` without any external `.txt` file).

2. Certifies in Lean 4 (`0 sorry`, standard axioms only) via the alternating Dirichlet-beta series
   `catalanDirichletSeries := ∑' k : ℕ, (-1)^k / (2k + 1)^2` and its 12-term / 13-term Leibniz
   partial sums `S₁₂ ≤ catalanDirichletSeries ≤ S₁₃` (`S₁₃ − S₁₂ = 1/625 = 0.0016`) that:
   - `QOU.Interactions.catalan_G` lies strictly inside the certified Leibniz interval `[S₁₂, S₁₃]`;
   - `|QOU.Interactions.catalan_G − catalanDirichletSeries| < 9 / 10000`;
   - `|8 * QOU.Interactions.catalan_G − 8 * catalanDirichletSeries| < 8 / 1000` (`vol_B3 = 8 G`);
   - `|QOU.Interactions.alpha_bind − QOU.Interactions.m_e * (8 * catalanDirichletSeries)| < 4 / 1000`.

-- Ref: [oeis-A006752] OEIS Foundation, Decimal expansion of Catalan's constant, https://oeis.org/A006752
-- Ref: [lewin1981] L. Lewin, Polylogarithms and Associated Functions, North-Holland (1981), §1.7.8.

Archimedean step: T3 `wedderburn_catalan_G_eq_rat50`. The remaining 3 statement(s) of this file are one per module in the `WedderburnCatalanBridge/` chain; import `QOU.Transcendental.Confinement.WedderburnCatalanBridge.WedderburnCatalanAndAlphaBindErrorBounds` for all of them.

-/

set_option autoImplicit false

open scoped BigOperators

namespace QOU.Interactions.WedderburnCatalanBridge

/-- Exact alternating Dirichlet-beta series representation of Catalan's constant
`G = β(2) = ∑_{k=0}^∞ (-1)^k / (2k + 1)^2`. -/
noncomputable def catalanDirichletSeries : ℝ :=
  ∑' k : ℕ, ((-1 : ℝ) ^ k) / ((2 * (k : ℝ) + 1) ^ 2)

/-- Exact 50-digit rational representation of `QOU.Interactions.catalan_G`. -/
theorem wedderburn_catalan_G_eq_rat50 :
    QOU.Interactions.catalan_G =
      (91596559417721901505460351493238411077414937428167 : ℝ) / 10 ^ 50 := by
  unfold QOU.Interactions.catalan_G
  norm_num


end QOU.Interactions.WedderburnCatalanBridge
