import QOU.BringsSurface.BringConePoints
import QOU.BringsSurface.BringOrbifoldSignatures
import Mathlib.Tactic.IntervalCases

/-!
# The orientable quotients of Bring's surface, for every subgroup of `S₅`

`SubgroupsS5.exists_conj_rep` says that every `H ≤ S₅` is conjugate to one of 19 subgroups.
Together with the cone points (`ConePoints.cone_points`) and the Euler characteristic
(`ConePoints.orbifold_euler`), which hold for every `H`, this turns the table `sigOrient` into a
theorem about all subgroups: `quotient_signature` gives the underlying surface and the cone points
of `B/H`. The enumeration of the subgroups by a probe is no longer an input.
-/

set_option autoImplicit false

namespace QOU.Brings.OrbifoldSignatures

open Equiv ConePoints QOU.Brings.SymmetryQuotientGenus

/-- The table of class distributions is the one derived from the classification. -/
theorem subgroupClasses_eq : subgroupClasses =
    List.ofFn fun i : Fin 19 => ((SubgroupsS5.ce i).length,
      fun k => (SubgroupsS5.table i k : ℤ)) := by
  decide +kernel

/-- Row `i` of the table `sigOrient`: the Euler characteristic of the underlying surface and the
numbers of cone points of order 2, 4 and 5. -/
def row (i : Fin 19) : ℤ × ℕ × ℕ × ℕ :=
  let s := sigOrient.getD i (0, true, 0, [], [])
  (s.1, s.2.2.2.1.count 2, s.2.2.2.1.count 4, s.2.2.2.1.count 5)

/-- The orders of the 19 subgroups and the rows of the table fit together. -/
theorem row_spec : ∀ i : Fin 19, let n := (SubgroupsS5.ce i).length; let t := SubgroupsS5.table i
    0 < n ∧ n * (row i).2.2.1 = 4 * t 5 ∧
    n * (row i).2.1 + 2 * t 5 = 4 * t 2 + 12 * t 1 ∧ n * (row i).2.2.2 = 5 * t 6 ∧
    (n : ℤ) * (20 * (row i).1 - 15 * (row i).2.2.1 - 10 * (row i).2.1 - 16 * (row i).2.2.2) =
      -120 := by
  decide +kernel

/-- **The quotients `B/H` by all subgroups `H` of `S₅`.** Every `H` is conjugate to exactly one of
the 19 representatives, and the underlying surface and the cone points of `B/H` are the row of that
representative in `sigOrient`. -/
theorem quotient_signature (H : Subgroup (Perm (Fin 5))) [Fintype H] [Fintype Vtx]
    [DecidableEq Vtx] [Fintype Edge] [DecidableEq Edge] [Fintype Face] [DecidableEq Face] :
    ∃! i : Fin 19, (∃ x : Perm (Fin 5), ∀ σ, σ ∈ SubgroupsS5.rep i ↔ x * σ * x⁻¹ ∈ H) ∧
      (chi H, cones H Vtx 2 + cones H Edge 2, cones H Vtx 4, cones H Face 5) = row i := by
  obtain ⟨i, ⟨x, h⟩, hu⟩ := SubgroupsS5.existsUnique_conj_rep H
  refine ⟨i, ⟨⟨x, h⟩, ?_⟩, fun j hj => hu j hj.1⟩
  have hn := SubgroupsS5.card_eq_of_conj h
  rw [SubgroupsS5.card_rep] at hn
  have ht : ∀ k, SubgroupsS5.count H (SubgroupsS5.types k) = SubgroupsS5.table i k := fun k => by
    rw [← SubgroupsS5.count_rep_types, SubgroupsS5.count_eq_of_conj h]
  have t1 : SubgroupsS5.count H {2} = _ := ht 1
  have t2 : SubgroupsS5.count H {2, 2} = _ := ht 2
  have t5 : SubgroupsS5.count H {4} = _ := ht 5
  have t6 : SubgroupsS5.count H {5} = _ := ht 6
  obtain ⟨c4, c2, e2, f5, -⟩ := cone_points H
  have hchi := orbifold_euler H
  rw [t5] at c4 c2
  rw [t2] at c2
  rw [t1] at e2
  rw [t6] at f5
  rw [← hn] at c4 c2 e2 f5 hchi
  obtain ⟨hpos, r4, r2, r5, rchi⟩ := row_spec i
  have h4 : cones H Vtx 4 = (row i).2.2.1 := Nat.eq_of_mul_eq_mul_left hpos (c4.trans r4.symm)
  have h5 : cones H Face 5 = (row i).2.2.2 := Nat.eq_of_mul_eq_mul_left hpos (f5.trans r5.symm)
  have h2 : cones H Vtx 2 + cones H Edge 2 = (row i).2.1 := by
    refine Nat.eq_of_mul_eq_mul_left hpos ?_
    rw [mul_add]; omega
  have hc : chi H = (row i).1 := by
    have hz : ((SubgroupsS5.ce i).length : ℤ) ≠ 0 := by exact_mod_cast hpos.ne'
    have h6 := mul_left_cancel₀ hz (hchi.trans rchi.symm)
    rw [h4, h5] at h6
    have h7 : (cones H Vtx 2 : ℤ) + cones H Edge 2 = (row i).2.1 := by exact_mod_cast h2
    rw [h7] at h6
    linarith
  rw [hc, h2, h4, h5]

end QOU.Brings.OrbifoldSignatures
