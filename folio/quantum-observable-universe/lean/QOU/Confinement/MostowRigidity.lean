import Mathlib.Data.Real.Basic
import Mathlib.Tactic.NormNum

/-!
# QOU.Encounter.MostowRigidity

Conditional-class axiomatisation of Mostow rigidity for the geometric face of confinement
(§3b conditional-class pattern).

## What this module provides

- `MostowRigidity` — `class` whose fields are real numerical invariants (`volume`, `mostow_gap`)
  plus their non-negativity / positivity witnesses.
- `mass_rigidity_of_mostow` — fully proved conditional theorem concluding `0 ≤ volume` and
  `volume < volume + mostow_gap`.
- `volumeInvariant` / `volumeInvariant_nonneg` / `mass_eigenvalue_isolated` — generic accessors
  and conditional consumers.
- `Unknot`, `FigureEight`, `Knot5_2` — knot-complement type markers, together with the rational
  `MostowRigidity.unknot` instance (`volume = 0`, `mostow_gap = 1`).

The transcendental Clausen / Bloch–Wigner instances `MostowRigidity.figureEight` and
`MostowRigidity.knot5_2` (and their exact volume-ordering theorems) live in
`QOU.Transcendental.Confinement.MostowRigidityReal` (`epic qou-dk7p`).

## References

- [mostow1968] Mostow, *Quasi-conformal mappings in n-space and the rigidity of hyperbolic space
  forms*, Pub. IHES (1968).
- [thurston1978] Thurston, *Geometry and topology of three-manifolds*, lecture notes (1978-79).
- [neumann-zagier1985] Neumann–Zagier, *Volumes of hyperbolic three-manifolds*, Topology (1985).
- [witten2011] Witten, *Analytic continuation of Chern-Simons theory* (2011).
-/

set_option autoImplicit false
set_option linter.dupNamespace false

namespace QOU.Encounter.MostowRigidity

/-- **Mostow rigidity (conditional class)**.

    Ref: [mostow1968] -/
class MostowRigidity (M : Type*) where
  /-- Hyperbolic volume invariant of `M`. Convention: `volume = 0` for non-hyperbolic complements. -/
  volume : ℝ
  /-- Volume is non-negative. -/
  volume_nonneg : 0 ≤ volume
  /-- Strictly positive lower bound on the distance from `volume` to the next distinct value in
      the hyperbolic-volume spectrum. -/
  mostow_gap : ℝ
  /-- The Mostow gap is strictly positive. -/
  mostow_gap_pos : 0 < mostow_gap

/-- **Mass rigidity from Mostow** — fully-proved downstream conditional theorem. -/
theorem mass_rigidity_of_mostow {M : Type*} [h : MostowRigidity M] :
    0 ≤ h.volume ∧ h.volume < h.volume + h.mostow_gap :=
  ⟨h.volume_nonneg, lt_add_of_pos_right h.volume h.mostow_gap_pos⟩

/-- **Volume of the categorical mass eigenvalue** — extraction helper. -/
def volumeInvariant (M : Type*) [h : MostowRigidity M] : ℝ :=
  h.volume

theorem volumeInvariant_nonneg (M : Type*) [h : MostowRigidity M] :
    0 ≤ volumeInvariant M :=
  h.volume_nonneg

/-- Type marker for the unknot complement. -/
structure Unknot

/-- Type marker for the figure-eight knot complement `4_1`. -/
structure FigureEight

/-- Type marker for the `5_2` knot complement. -/
structure Knot5_2

/-- **Concrete instance: unknot complement** (degenerate hyperbolic case, `volume = 0`).

    Ref: [thurston1978] §6 -/
instance unknot : MostowRigidity Unknot where
  volume := 0
  volume_nonneg := le_refl 0
  mostow_gap := 1
  mostow_gap_pos := by norm_num

/-- **Downstream consumer: mass eigenvalue is isolated**. -/
theorem mass_eigenvalue_isolated (M : Type*) [h : MostowRigidity M] :
    0 < h.mostow_gap :=
  h.mostow_gap_pos

example : (0 : ℝ) < (inferInstance : MostowRigidity Unknot).mostow_gap :=
  mass_eigenvalue_isolated Unknot

end QOU.Encounter.MostowRigidity
