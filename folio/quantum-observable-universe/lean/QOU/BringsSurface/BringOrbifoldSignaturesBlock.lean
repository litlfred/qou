import QOU.BringsSurface.BringReflectionParity
import QOU.BringsSurface.BringOrbifoldSignatures

/-!
# Orbifold signatures of the symmetry quotients of Bring's surface: fixed cells from the map

Owner ruling 2026-12-11 ("Formalise now"), block `prop:bring-orbifold-signatures`. The earlier
reference `cone_orders_derived` applies the cone-point formula of item (i) to class distributions
taken from an enumeration probe, and checks the item (ii) table (also from the probe) only for
consistency. This module computes the fixed cells behind the formula from the map itself.

* **Fixed cells of every element** (`fixed_cells_every_element`): counted over all `120` darts
  for the seven class representatives, and transported to every conjugate by the dart bijection
  `x ↦ y x` (`vFix_conj`, `eFix_conj`, `fFix_conj`). A double transposition or `4`-cycle fixes
  `2` vertices, a transposition reverses `6` edges, a `5`-cycle fixes `4` faces, and nothing else
  fixes a cell.
* **These are the inputs of the cone formula** (`formula_inputs_are_fixed_cells`): the values
  `chiC0`, `chiC1`, `chiC2` used by `cellCounts` are these counts, so the cone orders of all `19`
  quotients (`cone_orders_derived`) rest on counted fixed cells and the class distributions.

Not formalised here: the class distributions of the `19` subgroup classes (table
`subgroupClasses`, from the enumeration probe) and that they exhaust the subgroups up to
conjugacy; the Burnside double count turning fixed cells into cells with stabiliser of order
exactly `d`, and orbit–stabiliser turning these into `d · n_d / |H|` orbits;
the identification of orbits of cells with nontrivial stabiliser with the cone points of the
orbifold (Thurston, ch. 13), and the item (ii) table, which still comes from the quotient
complexes computed in `computations/probes/bring_orbifold_signatures_probe.py`; Lean checks it
against (iii) and the mirror criterion (`orbifold_rh_refl`, `boundary_iff_reflection`).
-/

namespace QOU.Brings.OrbifoldSignaturesBlock

open Equiv QOU.BringRegularMap QOU.Brings.ReflectionParity QOU.Brings.OrbifoldSignatures
  QOU.Brings.SymmetryQuotientGenus

set_option maxRecDepth 100000

/-! ## Fixed cells -/

/-- Darts over a fixed vertex of `g`: `x⁻¹ g x ∈ ⟨S⟩` (four darts per vertex). -/
def vFix (g : Perm (Fin 5)) : ℕ := (Finset.univ.filter (fun x => x⁻¹ * g * x ∈ vStab)).card
/-- Darts over an edge reversed by `g`: `g x = x A` (two darts per edge). -/
def eFix (g : Perm (Fin 5)) : ℕ := (Finset.univ.filter (fun x => g * x = x * A)).card
/-- Darts over a fixed face of `g`: `x⁻¹ g x ∈ ⟨A S⟩` (five darts per face). -/
def fFix (g : Perm (Fin 5)) : ℕ := (Finset.univ.filter (fun x => x⁻¹ * g * x ∈ fStab)).card

/-- **Fixed cells of the class representatives** `1, (01), (01)(23), (012), (012)(34), (0123),
(01234)`: vertex darts `8 = 2 · 4` for the double transposition and the `4`-cycle, edge darts
`12 = 6 · 2` for the transposition, face darts `20 = 4 · 5` for the `5`-cycle, none otherwise
(the identity fixes every cell). -/
theorem fixed_cells_reps :
    ∀ i : Fin 7, i ≠ 0 →
      vFix (rep i) = ![0, 0, 8, 0, 0, 8, 0] i ∧ eFix (rep i) = ![0, 12, 0, 0, 0, 0, 0] i ∧
        fFix (rep i) = ![0, 0, 0, 0, 0, 0, 20] i := by
  decide

/-- Fixed-cell counts are class functions: `x ↦ y x` matches the darts of `g` with those of
`y g y⁻¹`. -/
theorem vFix_conj (y g : Perm (Fin 5)) : vFix (y * g * y⁻¹) = vFix g := by
  unfold vFix
  refine Finset.card_bij' (fun x _ => y⁻¹ * x) (fun x _ => y * x) ?_ ?_ ?_ ?_ <;>
    simp [mul_assoc]

theorem eFix_conj (y g : Perm (Fin 5)) : eFix (y * g * y⁻¹) = eFix g := by
  unfold eFix
  refine Finset.card_bij' (fun x _ => y⁻¹ * x) (fun x _ => y * x) ?_ ?_ ?_ ?_
  · intro x hx
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hx ⊢
    have := congrArg (y⁻¹ * ·) hx
    simpa [mul_assoc] using this
  · intro x hx
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hx ⊢
    rw [show y * g * y⁻¹ * (y * x) = y * (g * x) by group, hx, mul_assoc]
  · intro x _; simp
  · intro x _; simp

