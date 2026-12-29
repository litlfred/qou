import QOU.Transcendental.BraidKnotOctonion.CechSimplicialComparison
import QOU.Transcendental.BraidKnotOctonion.CechSubdivMesh.DistLtOfMemFam
import QOU.Transcendental.BraidKnotOctonion.CechSphereComparison
import QOU.Transcendental.BraidKnotOctonion.CechSphereComparison.SphereEquivMap
import Mathlib.GroupTheory.QuotientGroup.Basic
import QOU.Core.Cech.SimplicialCohomology

/-!
# `CechSimplicialComparison`, step 4 of 9: `starH2EquivSimplicialH2_one`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSimplicialComparison` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 starH2EquivSimplicialH2_one
-/

set_option autoImplicit false
open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech
open CechGerbe
section TriComparison
variable {X : Type} [TopologicalSpace X] (T : PL.Tri X)
variable {G : Type} [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G] [DiscreteTopology G]

/-- Nerve values of a Čech 2-cocycle on `T.fam` form a simplicial 2-cocycle in `SimplicialZ2 T.F G`. -/
noncomputable def twoCocycleToSimplicialZ2 (c : TwoCocycle T.fam (contPresheaf X G)) :
    SimplicialZ2 T.F G :=
  ⟨fun t => nval c.toTwoCochain t.1.1 t.1.2.1 t.1.2.2, by
    rw [mem_simplicialZ2_iff]
    intro q
    exact nval_cocycle T.connFamily_fam c q.1.1 q.1.2.1 q.1.2.2.1 q.1.2.2.2
      ((tri_star4_nonempty_iff T _ _ _ _).mpr q.2)⟩

/-- Extend a simplicial 2-cocycle `z : SimplicialZ2 T.F G` by `1` off `Simp2 T.F` to build a Čech
`TwoCocycle` on `T.fam`. -/
noncomputable def simplicialZ2ToTwoCocycle (z : SimplicialZ2 T.F G) :
    TwoCocycle T.fam (contPresheaf X G) := by
  refine ofNval (fun i j k => if h : IsSimplex T.F {i, j, k} then z.1 ⟨(i, j, k), h⟩ else 1) ?_
  intro i j k l hne
  have h4 : IsSimplex T.F {i, j, k, l} := (tri_star4_nonempty_iff T i j k l).mp hne
  let q : Simp3 T.F := ⟨(i, j, k, l), h4⟩
  try dsimp only
  rw [dif_pos (simp3_face123 q), dif_pos (simp3_face134 q), dif_pos (simp3_face234 q),
    dif_pos (simp3_face124 q)]
  exact (mem_simplicialZ2_iff T.F G).mp z.2 q

/-- **Star-cover Čech `H²` equals simplicial `H²` (`starH2EquivSimplicialH2`):**
for any triangulation `T : PL.Tri X` and discrete commutative topological group `G`,
`H2 T.fam (contPresheaf X G) ≃ SimplicialH2 T.F G`. -/
noncomputable def starH2EquivSimplicialH2 :
    H2 T.fam (contPresheaf X G) ≃ SimplicialH2 T.F G where
  toFun := Quot.lift
    (fun c => simplicialH2Mk T.F G (twoCocycleToSimplicialZ2 T c))
    (by
      intro c₁ c₂ hrel
      rw [simplicialH2Mk_eq_iff]
      obtain ⟨w, hw⟩ := (rel_iff_nval T.connFamily_fam c₁ c₂).mp hrel
      refine ⟨fun p => w p.1.1 p.1.2, fun t => ?_⟩
      exact hw t.1.1 t.1.2.1 t.1.2.2 ((tri_star3_nonempty_iff T _ _ _).mpr t.2))
  invFun := Quotient.lift
    (fun z => (simplicialZ2ToTwoCocycle T z).class)
    (by
      intro z₁ z₂ hrel
      have hmem : z₁⁻¹ * z₂ ∈ SimplicialB2 T.F G := QuotientGroup.leftRel_apply.mp hrel
      obtain ⟨w, hw⟩ := hmem
      apply (TwoCocycle.class_eq_iff (contPresheaf_comm (X := X)) _ _).mpr
      rw [rel_iff_nval T.connFamily_fam]
      refine ⟨fun i j => if h : IsSimplex T.F {i, j} then w ⟨(i, j), h⟩ else 1,
        fun i j k hne => ?_⟩
      have h3 : IsSimplex T.F {i, j, k} := (tri_star3_nonempty_iff T i j k).mp hne
      let t : Simp2 T.F := ⟨(i, j, k), h3⟩
      have h12 : IsSimplex T.F {i, j} := simp2_face12 t
      have h23 : IsSimplex T.F {j, k} := simp2_face23 t
      have h13 : IsSimplex T.F {i, k} := simp2_face13 t
      simp only [simplicialZ2ToTwoCocycle]
      rw [nval_ofNval _ _ i j k hne, nval_ofNval _ _ i j k hne]
      simp only [dif_pos h3, dif_pos h12, dif_pos h23, dif_pos h13]
      have ht := congrFun (congrArg Subtype.val hw) t
      change simpD1 T.F G w t = (z₁.1 t)⁻¹ * z₂.1 t at ht
      change z₂.1 t = z₁.1 t * simpD1 T.F G w t
      rw [ht]
      group)
  left_inv := Quot.ind fun c => by
    change (simplicialZ2ToTwoCocycle T (twoCocycleToSimplicialZ2 T c)).class = c.class
    apply (TwoCocycle.class_eq_iff (contPresheaf_comm (X := X)) _ _).mpr
    rw [rel_iff_nval T.connFamily_fam]
    refine ⟨fun _ _ => 1, fun i j k hne => ?_⟩
    have h3 : IsSimplex T.F {i, j, k} := (tri_star3_nonempty_iff T i j k).mp hne
    simp only [simplicialZ2ToTwoCocycle, twoCocycleToSimplicialZ2, mul_one, inv_one]
    rw [nval_ofNval _ _ i j k hne, dif_pos h3]
  right_inv := fun q => Quotient.inductionOn q fun z => by
    change simplicialH2Mk T.F G (twoCocycleToSimplicialZ2 T (simplicialZ2ToTwoCocycle T z)) =
      simplicialH2Mk T.F G z
    apply congrArg (simplicialH2Mk T.F G)
    ext t
    have hne : ((T.fam t.1.1 ⊓ T.fam t.1.2.1 ⊓ T.fam t.1.2.2 : Opens X) : Set X).Nonempty :=
      (tri_star3_nonempty_iff T _ _ _).mpr t.2
    change nval (simplicialZ2ToTwoCocycle T z).toTwoCochain t.1.1 t.1.2.1 t.1.2.2 = z.1 t
    simp only [simplicialZ2ToTwoCocycle]
    rw [nval_ofNval _ _ _ _ _ hne, dif_pos t.2]

theorem starH2EquivSimplicialH2_one :
    starH2EquivSimplicialH2 T (1 : H2 T.fam (contPresheaf X G)) = 1 := by
  change simplicialH2Mk T.F G (twoCocycleToSimplicialZ2 T TwoCocycle.one) = 1
  have h1 : twoCocycleToSimplicialZ2 T (TwoCocycle.one : TwoCocycle T.fam (contPresheaf X G)) = 1 := by
    ext t
    change nval (TwoCocycle.one : TwoCocycle T.fam (contPresheaf X G)).toTwoCochain _ _ _ = 1
    unfold nval
    split_ifs <;> rfl
  rw [h1, map_one]
end TriComparison
end CentralExtension.Cech
