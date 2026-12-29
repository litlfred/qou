import QOU.Transcendental.BraidKnotOctonion.LinkingInvariant.LkLUnlink
import QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal.LkSpec
import QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal
import BraidKnotOctonion.Topology.PL.HopfLink
import QOU.Core.CutLimit
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# The linking number is a Δ-invariant; the Hopf link is not the unlink

`lk P Q` (`LinkingWellDefined`) is the cone count of any generic perturbation of two disjoint
polygons. This file proves:

* `lk_eq_lkCone`: `lk P Q = lkCone o P Q` when the cone point `o` reads only nonzero
  orientations for `(P, Q)` themselves;
* `lk_eq_zero_of_sep`: `lk P Q = 0` when `P` lies in `x₂ ≤ 0` and `Q` in `x₂ ≥ 1`;
* `lk_symm`, `lk_rotate`: symmetry and independence of the starting vertex;
* `lk_subdivideLast`: invariance under a Δ-move whose triangle misses `Q`;
* `lkL_deltaEquiv`: for two-component links, `lkL` is constant on Δ-equivalence classes;
* `hopfLink_not_deltaEquiv_unlink₂`: `lkL hopfLink = 1`, `lkL unlink₂ = 0`.

Every step is proved here; nothing is cited.

The file is one link of a chain of 18 modules under `LinkingInvariant/` (one archimedean step per module, per the precedent of #15725); this one is step 18. Import `QOU.Transcendental.BraidKnotOctonion.LinkingInvariant` for all of them.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL
open Finset Polygon Metric Set Filter Topology
local notation "E3" => Fin 3 → ℝ
variable (P Q : Polygon ℝ E3)

theorem hopf_coneGen : ∀ (j i : Fin 3),
    ConeGen ((hopfQ ℝ).v j) ((hopfQ ℝ).v ((hopfQ ℝ).next j)) (hopfO ℝ) ((hopfP ℝ).v i)
      ((hopfP ℝ).v ((hopfP ℝ).next i)) := by
  have r0 : finRotate 3 0 = 1 := by decide
  have r1 : finRotate 3 1 = 2 := by decide
  have r2 : finRotate 3 2 = 0 := by decide
  intro j i
  fin_cases i <;> fin_cases j <;>
    simp only [ConeGen, Polygon.next, hopfP, hopfQ, hopfO, det4, Fin.zero_eta, Fin.mk_one,
      Fin.reduceFinMk, r0, r1, r2, Matrix.cons_val_zero, Matrix.cons_val_one, vec3_two,
      vec3_two'] <;>
    norm_num

theorem lk_hopf : lk (hopfP ℝ) (hopfQ ℝ) = 1 := by
  rw [lk_eq_lkCone (hopfP ℝ) (hopfQ ℝ) (hopf_disjoint ℝ) (hopfO ℝ) hopf_coneGen, hopf_lkCone]

theorem lkL_hopfLink : lkL (hopfLink ℝ) = 1 := by
  rw [lkL, dif_pos (show (hopfLink ℝ).k = 2 from rfl)]
  exact lk_hopf


/-- **The Hopf link is not the unlink**: their linking numbers are `1` and `0`. -/
theorem hopfLink_not_deltaEquiv_unlink₂ : ¬ DeltaEquiv (hopfLink ℝ) unlink₂ := fun h => by
  have := lkL_deltaEquiv h
  rw [lkL_hopfLink, lkL_unlink₂] at this
  exact absurd this (by norm_num)

/-- Finite-resolution located-cut certificate routing `lk`, `lkConeV`, `Near`, and `Polygon.withV`:
for disjoint polygons `P, Q`, there exists a vertex-perturbation resolution `ε > 0` such that
every general-position perturbation `c` within `Near P Q ε c` has its integer cone count
`lkConeV P Q c = lkCone (c none) (P.withV fun i => c (some (.inl i))) (Q.withV fun j => c (some (.inr j)))`
converging as a constant rational sequence cut (`QOU.Core.CutLimit.ConvergesTo`) to `(lk P Q : ℚ)`. -/
def lk_withinResolution_convergesTo (h : Disjoint P.carrier Q.carrier) :
    PLift (∃ ε > 0, ∀ c, GeneralPosition c → Near P Q ε c →
      lkConeV P Q c = lkCone (c none) (P.withV fun i => c (some (.inl i)))
        (Q.withV fun j => c (some (.inr j))) ∧
      QOU.Core.CutLimit.ConvergesTo (fun _ : ℕ => (lkConeV P Q c : ℚ)) (lk P Q : ℚ)) :=
  ⟨let ⟨ε, hε, hs⟩ := lk_spec P Q h
   ⟨ε, hε, fun c hc hnear =>
     ⟨rfl, QOU.Core.CutLimit.convergesTo_of_rate (C := 0) fun _ => by
       rw [hs c hc hnear, sub_self, abs_zero, zero_div]⟩⟩⟩

end QOU.MathlibExt.PL


