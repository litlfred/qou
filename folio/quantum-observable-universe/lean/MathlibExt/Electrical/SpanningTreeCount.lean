import MathlibExt.Electrical.MatrixTree
import Mathlib.LinearAlgebra.Matrix.Block

/-!
# Counting spanning trees with the matrix-tree theorem

Consequences of `RNetwork.det_redLap_eq_trees` (Kirchhoff's theorem over a commutative ring).

* `graphNet G`: the network of a finite simple graph, conductance `1` on every edge;
* `det_redLap_graphNet`: the determinant of its reduced Laplacian is the number of spanning trees of `G`;
* `det_redLap_mul_prod`: an elimination certificate for the determinant, for explicit graphs;
* `treePoly`, `isUnit_redLap_iff`: the reduced Laplacian of a network is invertible exactly when the
  spanning-tree polynomial is a unit, so this does not depend on the grounded vertex;
* `foster_of_isUnit_treePoly`: Foster's theorem under that hypothesis.

-- Ref: [biggs1993] N. Biggs, Algebraic Graph Theory, 2nd ed. (1993), Ch. 6.
-/

set_option autoImplicit false

namespace MathlibExt.Electrical

open Finset

variable {V : Type*} [Fintype V] [DecidableEq V] {R : Type*} [CommRing R]

/-- The network of a simple graph: conductance `1` on every edge. -/
def graphNet (R : Type*) [CommRing R] (G : SimpleGraph V) [DecidableRel G.Adj] : RNetwork V R where
  c x y := if G.Adj x y then 1 else 0
  symm x y := by simp only [G.adj_comm]

/-- **Kirchhoff's count**: the determinant of the reduced Laplacian of a simple graph is the number of its
spanning trees. -/
theorem det_redLap_graphNet (G : SimpleGraph V) [DecidableRel G.Adj] (r : V)
    [DecidablePred (SimpleGraph.IsTree (V := V))] [∀ T : SimpleGraph V, Fintype T.edgeSet] :
    ((graphNet R G).redLap r).det = (Nat.card {T : SimpleGraph V // T.IsTree ∧ T ≤ G} : R) := by
  have hle : ∀ T : SimpleGraph V, T ≤ G ↔ ∀ e ∈ T.edgeFinset, e ∈ G.edgeSet := fun T => by
    rw [← SimpleGraph.edgeSet_subset_edgeSet]
    exact ⟨fun h e he => h (SimpleGraph.mem_edgeFinset.1 he),
      fun h e he => h e (SimpleGraph.mem_edgeFinset.2 he)⟩
  have hdec : DecidablePred fun T : SimpleGraph V => T ≤ G := fun T =>
    decidable_of_iff _ (hle T).symm
  rw [RNetwork.det_redLap_eq_trees, Nat.card_congr (Equiv.subtypeEquivRight fun T => Iff.rfl),
    Nat.card_eq_fintype_card, Fintype.card_subtype, ← Finset.filter_filter, Finset.card_filter,
    Nat.cast_sum]
  refine Finset.sum_congr rfl fun T _ => ?_
  have hw : ∀ e : Sym2 V, Sym2.lift ⟨(graphNet R G).c, (graphNet R G).symm⟩ e =
      if e ∈ G.edgeSet then 1 else 0 := by
    rintro ⟨x, y⟩
    rfl
  simp only [hw]
  by_cases h : T ≤ G
  · rw [if_pos h, Nat.cast_one]
    exact Finset.prod_eq_one fun e he => if_pos ((hle T).1 h e he)
  · rw [if_neg h, Nat.cast_zero]
    obtain ⟨e, he, hn⟩ : ∃ e ∈ T.edgeFinset, e ∉ G.edgeSet := by
      by_contra! hc
      exact h ((hle T).2 hc)
    exact Finset.prod_eq_zero he (if_neg hn)

namespace RNetwork

variable (N : RNetwork V R)

/-- The spanning-tree polynomial: the sum over spanning trees of the products of their conductances. -/
def treePoly [DecidablePred (SimpleGraph.IsTree (V := V))] [∀ T : SimpleGraph V, Fintype T.edgeSet] : R :=
  ∑ T : SimpleGraph V with T.IsTree, ∏ e ∈ T.edgeFinset, Sym2.lift ⟨N.c, N.symm⟩ e

variable [DecidablePred (SimpleGraph.IsTree (V := V))] [∀ T : SimpleGraph V, Fintype T.edgeSet]

/-- The reduced Laplacian is invertible exactly when the spanning-tree polynomial is a unit. -/
theorem isUnit_redLap_iff (r : V) : IsUnit (N.redLap r).det ↔ IsUnit N.treePoly := by
  rw [N.det_redLap_eq_trees, treePoly]

/-- **Foster's theorem when the spanning-tree polynomial is a unit.** -/
theorem foster_of_isUnit_treePoly (r : V) (hu : IsUnit N.treePoly) :
    ∑ x, ∑ y, N.c x y * (N.greenGround r x x + N.greenGround r y y - N.greenGround r x y
      - N.greenGround r y x) = 2 * ((Fintype.card V : R) - 1) :=
  N.foster_of_unit r ((N.isUnit_redLap_iff r).2 hu)

omit [DecidablePred (SimpleGraph.IsTree (V := V))] [∀ T : SimpleGraph V, Fintype T.edgeSet] in
/-- **Elimination certificate**: if `P` is upper triangular and `L_r P` is lower triangular with diagonal
`d`, then `det L_r · ∏ P_xx = ∏ d_x`. -/
theorem det_redLap_mul_prod [LinearOrder V] (r : V) (P : V → V → R) (d : V → R)
    (hP : ∀ x y : {x // x ≠ r}, y < x → P x y = 0)
    (h : ∀ x y : {x // x ≠ r}, x ≤ y → ∑ z, N.redLap r x z * P z y = if x = y then d x else 0) :
    (N.redLap r).det * ∏ x : {x // x ≠ r}, P x x = ∏ x : {x // x ≠ r}, d x := by
  let P' : type_of% (N.redLap r) := fun x y => P x y
  have hd : P'.det = ∏ x : {x // x ≠ r}, P x x := by
    rw [← P'.det_transpose]
    exact P'.transpose.det_of_lowerTriangular fun x y hxy => hP y x hxy
  have hU : (N.redLap r * P').det = ∏ x : {x // x ≠ r}, d x := by
    rw [(N.redLap r * P').det_of_lowerTriangular fun x y hxy =>
      (h x y (le_of_lt hxy)).trans (if_neg fun e => (ne_of_lt hxy) (congrArg _ e.symm))]
    exact Finset.prod_congr rfl fun x _ => (h x x le_rfl).trans (if_pos rfl)
  rw [← hd, ← hU, (N.redLap r).det_mul P']

end RNetwork

end MathlibExt.Electrical
