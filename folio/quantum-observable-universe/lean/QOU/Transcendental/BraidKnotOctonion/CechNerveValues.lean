import QOU.Transcendental.BraidKnotOctonion.CechNerveTetrahedron
import QOU.Transcendental.BraidKnotOctonion.CechNerveTetrahedron.DegH2Injective
import QOU.Core.Cech.SplitCore
import QOU.Core.CutLimit

/-!
# Čech 2-cochains on a cover with connected intersections are nerve values

Step P1 of the C2 comparison (route R3, surface case). Let `U : ι → Opens X` be
any family whose pairwise and triple intersections are preconnected
(`ConnFamily U`; empty intersections are allowed), and let `G` be a discrete
commutative topological group. A continuous `G`-valued function on a
preconnected set is constant, so a 2-cochain of `contPresheaf X G` on `U` is
determined by one value per index triple with nonempty intersection. This file
makes that precise for an arbitrary index type, generalizing the four-set
layer of `CechNerveTetrahedron`.

## Results, all sorry-free

* `nval`, `nval1`: the value of a 2-cochain on a triple and of a 1-cochain on a
  pair (defined to be `1` on empty intersections).
* `nev_apply`, `nev1_apply`: every component evaluates to that value.
* `nval_cocycle`: the cocycle identity on the values of every quadruple with
  nonempty intersection.
* `rel_iff_nval`: two cocycles are cohomologous exactly when their values
  differ by `w_ij w_jk w_ik⁻¹` on every nonempty triple, for some function
  `w : ι → ι → G`.
* `ofNval`, `nval_ofNval`: conversely, any function on triples satisfying the
  cocycle identity on nonempty quadruples is the value function of a cocycle.
* `nval_pull`: values pull back along a refinement by reindexing.

## What this does NOT do

It is the bookkeeping layer only. It does not compare `H²` of two covers; that
is the split lemma (step P2). The colimit statement `HemiComputesCech` is
proved in `CechSphereGood`.

-- Ref: [manuscript] lifting-and-descent, route R3, surface step C2

Archimedean step: T3 `nev_apply`. The remaining 5 statement(s) of this file are one per module in the `CechNerveValues/` chain; import `QOU.Transcendental.BraidKnotOctonion.CechNerveValues.NvalPull` for all of them.

-/
open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech
open CechGerbe

variable {X : Type} [TopologicalSpace X] {G : Type} [TopologicalSpace G] [CommGroup G]
  [IsTopologicalGroup G] [DiscreteTopology G]

variable {ι : Type} {U : ι → Opens X}

open Classical in
/-- Value of a 2-cochain on the triple `(i,j,k)`; `1` if the triple
intersection is empty. -/
noncomputable def nval (c : TwoCochain U (contPresheaf X G)) (i j k : ι) : G :=
  if h : ((U i ⊓ U j ⊓ U k : Opens X) : Set X).Nonempty then
    sec (c.ev i j k (homOfLE (inf_le_left.trans inf_le_left) :
      (U i ⊓ U j ⊓ U k : Opens X) ⟶ U i)
      (homOfLE (inf_le_left.trans inf_le_right)) (homOfLE inf_le_right))
      ⟨h.some, h.some_mem⟩
  else 1

theorem nev_apply (hU : ConnFamily U) (c : TwoCochain U (contPresheaf X G)) (i j k : ι)
    {T : Opens X} (a : T ⟶ U i) (b : T ⟶ U j) (d : T ⟶ U k) (x : T) :
    sec (c.ev i j k a b d) x = nval c i j k := by
  have hT : T ≤ U i ⊓ U j ⊓ U k := le_inf (le_inf (leOfHom a) (leOfHom b)) (leOfHom d)
  have hne : ((U i ⊓ U j ⊓ U k : Opens X) : Set X).Nonempty := ⟨x.1, hT x.2⟩
  have e := c.ev_precomp i j k (homOfLE hT)
    (homOfLE (inf_le_left.trans inf_le_left) : (U i ⊓ U j ⊓ U k : Opens X) ⟶ U i)
    (homOfLE (inf_le_left.trans inf_le_right)) (homOfLE inf_le_right)
  rw [Subsingleton.elim (homOfLE hT ≫ _) a, Subsingleton.elim (homOfLE hT ≫ _) b,
    Subsingleton.elim (homOfLE hT ≫ _) d] at e
  rw [← e, nval, dif_pos hne]
  exact sec_const_of_preconnected (hU.pre3 i j k) _ _ _

open Classical in
/-- Value of a 1-cochain on the pair `(i,j)`; `1` if `U i ⊓ U j` is empty. -/
noncomputable def nval1 (α : PresheafOfGroups.OneCochain (contPresheaf X G) U) (i j : ι) : G :=
  if h : ((U i ⊓ U j : Opens X) : Set X).Nonempty then
    sec (α.ev i j (homOfLE inf_le_left : (U i ⊓ U j : Opens X) ⟶ U i) (homOfLE inf_le_right))
      ⟨h.some, h.some_mem⟩
  else 1

theorem nev1_apply (hU : ConnFamily U) (α : PresheafOfGroups.OneCochain (contPresheaf X G) U)
    (i j : ι) {T : Opens X} (a : T ⟶ U i) (b : T ⟶ U j) (x : T) :
    sec (α.ev i j a b) x = nval1 α i j := by
  have hT : T ≤ U i ⊓ U j := le_inf (leOfHom a) (leOfHom b)
  have hne : ((U i ⊓ U j : Opens X) : Set X).Nonempty := ⟨x.1, hT x.2⟩
  have e := α.ev_precomp i j (homOfLE hT)
    (homOfLE inf_le_left : (U i ⊓ U j : Opens X) ⟶ U i) (homOfLE inf_le_right)
  rw [Subsingleton.elim (homOfLE hT ≫ _) a, Subsingleton.elim (homOfLE hT ≫ _) b] at e
  rw [← e, nval1, dif_pos hne]
  exact sec_const_of_preconnected (hU.pre2 i j) _ _ _


end CentralExtension.Cech
