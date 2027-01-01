/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.BarEvenVertexConjugateMass

set_option autoImplicit false

/-!
# Folio Block Lean Witness — `prop:charm-lock-coefficient-from-bar-even-mass`

Re-exports, for
[`prop:charm-lock-coefficient-from-bar-even-mass`](charm-lock-coefficient-from-bar-even-mass.md),
the three items proved in
[`QOU.StandardModel.BarEvenVertexConjugateMass`](../../quantum-observable-universe/lean/QOU/StandardModel/BarEvenVertexConjugateMass.lean):
the norm of the Georgi–Jarlskog vertex, `c10 = [3]_q²` under premise B, and the equivalence of
the norm-form charm lock with the lepton-square lock.

-- Ref: [leitner2026] prop:charm-lock-coefficient-from-bar-even-mass — content block
-/

namespace QOU.StandardModel.CharmLockCoefficientFromBarEvenMassBlock

open QOU.StandardModel.BarEvenVertexConjugateMass

/-- Item 2 of `prop:charm-lock-coefficient-from-bar-even-mass`: under premise B, `c10 = [3]_q²`. -/
theorem prop_charm_lock_coefficient_from_bar_even_mass {R : Type*} [CommRing R]
    {q qinv : R} {bar : R →+* R} {g gC N : R}
    [inst : BarEvenVertexConjugateMass R q qinv bar g gC N]
    (hg : g = gjVertex q qinv) (hreg : (q ^ 8 - qinv ^ 8) * three q qinv ^ 2 ≠ 0) :
    gC = gjVertexBar q qinv ∧ N = three q qinv ^ 2 :=
  ⟨conj_coupling_eq_bar (inst := inst) hg hreg, c10_eq_three_sq (inst := inst) hg hreg⟩

/-- Full three-item bundled package for `prop:charm-lock-coefficient-from-bar-even-mass`,
re-exporting `QOU.StandardModel.BarEvenVertexConjugateMass.charm_lock_bar_even_vertex_package`
with each item's exact hypotheses. -/
theorem charm_lock_bar_even_vertex_package {R : Type*} [CommRing R]
    (q qinv : R) (bar : R →+* R)
    (hq_inv : q * qinv = 1) (hbar_q : bar q = qinv) (hbar_inv : ∀ x, bar (bar x) = x) :
    (bar (gjVertex q qinv) = gjVertexBar q qinv ∧
      gjVertex q qinv * gjVertexBar q qinv = three q qinv ^ 2 ∧
      bar (gjVertex q qinv * gjVertexBar q qinv) = gjVertex q qinv * gjVertexBar q qinv ∧
      bar (three q qinv ^ 2) = three q qinv ^ 2 ∧
      gjVertex q qinv ^ 2 - gjVertexBar q qinv ^ 2 = (q ^ 8 - qinv ^ 8) * three q qinv ^ 2) ∧
    (∀ (g gC N : R) [BarEvenVertexConjugateMass R q qinv bar g gC N],
      g = gjVertex q qinv → (q ^ 8 - qinv ^ 8) * three q qinv ^ 2 ≠ 0 →
        gC = gjVertexBar q qinv ∧ N = three q qinv ^ 2) ∧
    (∀ (g gC N : R) [BarEvenVertexConjugateMass R q qinv bar g gC N],
      g = gjVertex q qinv → (q ^ 8 - qinv ^ 8) * three q qinv ^ 2 ≠ 0 →
      ∀ (yb yb' ytau ytau' ys ys' ymu ymu' yc yt : R),
        ((yb * yb' = ytau * ytau' → ymu * ymu' = g * gC * (ys * ys') →
          ((yb * yb' * yc = three q qinv ^ 2 * (ys * ys') * yt) ↔
            (ytau * ytau' * yc = ymu * ymu' * yt))) ∧
         (yb = ytau → yb' = ytau' → ymu = g * ys → ymu' = gC * ys' →
          yb * yb' = ytau * ytau' ∧ ymu * ymu' = g * gC * (ys * ys')))) :=
  QOU.StandardModel.BarEvenVertexConjugateMass.charm_lock_bar_even_vertex_package
    q qinv bar hq_inv hbar_q hbar_inv

end QOU.StandardModel.CharmLockCoefficientFromBarEvenMassBlock
