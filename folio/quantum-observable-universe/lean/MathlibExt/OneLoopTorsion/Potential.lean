import MathlibExt.OneLoopTorsion.Incidence
import Mathlib.Tactic.Module

/-!
# Potentials on a tree

Let `src, tgt : E → V` be a finite connected graph with one edge less than vertices. Every function
`x` on the edges with values in an abelian group is the difference of a function `φ` on the vertices
(`exists_potential`). Dually, a flow on the edges without sources is zero (`flow_eq_zero`).
-/

set_option autoImplicit false

namespace OneLoopTorsion

open Finset

variable {V E : Type*} [DecidableEq V] [DecidableEq E] [Fintype E] (src tgt : E → V) {r : V}
  {G : Type*} [AddCommGroup G]

/-- **Every function on the edges of a tree has a potential.** -/
theorem exists_potential (e : E ≃ {a // a ≠ r})
    (hconn : ∀ a, Relation.EqvGen (fun a b => ∃ j, src j = a ∧ tgt j = b) r a) (x : E → G) :
    ∃ φ : V → G, ∀ j, φ (tgt j) = φ (src j) + x j := by
  obtain ⟨hinj, hsurj⟩ := bijective_incidence (R := ℤ) src tgt e hconn
  -- the indicator of a vertex, and the edges of the path to it from the root
  let δ : V → E → ℤ := fun a i => if (e i).1 = a then 1 else 0
  choose β hβ using fun a => hsurj (δ a)
  refine ⟨fun a => ∑ l, β a l • x l, fun j => ?_⟩
  have h : β (tgt j) = β (src j) + Pi.single j 1 := by
    refine hinj ?_
    rw [map_add, hβ, hβ]
    funext i
    rw [Pi.add_apply, incidence_single, inc]
    simp only [δ, eq_comm, Int.cast_id]
    ring
  simp only [h, Pi.add_apply, add_smul, sum_add_distrib]
  rw [sum_eq_single (f := fun l => (Pi.single j (1 : ℤ) : E → ℤ) l • x l) j]
  · rw [Pi.single_eq_same, one_smul]
  · intro l _ hl; rw [Pi.single_eq_of_ne hl, zero_smul]
  · intro hc; exact absurd (mem_univ j) hc

/-- **A flow on a tree without sources is zero.** -/
theorem flow_eq_zero [Fintype V] (e : E ≃ {a // a ≠ r})
    (hconn : ∀ a, Relation.EqvGen (fun a b => ∃ j, src j = a ∧ tgt j = b) r a) (y : E → G)
    (hy : ∀ a, ∑ j, inc src tgt a j • y j = 0) (j : E) : y j = 0 := by
  obtain ⟨φ, hφ⟩ := exists_potential src tgt e hconn (Pi.single j (1 : ℤ) : E → ℤ)
  have h1 : ∑ a, φ a • ∑ l, inc src tgt a l • y l = 0 :=
    sum_eq_zero fun a _ => by rw [hy, smul_zero]
  simp only [smul_sum, smul_smul] at h1
  rw [sum_comm] at h1
  have h2 : ∀ l, ∑ a, (φ a * inc src tgt a l) • y l = (Pi.single j (1 : ℤ) : E → ℤ) l • y l := by
    intro l
    rw [← sum_smul]
    congr 1
    simp only [inc, mul_sub, mul_ite, mul_one, mul_zero, sum_sub_distrib, sum_ite_eq, mem_univ,
      if_true]
    rw [hφ]; ring
  simp only [h2] at h1
  rw [sum_eq_single j] at h1
  · rwa [Pi.single_eq_same, one_smul] at h1
  · intro l _ hl; rw [Pi.single_eq_of_ne hl, zero_smul]
  · intro hc; exact absurd (mem_univ j) hc

end OneLoopTorsion
