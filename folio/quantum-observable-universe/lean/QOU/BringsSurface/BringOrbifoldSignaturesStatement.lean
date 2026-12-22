import QOU.BringsSurface.BringConePoints
import QOU.BringsSurface.BringOrbifoldSignatures
import QOU.BringsSurface.BringReflectionParity

/-!
# Orbifold signatures of Bring's surface: what is derived

`prop:bring-orbifold-signatures` keeps the parts that are derived from the group action, not
read off the probe's quotient complexes:

* the cone points of `B/H` for every subgroup `H`, by counting orbits of `H` on the cells
  (`ConePoints.cone_points`);
* the resulting table for the 19 classes (`cone_counts_integral`, `cone_orders_derived`), with the genera of `quotient_genus_table`
  (`genus_agrees`) and orbifold Euler characteristic `−6/|H|` (`orbifold_rh_orient`);
* the fixed-point criterion for the orientation-reversing elements `(g, c)`: on vertices, edges
  and faces, `(g, c)` fixes a cell only when `g` is a transposition (class `1`) or a double
  transposition (class `2`) (`rev_vertex_count`, `rev_edge_counts`, `rev_face_count`).

The table `sigRefl` of the reflecting quotients `B/(H × c)` is probe data, checked for
consistency only; it is the content of `rem:bring-orbifold-reflection-quotients`.
-/

namespace QOU.Brings.OrbifoldSignatures

open Equiv QOU.Brings.HarmonicTypes QOU.Brings.SymmetryQuotientGenus QOU.BringRegularMap
  QOU.Brings.ReflectionParity

/-- **`prop:bring-orbifold-signatures`, as derived.** -/
theorem orbifold_signatures_statement :
    (∀ (H : Subgroup (Perm (Fin 5))) [Fintype H] [Fintype ConePoints.Vtx]
      [DecidableEq ConePoints.Vtx] [Fintype ConePoints.Edge] [DecidableEq ConePoints.Edge]
      [Fintype ConePoints.Face] [DecidableEq ConePoints.Face],
      Nat.card H * ConePoints.cones H ConePoints.Vtx 4 = 4 * ConePoints.count H {4} ∧
      Nat.card H * ConePoints.cones H ConePoints.Vtx 2 + 2 * ConePoints.count H {4} =
        4 * ConePoints.count H {2, 2} ∧
      Nat.card H * ConePoints.cones H ConePoints.Edge 2 = 12 * ConePoints.count H {2} ∧
      Nat.card H * ConePoints.cones H ConePoints.Face 5 = 5 * ConePoints.count H {5})
    ∧ (subgroupClasses.all (fun p => let n := cellCounts p.2
      decide ((p.1 : ℤ) ∣ 2 * n.1 ∧ (p.1 : ℤ) ∣ 2 * n.2.2.1 ∧ (p.1 : ℤ) ∣ 4 * n.2.1 ∧
        (p.1 : ℤ) ∣ 5 * n.2.2.2 ∧ 2 ∣ p.2 5 * chiC0 5 ∧ 4 ∣ p.2 6 * chiC2 6)) = true)
    ∧ subgroupClasses.map (fun p => coneOrders p.1 p.2) = sigOrient.map (·.2.2.2.1)
    ∧ (List.zipWith (fun p s => decide ((p.1 : ℤ) * (2 - s.1) = 2 * fixedSum p.2 ∧
        s.2.1 = true ∧ s.2.2.1 = 0 ∧ s.2.2.2.2 = [])) subgroupClasses sigOrient).all id = true
    ∧ (List.zipWith (fun p s => decide ((p.1 : ℤ) * (20 * s.1 - (s.2.2.2.1.map w20).sum) = -120))
        subgroupClasses sigOrient).all id = true
    ∧ (∀ i, (Finset.univ.filter (fun x : Perm (Fin 5) => x⁻¹ * rep i * x * T ∈ vStab)).card =
        4 * ![0, 6, 4, 0, 0, 0, 0] i)
    ∧ (∀ i, (Finset.univ.filter (fun x : Perm (Fin 5) => rep i * x * T = x)).card =
          2 * ![0, 6, 0, 0, 0, 0, 0] i ∧
        (Finset.univ.filter (fun x : Perm (Fin 5) => rep i * x * T = x * A)).card =
          2 * ![0, 0, 4, 0, 0, 0, 0] i)
    ∧ (∀ i, (Finset.univ.filter (fun x : Perm (Fin 5) => x⁻¹ * rep i * x * T * A ∈ fStab)).card =
        5 * ![0, 0, 8, 0, 0, 0, 0] i) :=
  ⟨fun H _ _ _ _ _ _ _ =>
      let h := ConePoints.cone_points H
      ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1⟩,
    cone_counts_integral, cone_orders_derived, genus_agrees, orbifold_rh_orient,
    rev_vertex_count, rev_edge_counts, rev_face_count⟩

end QOU.Brings.OrbifoldSignatures