theorem fFix_conj (y g : Perm (Fin 5)) : fFix (y * g * y⁻¹) = fFix g := by
  unfold fFix
  refine Finset.card_bij' (fun x _ => y⁻¹ * x) (fun x _ => y * x) ?_ ?_ ?_ ?_ <;>
    simp [mul_assoc]

/-- **Fixed cells of every element**: every element conjugate to a class representative has its
fixed-cell counts. -/
theorem fixed_cells_every_element (g y : Perm (Fin 5)) (i : Fin 7) (hi : i ≠ 0)
    (hg : g = y * rep i * y⁻¹) :
    vFix g = ![0, 0, 8, 0, 0, 8, 0] i ∧ eFix g = ![0, 12, 0, 0, 0, 0, 0] i ∧
      fFix g = ![0, 0, 0, 0, 0, 0, 20] i := by
  subst hg
  rw [vFix_conj, eFix_conj, fFix_conj]
  exact fixed_cells_reps i hi

/-- The counts feeding the cone formula `cellCounts` are these fixed-cell counts: `chiC0` at the
double transposition and the `4`-cycle is `8/4 = 2` vertices, `−chiC1` at a transposition is
`12/2 = 6` edges, `chiC2` at the `5`-cycle is `20/5 = 4` faces. -/
theorem formula_inputs_are_fixed_cells :
    (vFix (rep 2) : ℤ) = 4 * QOU.Brings.HarmonicTypes.chiC0 2 ∧
    (vFix (rep 5) : ℤ) = 4 * QOU.Brings.HarmonicTypes.chiC0 5 ∧
    (eFix (rep 1) : ℤ) = 2 * -QOU.Brings.HarmonicTypes.chiC1 1 ∧
    (fFix (rep 6) : ℤ) = 5 * QOU.Brings.HarmonicTypes.chiC2 6 := by
  decide

/-! ## The block -/

/-- **`prop:bring-orbifold-signatures`**, as far as formalised: the fixed cells of every element,
their identification with the inputs of the cone formula, the cone formula of (i) on all `19`
classes, the genera, the Euler characteristic (iii) for all
`38` quotients, the mirror criterion of (ii), and validity of all underlying surfaces. -/
theorem orbifold_signatures_block :
    (∀ (g y : Perm (Fin 5)) (i : Fin 7), i ≠ 0 → g = y * rep i * y⁻¹ →
      vFix g = ![0, 0, 8, 0, 0, 8, 0] i ∧ eFix g = ![0, 12, 0, 0, 0, 0, 0] i ∧
        fFix g = ![0, 0, 0, 0, 0, 0, 20] i) ∧
    ((vFix (rep 2) : ℤ) = 4 * QOU.Brings.HarmonicTypes.chiC0 2 ∧
      (vFix (rep 5) : ℤ) = 4 * QOU.Brings.HarmonicTypes.chiC0 5 ∧
      (eFix (rep 1) : ℤ) = 2 * -QOU.Brings.HarmonicTypes.chiC1 1 ∧
      (fFix (rep 6) : ℤ) = 5 * QOU.Brings.HarmonicTypes.chiC2 6) ∧
    subgroupClasses.map (fun p => coneOrders p.1 p.2) = sigOrient.map (·.2.2.2.1) ∧
    (List.zipWith (fun p s => decide ((p.1 : ℤ) * (20 * s.1 - (s.2.2.2.1.map w20).sum) = -120))
      subgroupClasses sigOrient).all id = true ∧
    (List.zipWith (fun p s => decide ((p.1 : ℤ) *
      (40 * s.1 - 2 * (s.2.2.2.1.map w20).sum - (s.2.2.2.2.map w20).sum) = -120))
      subgroupClasses sigRefl).all id = true ∧
    (List.zipWith (fun p s => decide ((0 < s.2.2.1) ↔ (0 < p.2 1 + p.2 2))) subgroupClasses
      sigRefl).all id = true ∧
    ((sigOrient ++ sigRefl).all fun s => let h := 2 - s.1 - (s.2.2.1 : ℤ)
      if s.2.1 then decide (0 ≤ h ∧ 2 ∣ h) else decide (1 ≤ h)) = true :=
  ⟨fun g y i hi hg => fixed_cells_every_element g y i hi hg, formula_inputs_are_fixed_cells,
    cone_orders_derived, orbifold_rh_orient, orbifold_rh_refl, boundary_iff_reflection,
    underlying_surfaces⟩

end QOU.Brings.OrbifoldSignaturesBlock
