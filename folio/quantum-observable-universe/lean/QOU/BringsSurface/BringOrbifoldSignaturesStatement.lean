import QOU.BringsSurface.BringQuotientClassification
import QOU.BringsSurface.BringReflectionParity

/-!
# Orbifold signatures of Bring's surface: what is derived

`prop:bring-orbifold-signatures` keeps the parts that are derived from the group action, not
read off the probe's quotient complexes:

* the cone points of `B/H` for every subgroup `H`, by counting orbits of `H` on the cells
  (`ConePoints.cone_points`), and the orbifold Euler characteristic `−6/|H|`
  (`ConePoints.orbifold_euler`);
* every `H` is conjugate to exactly one of 19 subgroups, and `B/H` has the underlying surface and
  the cone points listed for it in `sigOrient` (`quotient_signature`);
* the fixed-point criterion for the orientation-reversing elements `(g, c)`: on vertices, edges
  and faces, `(g, c)` fixes a cell only when `g` is a transposition (class `1`) or a double
  transposition (class `2`) (`rev_vertex_count`, `rev_edge_counts`, `rev_face_count`).

The table `sigRefl` of the reflecting quotients `B/(H × c)` is probe data, checked for
consistency only; it is the content of `rem:bring-orbifold-reflection-quotients`.
-/

namespace QOU.Brings.OrbifoldSignatures

open Equiv QOU.Brings.HarmonicTypes QOU.BringRegularMap QOU.Brings.ReflectionParity ConePoints

/-- **`prop:bring-orbifold-signatures`, as derived.** -/
theorem orbifold_signatures_statement :
    (∀ (H : Subgroup (Perm (Fin 5))) [Fintype H] [Fintype Vtx] [DecidableEq Vtx]
      [Fintype Edge] [DecidableEq Edge] [Fintype Face] [DecidableEq Face],
      (Nat.card H * cones H Vtx 4 = 4 * SubgroupsS5.count H {4} ∧
        Nat.card H * cones H Vtx 2 + 2 * SubgroupsS5.count H {4} =
          4 * SubgroupsS5.count H {2, 2} ∧
        Nat.card H * cones H Edge 2 = 12 * SubgroupsS5.count H {2} ∧
        Nat.card H * cones H Face 5 = 5 * SubgroupsS5.count H {5}) ∧
      (∃! i : Fin 19, (∃ x : Perm (Fin 5), ∀ σ, σ ∈ SubgroupsS5.rep i ↔ x * σ * x⁻¹ ∈ H) ∧
        (chi H, cones H Vtx 2 + cones H Edge 2, cones H Vtx 4, cones H Face 5) = row i) ∧
      (Nat.card H : ℤ) * (20 * chi H - 15 * cones H Vtx 4 -
        10 * (cones H Vtx 2 + cones H Edge 2) - 16 * cones H Face 5) = -120)
    ∧ (∀ i, (Finset.univ.filter (fun x : Perm (Fin 5) => x⁻¹ * rep i * x * T ∈ vStab)).card =
        4 * ![0, 6, 4, 0, 0, 0, 0] i)
    ∧ (∀ i, (Finset.univ.filter (fun x : Perm (Fin 5) => rep i * x * T = x)).card =
          2 * ![0, 6, 0, 0, 0, 0, 0] i ∧
        (Finset.univ.filter (fun x : Perm (Fin 5) => rep i * x * T = x * A)).card =
          2 * ![0, 0, 4, 0, 0, 0, 0] i)
    ∧ (∀ i, (Finset.univ.filter (fun x : Perm (Fin 5) => x⁻¹ * rep i * x * T * A ∈ fStab)).card =
        5 * ![0, 0, 8, 0, 0, 0, 0] i) :=
  ⟨fun H _ _ _ _ _ _ _ =>
      have h := cone_points H
      ⟨⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1⟩, quotient_signature H, orbifold_euler H⟩,
    rev_vertex_count, rev_edge_counts, rev_face_count⟩

end QOU.Brings.OrbifoldSignatures
