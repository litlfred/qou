import BraidKnotOctonion.KirbyModularChainSurgery
import BraidKnotOctonion.KirbyLinkingMatrix

/-!
# Plumbing trees: the RT surgery sum on weighted trees and Neumann's moves

Bean `rtkb` (RT-3), parent `qou-o9ge`, milestone `qou-rtxm`. Round 2 of
`KirbyModularChainSurgery`, which treats linear chains.

A **plumbing tree** is a finite tree `Γ` with an integer weight `a_v` on each vertex. Its surgery
link is one framed unknot per vertex, with framing `a_v`, and a Hopf clasp (linking number `1`)
for each edge. So the linking matrix is the weighted adjacency matrix of `Γ`: `a_v` on the
diagonal and `1` at each edge. Surgery on it gives the boundary of the plumbed 4-manifold. Linear
chains give lens spaces. Star-shaped trees give the Seifert-fibred homology spheres, for instance
`Σ(2,3,5)` as the boundary of the negative-definite `E₈` plumbing (Neumann 1981; Gompf–Stipsicz
1999, ch. 6; Lickorish 1997, ch. 12).

The Kirby-coloured RT evaluation of a plumbing tree is the standard state sum
(Freed–Gompf 1991; Lawrence–Rozansky 1999; Lawrence 1999):

  `Z(Γ) = Σ_{λ : V → labels} Π_v θ_{λ_v}^{a_v} · S_{0 λ_v}^{2 − deg v} · Π_{edges uv} S_{λ_u λ_v}`.

On a chain the interior vertices have degree `2`, the ends degree `1`, and this is the vacuum
entry `(S T^{a₁} S ⋯ T^{aₙ} S)_{00}` of `KirbyModularChainSurgery.chainEval`. A vertex of degree
`3` or more carries a *negative* power of `S_{0λ}` (the quantum dimension up to `S_{00}`), so the
tree datum carries the `S_{0λ}` as units: a named field, as `qou-lean-rules` §7c asks for a
field-only step. Over a field it holds for the SU(2)_k data (`tlPlumbing`).

## How the sum is computed

Root the tree. `planted t μ` is the contribution of a subtree `t` whose root has colour `μ`, with
the root's degree counted as one more than its number of children (the edge to its parent):

  `planted (node a cs) μ = θ_μ^a · d_μ^{1 − #cs} · Π_{c ∈ cs} (S · planted c)_μ`,

and `eval t = Σ_μ S_{0μ} · planted t μ`. The edge to the parent is the factor `S`. This is the
tree contraction of the state sum, leaf to root.

## What this file proves (no `sorry`, no axiom; over any commutative ring)

* `eval_chainTree`: on a linear chain, `eval` is `chainEval`.
* `planted_perm`: the order of the children does not matter.
* Neumann's moves, at any vertex of any tree (`PCtx` is a one-hole tree context):
  * `eval_leafBlowUp(_pos/_neg)`: a `u = ±1` leaf hung on a vertex of weight `a` (which becomes
    `a + u`) multiplies `eval` by `p_u/κ_u`;
  * `eval_edgeBlowUp(_pos/_neg)`: a `u = ±1` vertex inserted on an edge (both ends' weights
    `+u`) multiplies `eval` by `p_u/κ_u`;
  * `eval_zeroAbsorb`: a weight-`0` vertex of degree `2` between `x` and its child `y` is absorbed,
    `x` and `y` merge into one vertex of weight `a_x + a_y` carrying all their other edges, with
    factor `c/κ₀`;
  * `planted_zeroLeaf`, `eval_zeroLeaf_root`: a weight-`0` leaf on `x` deletes `x` and splits off
    `x`'s other branches as separate components, with factor `c/κ₀` and a power of `d_0`.
  Each holds from the fields of the datum alone, with every factor explicit and nothing divided.
* `Σ(2,3,5)`: `e8Tree` is the `E₈` plumbing (all weights `−2`, arms of `1, 2, 4` vertices on a
  trivalent vertex). `linkMat e8Tree` is its linking matrix, read off the tree;
  `e8_linkMat_mul_inv` gives an explicit integer inverse, so `isUnit_det_linkMat_e8` and
  `H1_e8_subsingleton`: the boundary is an integral homology sphere. `star235` is the Seifert
  star `(−1; −2, −3, −5)`; `isUnit_det_linkMat_star235`: also a homology sphere.
* `tlPlumbing`: the SU(2)_k / Temperley–Lieb data of `tlDatum` is a `PlumbingDatum` over every
  field with a primitive `4(k+2)`-th root of unity, so the hypotheses are not vacuous.

## What is NOT proved here

* That surgery on `linkMat Γ` *is* the plumbed manifold's boundary, and that Neumann's moves keep
  the oriented 3-manifold, is cited topology (Neumann 1981; Gompf–Stipsicz 1999, ch. 6), used
  nowhere as a hypothesis.
* The orientation of `∂(star235)` relative to `∂(E₈) = Σ(2,3,5)` is not computed here. The Euler
  numbers `−1 + 1/2 + 1/3 + 1/5 = 1/30` and `−2 + 1/2 + 2/3 + 4/5 = −1/30` have opposite signs, so
  in Neumann's normal form the two bound `Σ(2,3,5)` with opposite orientations; only the homology
  statement is proved.
* Signature tracking `b±` (Sylvester's law of inertia) is not in Mathlib and not done here.

-- Ref: [neumann1981] W. Neumann, A calculus for plumbing applied to the topology of complex surface singularities and degenerating complex curves, Trans. AMS 268 (1981) 299–344, https://doi.org/10.1090/S0002-9947-1981-0632532-8
-- Ref: [lawrencerozansky1999] R. Lawrence, L. Rozansky, Witten–Reshetikhin–Turaev invariants of Seifert manifolds, Comm. Math. Phys. 205 (1999) 287–314, https://doi.org/10.1007/s002200050678
-- Ref: [kirbymelvin1991] R. Kirby, P. Melvin, Invent. Math. 105 (1991) 473–545, https://doi.org/10.1007/BF01232277
-- Ref: [freedgompf1991] D. Freed, R. Gompf, Comm. Math. Phys. 141 (1991) 79–117, https://doi.org/10.1007/BF02100006
-- Ref: [lickorish1997] W. B. R. Lickorish, An introduction to knot theory, Springer GTM 175, 1997, ch. 12–13
-- Ref: [gompfstipsicz1999] R. Gompf, A. Stipsicz, 4-manifolds and Kirby calculus, AMS GSM 20, 1999, ch. 5–6
-/

namespace QOU.BraidKnot.Kirby

open Matrix Finset

/-- A rooted **plumbing tree**: a vertex weight and the list of child subtrees. -/
inductive PTree where
  | node : ℤ → List PTree → PTree

/-- A **plumbing datum**: a `ModularSurgeryDatum` with `S` symmetric and the vacuum row
`S_{0λ}` invertible (`d λ`), as a vertex of degree `≥ 3` needs `S_{0λ}^{-1}`. Named fields, not
axioms; `tlPlumbing` is an instance. -/
structure PlumbingDatum (ι R : Type*) [Fintype ι] [DecidableEq ι] [CommRing R]
    extends ModularSurgeryDatum ι R where
  /-- `S` is symmetric. -/
  S_symm : ∀ i j, S i j = S j i
  /-- The vacuum row as units. -/
  d : ι → Rˣ
  /-- `d λ = S_{0λ}`. -/
  d_val : ∀ i, (d i : R) = S vac i

namespace PlumbingDatum

variable {ι R : Type*} [Fintype ι] [DecidableEq ι] [CommRing R] (M : PlumbingDatum ι R)

/-- `θ_μ^a`. -/
def th (μ : ι) (a : ℤ) : R := ((M.θ μ ^ a : Rˣ) : R)

/-- `d_μ^m`, `m ∈ ℤ`. -/
def dz (μ : ι) (m : ℤ) : R := ((M.d μ ^ m : Rˣ) : R)

theorem th_add (μ : ι) (a b : ℤ) : M.th μ (a + b) = M.th μ a * M.th μ b := by
  unfold th; rw [zpow_add, Units.val_mul]

theorem dz_add (μ : ι) (m n : ℤ) : M.dz μ (m + n) = M.dz μ m * M.dz μ n := by
  unfold dz; rw [zpow_add, Units.val_mul]

theorem th_zero (μ : ι) : M.th μ 0 = 1 := by simp [th]

theorem dz_zero (μ : ι) : M.dz μ 0 = 1 := by simp [dz]

theorem dz_one (μ : ι) : M.dz μ 1 = M.S M.vac μ := by simp [dz, M.d_val]

theorem th_vac (a : ℤ) : M.th M.vac a = 1 := by simp [th, M.θ_vac]

theorem Tz_eq : ∀ a : ℤ, M.Tz a = diagonal fun μ => M.th μ a := fun _ => rfl

mutual
/-- The planted vector of a subtree. -/
def planted : PTree → ι → R
  | .node a cs, μ => M.th μ a * M.dz μ (1 - (cs.length : ℤ)) * plantedForest cs μ
/-- The product over the children of the edge factors `(S · planted c)_μ`. -/
def plantedForest : List PTree → ι → R
  | [], _ => 1
  | t :: ts, μ => (M.S *ᵥ planted t) μ * plantedForest ts μ
end

/-- The Kirby-coloured RT evaluation of a plumbing tree. -/
def eval (t : PTree) : R := (M.S *ᵥ M.planted t) M.vac

theorem planted_node (a : ℤ) (cs : List PTree) (μ : ι) :
    M.planted (.node a cs) μ =
      M.th μ a * M.dz μ (1 - (cs.length : ℤ)) * (cs.map fun c => (M.S *ᵥ M.planted c) μ).prod := by
  rw [planted]; congr 1
  induction cs with
  | nil => simp [plantedForest]
  | cons t ts ih => simp [plantedForest, ih]

/-- **The children are unordered.** -/
theorem planted_perm (a : ℤ) {cs cs' : List PTree} (h : cs.Perm cs') :
    M.planted (.node a cs) = M.planted (.node a cs') := by
  funext μ
  rw [planted_node, planted_node, h.length_eq, (h.map _).prod_eq]

/-! ## Agreement with the chain evaluation -/

/-- The linear chain `a, l₁, …, lₙ` as a tree rooted at its first vertex. -/
def chainTree : ℤ → List ℤ → PTree
  | a, [] => .node a []
  | a, b :: l => .node a [chainTree b l]

theorem S_mulVec_planted_chainTree (a : ℤ) (l : List ℤ) (μ : ι) :
    (M.S *ᵥ M.planted (chainTree a l)) μ = M.chainWord (a :: l) μ M.vac := by
  induction l generalizing a μ with
  | nil =>
    simp only [chainTree, ModularSurgeryDatum.chainWord_cons, ModularSurgeryDatum.chainWord_nil]
    rw [Matrix.mulVec, dotProduct, Matrix.mul_apply]
    refine Finset.sum_congr rfl fun ν _ => ?_
    rw [planted_node, Tz_eq, mul_diagonal]
    simp [M.dz_one, M.S_symm M.vac ν]
    ring
  | cons b l ih =>
    simp only [chainTree, ModularSurgeryDatum.chainWord_cons]
    rw [Matrix.mulVec, dotProduct, Matrix.mul_apply]
    refine Finset.sum_congr rfl fun ν _ => ?_
    rw [planted_node, Tz_eq, mul_diagonal]
    simp only [List.length_singleton, Nat.cast_one, sub_self, dz_zero, mul_one, List.map_cons,
      List.map_nil, List.prod_cons, List.prod_nil]
    rw [ih, ← ModularSurgeryDatum.chainWord_cons]
    ring

/-- **On a linear chain the tree evaluation is `chainEval`.** -/
theorem eval_chainTree (a : ℤ) (l : List ℤ) : M.eval (chainTree a l) = M.chainEval (a :: l) :=
  M.S_mulVec_planted_chainTree a l M.vac

/-! ## One-hole contexts: a local move anywhere in the tree -/

/-- A tree with one subtree removed: the path from the root to the hole, with the siblings on
either side at each step. -/
inductive PCtx where
  | hole : PCtx
  | node : ℤ → List PTree → PCtx → List PTree → PCtx

/-- Plug a subtree into the hole. -/
def PCtx.fill : PCtx → PTree → PTree
  | .hole, t => t
  | .node a l C r, t => .node a (l ++ C.fill t :: r)

/-- A move that scales the planted vector of a subtree by `p/κ` scales every enclosing planted
vector by `p/κ`. -/
theorem planted_fill {κ p : R} {t t' : PTree} (h : ∀ μ, κ * M.planted t μ = p * M.planted t' μ)
    (C : PCtx) (μ : ι) : κ * M.planted (C.fill t) μ = p * M.planted (C.fill t') μ := by
  induction C generalizing μ with
  | hole => exact h μ
  | node a l C r ih =>
    simp only [PCtx.fill]
    rw [planted_node, planted_node]
    simp only [List.length_append, List.length_cons, List.map_append, List.map_cons,
      List.prod_append, List.prod_cons]
    have e : κ * (M.S *ᵥ M.planted (C.fill t)) μ = p * (M.S *ᵥ M.planted (C.fill t')) μ := by
      simp only [Matrix.mulVec, dotProduct, Finset.mul_sum]
      refine Finset.sum_congr rfl fun ν _ => ?_
      linear_combination M.S μ ν * ih ν
    linear_combination (M.th μ a * M.dz μ (1 - ((l.length + (r.length + 1) : ℕ) : ℤ)) *
      (l.map fun c => (M.S *ᵥ M.planted c) μ).prod *
      (r.map fun c => (M.S *ᵥ M.planted c) μ).prod) * e

/-- The same for the evaluation. -/
theorem eval_fill {κ p : R} {t t' : PTree} (h : ∀ μ, κ * M.planted t μ = p * M.planted t' μ)
    (C : PCtx) : κ * M.eval (C.fill t) = p * M.eval (C.fill t') := by
  simp only [eval, Matrix.mulVec, dotProduct, Finset.mul_sum]
  refine Finset.sum_congr rfl fun ν _ => ?_
  linear_combination M.S M.vac ν * M.planted_fill h C ν

/-! ## The local moves -/

/-- The entry form of the local blow-up relation `κ T^u S T^u S T^u = p S`:
`κ θ_μ^u (S T^u S)_{μν} θ_ν^u = p S_{μν}`. -/
theorem blowUp_entry {u : ℤ} {κ p : R}
    (h : κ • (M.Tz u * M.S * M.Tz u * M.S * M.Tz u) = p • M.S) (v : ι → R) (μ : ι) :
    κ * (M.th μ u * (M.S *ᵥ fun ν => M.th ν u * (M.S *ᵥ fun ρ => M.th ρ u * v ρ) ν) μ) =
      p * (M.S *ᵥ v) μ := by
  have hv := congrArg (fun X => (X *ᵥ v) μ) h
  simp only [Matrix.smul_mulVec, Pi.smul_apply, smul_eq_mul] at hv
  rw [← hv]
  congr 1
  have hd : ∀ w : ι → R, (diagonal fun μ => M.th μ u) *ᵥ w = fun ν => M.th ν u * w ν :=
    fun w => funext fun x => Matrix.mulVec_diagonal _ _ _
  simp only [Tz_eq, ← Matrix.mulVec_mulVec, hd]

theorem S_mulVec_single (ρ : ι) : (M.S *ᵥ Pi.single M.vac 1) ρ = M.S ρ M.vac := by
  simp [Matrix.mulVec, dotProduct, Pi.single_apply]

theorem th_mul_single (u : ℤ) : (fun ρ => M.th ρ u * (Pi.single M.vac 1 : ι → R) ρ) =
    Pi.single M.vac 1 := by
  funext ρ
  by_cases hρ : ρ = M.vac
  · subst hρ; simp [M.th_vac]
  · simp [hρ]

/-- The planted vector of a single leaf of weight `u`: `θ_ν^u S_{ν0}`. -/
theorem planted_leaf (u : ℤ) (ν : ι) : M.planted (.node u []) ν = M.th ν u * M.S ν M.vac := by
  rw [planted_node]
  simp [M.dz_one, M.S_symm M.vac ν]

/-- **Leaf blow-up, local form.** -/
theorem planted_leafBlowUp {u : ℤ} {κ p : R}
    (h : κ • (M.Tz u * M.S * M.Tz u * M.S * M.Tz u) = p • M.S) (a : ℤ) (cs : List PTree)
    (μ : ι) :
    κ * M.planted (.node (a + u) (.node u [] :: cs)) μ = p * M.planted (.node a cs) μ := by
  have hleaf : M.planted (.node u []) = fun ν => M.th ν u *
      (M.S *ᵥ fun ρ => M.th ρ u * (Pi.single M.vac 1 : ι → R) ρ) ν := by
    funext ν
    rw [planted_leaf, M.th_mul_single, M.S_mulVec_single]
  have hb := M.blowUp_entry h (Pi.single M.vac 1) μ
  rw [M.S_mulVec_single] at hb
  rw [planted_node, planted_node]
  simp only [List.length_cons, List.map_cons, List.prod_cons]
  rw [hleaf]
  have hd : M.dz μ (1 - ((cs.length + 1 : ℕ) : ℤ)) * M.S μ M.vac =
      M.dz μ (1 - (cs.length : ℤ)) := by
    rw [M.S_symm, ← M.dz_one, ← M.dz_add]; congr 1; push_cast; ring
  rw [M.th_add]
  push_cast at hd ⊢
  linear_combination (M.th μ a * M.dz μ (1 - ((cs.length : ℤ) + 1)) *
    (cs.map fun c => (M.S *ᵥ M.planted c) μ).prod) * hb +
    p * M.th μ a * (cs.map fun c => (M.S *ᵥ M.planted c) μ).prod * hd

/-- Add `u` to the root weight of a subtree. -/
def bump (u : ℤ) : PTree → PTree
  | .node b ys => .node (b + u) ys

theorem planted_bump (u : ℤ) (t : PTree) :
    M.planted (bump u t) = fun ν => M.th ν u * M.planted t ν := by
  funext ν
  cases t with
  | node b ys => rw [bump, planted_node, planted_node, M.th_add]; ring

/-- **Edge blow-up, local form.** A `u`-weighted vertex inserted on the edge from a vertex of
weight `a` to its child `c`; both ends gain `u`. -/
theorem planted_edgeBlowUp {u : ℤ} {κ p : R}
    (h : κ • (M.Tz u * M.S * M.Tz u * M.S * M.Tz u) = p • M.S) (a : ℤ) (c : PTree)
    (cs : List PTree) (μ : ι) :
    κ * M.planted (.node (a + u) (.node u [bump u c] :: cs)) μ =
      p * M.planted (.node a (c :: cs)) μ := by
  have hmid : M.planted (.node u [bump u c]) = fun ν => M.th ν u *
      (M.S *ᵥ fun ρ => M.th ρ u * M.planted c ρ) ν := by
    funext ν
    rw [planted_node]
    simp only [List.length_singleton, List.map_cons, List.map_nil, List.prod_cons,
      List.prod_nil, mul_one, Nat.cast_one, sub_self, M.dz_zero]
    rw [planted_bump]
  have hb := M.blowUp_entry h (M.planted c) μ
  rw [planted_node, planted_node]
  simp only [List.length_cons, List.map_cons, List.prod_cons]
  rw [hmid, M.th_add]
  linear_combination (M.th μ a * M.dz μ (1 - ((cs.length + 1 : ℕ) : ℤ)) *
    (cs.map fun c => (M.S *ᵥ M.planted c) μ).prod) * hb

/-- `κ₀ ((S S) v)_μ = c v_μ`. -/
theorem Ssq_mulVec (v : ι → R) (μ : ι) : M.κ0 * ((M.S * M.S) *ᵥ v) μ = M.c * v μ := by
  have hv := congrArg (fun X => (X *ᵥ v) μ) M.S_sq
  simpa only [Matrix.smul_mulVec, Pi.smul_apply, smul_eq_mul, Matrix.one_mulVec] using hv

/-- **Absorbing a `0`-weighted vertex of degree `2`, local form.** The vertex `x` (weight `a`)
has a child of weight `0` whose only child is `y` (weight `b`); the `0` vertex is removed and `x`,
`y` merge into one vertex of weight `a + b` carrying the children of both. -/
theorem planted_zeroAbsorb (a b : ℤ) (ys cs : List PTree) (μ : ι) :
    M.κ0 * M.planted (.node a (.node 0 [.node b ys] :: cs)) μ =
      M.c * M.planted (.node (a + b) (ys ++ cs)) μ := by
  have hmid : M.planted (.node 0 [.node b ys]) = M.S *ᵥ M.planted (.node b ys) := by
    funext ν
    rw [planted_node]
    simp [M.dz_zero, M.th_zero]
  have hs := M.Ssq_mulVec (M.planted (.node b ys)) μ
  rw [planted_node (a := b)] at hs
  rw [planted_node, planted_node]
  simp only [List.length_cons, List.map_cons, List.prod_cons, List.length_append,
    List.map_append, List.prod_append]
  rw [hmid, Matrix.mulVec_mulVec, M.th_add]
  have hd : M.dz μ (1 - ((cs.length + 1 : ℕ) : ℤ)) * M.dz μ (1 - (ys.length : ℤ)) =
      M.dz μ (1 - ((ys.length + cs.length : ℕ) : ℤ)) := by
    rw [← M.dz_add]; congr 1; push_cast; ring
  linear_combination (M.th μ a * M.dz μ (1 - ((cs.length + 1 : ℕ) : ℤ)) *
    (cs.map fun c => (M.S *ᵥ M.planted c) μ).prod) * hs +
    M.c * M.th μ a * M.th μ b * (ys.map fun c => (M.S *ᵥ M.planted c) μ).prod *
    (cs.map fun c => (M.S *ᵥ M.planted c) μ).prod * hd

/-- **A `0`-weighted leaf, local form.** It forces its neighbour `x` to the vacuum colour: the
planted vector of `x` becomes a multiple of the vacuum indicator, and the multiple is the product
of the evaluations of `x`'s other branches. -/
theorem planted_zeroLeaf (a : ℤ) (cs : List PTree) (μ : ι) :
    M.κ0 * M.planted (.node a (.node 0 [] :: cs)) μ =
      (Pi.single M.vac (M.c * M.dz M.vac (-(cs.length : ℤ)) * (cs.map M.eval).prod) :
        ι → R) μ := by
  have hleaf : M.planted (.node 0 []) = M.S *ᵥ Pi.single M.vac 1 := by
    funext ν
    rw [planted_leaf, M.S_mulVec_single, M.th_zero, one_mul]
  have hs := M.Ssq_mulVec (Pi.single M.vac 1) μ
  rw [planted_node]
  simp only [List.length_cons, List.map_cons, List.prod_cons]
  rw [hleaf, Matrix.mulVec_mulVec]
  by_cases hμ : μ = M.vac
  · subst hμ
    simp only [Pi.single_eq_same, mul_one] at hs
    rw [Pi.single_eq_same, M.th_vac]
    have hp : (cs.map fun c => (M.S *ᵥ M.planted c) M.vac).prod = (cs.map M.eval).prod := rfl
    rw [hp]
    have hd : (1 - ((cs.length + 1 : ℕ) : ℤ)) = -(cs.length : ℤ) := by push_cast; ring
    rw [hd]
    linear_combination (M.dz M.vac (-(cs.length : ℤ)) * (cs.map M.eval).prod) * hs
  · rw [Pi.single_eq_of_ne hμ] at hs ⊢
    rw [mul_zero] at hs
    linear_combination (M.th μ a * M.dz μ (1 - ((cs.length + 1 : ℕ) : ℤ)) *
      (cs.map fun c => (M.S *ᵥ M.planted c) μ).prod) * hs

/-- **A `0`-weighted leaf deletes its neighbour.** If `x` (weight `a`, other branches `cs`) has a
`0`-weighted leaf, then in the parent of `x` the branch `x` is replaced by the scalar
`c · d_0^{-#cs} · Π eval(cs)` (the other branches split off as separate components), and the
parent's degree drops by one. -/
theorem planted_zeroLeaf_parent (a b : ℤ) (cs ds : List PTree) (ρ : ι) :
    M.κ0 * M.planted (.node b (.node a (.node 0 [] :: cs) :: ds)) ρ =
      (M.c * M.dz M.vac (-(cs.length : ℤ)) * (cs.map M.eval).prod) *
        M.planted (.node b ds) ρ := by
  set K := M.c * M.dz M.vac (-(cs.length : ℤ)) * (cs.map M.eval).prod
  have hE : M.κ0 * (M.S *ᵥ M.planted (.node a (.node 0 [] :: cs))) ρ = M.S ρ M.vac * K := by
    have : M.κ0 • M.planted (.node a (.node 0 [] :: cs)) = Pi.single M.vac K := by
      funext μ; rw [Pi.smul_apply, smul_eq_mul, M.planted_zeroLeaf]
    have h2 := congrFun (congrArg (M.S *ᵥ ·) this) ρ
    simp only [Matrix.mulVec_smul, Pi.smul_apply, smul_eq_mul] at h2
    rw [h2]
    simp [Matrix.mulVec, dotProduct, Pi.single_apply]
  rw [planted_node, planted_node]
  simp only [List.length_cons, List.map_cons, List.prod_cons]
  have hd : M.dz ρ (1 - ((ds.length + 1 : ℕ) : ℤ)) * M.S ρ M.vac =
      M.dz ρ (1 - (ds.length : ℤ)) := by
    rw [M.S_symm, ← M.dz_one, ← M.dz_add]; congr 1; push_cast; ring
  linear_combination (M.th ρ b * M.dz ρ (1 - ((ds.length + 1 : ℕ) : ℤ)) *
    (ds.map fun c => (M.S *ᵥ M.planted c) ρ).prod) * hE +
    K * M.th ρ b * (ds.map fun c => (M.S *ᵥ M.planted c) ρ).prod * hd

/-- **A `0`-weighted leaf on the root**: `κ₀ · eval = c · d_0^{1 − #cs} · Π eval(cs)`. -/
theorem eval_zeroLeaf_root (a : ℤ) (cs : List PTree) :
    M.κ0 * M.eval (.node a (.node 0 [] :: cs)) =
      M.c * M.dz M.vac (1 - (cs.length : ℤ)) * (cs.map M.eval).prod := by
  have : M.κ0 • M.planted (.node a (.node 0 [] :: cs)) =
      Pi.single M.vac (M.c * M.dz M.vac (-(cs.length : ℤ)) * (cs.map M.eval).prod) := by
    funext μ; rw [Pi.smul_apply, smul_eq_mul, M.planted_zeroLeaf]
  have h2 := congrFun (congrArg (M.S *ᵥ ·) this) M.vac
  simp only [Matrix.mulVec_smul, Pi.smul_apply, smul_eq_mul] at h2
  rw [eval, h2]
  have h1 : M.dz M.vac (1 - (cs.length : ℤ)) = M.S M.vac M.vac * M.dz M.vac (-(cs.length : ℤ)) := by
    rw [← M.dz_one, ← M.dz_add]; congr 1
  rw [h1]
  simp [Matrix.mulVec, dotProduct, Pi.single_apply]
  ring

/-! ## The moves anywhere in a tree -/

theorem eval_leafBlowUp {u : ℤ} {κ p : R}
    (h : κ • (M.Tz u * M.S * M.Tz u * M.S * M.Tz u) = p • M.S) (C : PCtx) (a : ℤ)
    (cs : List PTree) :
    κ * M.eval (C.fill (.node (a + u) (.node u [] :: cs))) = p * M.eval (C.fill (.node a cs)) :=
  M.eval_fill (M.planted_leafBlowUp h a cs) C

theorem eval_edgeBlowUp {u : ℤ} {κ p : R}
    (h : κ • (M.Tz u * M.S * M.Tz u * M.S * M.Tz u) = p • M.S) (C : PCtx) (a : ℤ) (c : PTree)
    (cs : List PTree) :
    κ * M.eval (C.fill (.node (a + u) (.node u [bump u c] :: cs))) =
      p * M.eval (C.fill (.node a (c :: cs))) :=
  M.eval_fill (M.planted_edgeBlowUp h a c cs) C

theorem eval_leafBlowUp_pos (C : PCtx) (a : ℤ) (cs : List PTree) :
    M.κp * M.eval (C.fill (.node (a + 1) (.node 1 [] :: cs))) =
      M.pp * M.eval (C.fill (.node a cs)) :=
  M.eval_leafBlowUp M.twist_sandwich_pos C a cs

theorem eval_leafBlowUp_neg (C : PCtx) (a : ℤ) (cs : List PTree) :
    M.κm * M.eval (C.fill (.node (a + -1) (.node (-1) [] :: cs))) =
      M.pm * M.eval (C.fill (.node a cs)) :=
  M.eval_leafBlowUp M.twist_sandwich_neg C a cs

theorem eval_edgeBlowUp_pos (C : PCtx) (a : ℤ) (c : PTree) (cs : List PTree) :
    M.κp * M.eval (C.fill (.node (a + 1) (.node 1 [bump 1 c] :: cs))) =
      M.pp * M.eval (C.fill (.node a (c :: cs))) :=
  M.eval_edgeBlowUp M.twist_sandwich_pos C a c cs

theorem eval_edgeBlowUp_neg (C : PCtx) (a : ℤ) (c : PTree) (cs : List PTree) :
    M.κm * M.eval (C.fill (.node (a + -1) (.node (-1) [bump (-1) c] :: cs))) =
      M.pm * M.eval (C.fill (.node a (c :: cs))) :=
  M.eval_edgeBlowUp M.twist_sandwich_neg C a c cs

theorem eval_zeroAbsorb (C : PCtx) (a b : ℤ) (ys cs : List PTree) :
    M.κ0 * M.eval (C.fill (.node a (.node 0 [.node b ys] :: cs))) =
      M.c * M.eval (C.fill (.node (a + b) (ys ++ cs))) :=
  M.eval_fill (M.planted_zeroAbsorb a b ys cs) C

theorem eval_zeroLeaf (C : PCtx) (a b : ℤ) (cs ds : List PTree) :
    M.κ0 * M.eval (C.fill (.node b (.node a (.node 0 [] :: cs) :: ds))) =
      (M.c * M.dz M.vac (-(cs.length : ℤ)) * (cs.map M.eval).prod) *
        M.eval (C.fill (.node b ds)) :=
  M.eval_fill (M.planted_zeroLeaf_parent a b cs ds) C

end PlumbingDatum

/-! ## The linking matrix of a plumbing tree -/

namespace PTree

mutual
/-- The vertex weights in preorder (root first). -/
def weights : PTree → List ℤ
  | .node a cs => a :: forestWeights cs
/-- The weights of a forest in preorder. -/
def forestWeights : List PTree → List ℤ
  | [] => []
  | t :: ts => weights t ++ forestWeights ts
end

mutual
/-- The edges (parent index, child index) in preorder numbering, the root at index `o`. -/
def edges : PTree → ℕ → List (ℕ × ℕ)
  | .node _ cs, o => forestEdges cs o (o + 1)
/-- The edges of a forest hung on the parent `p`, the first subtree's root at index `o`. -/
def forestEdges : List PTree → ℕ → ℕ → List (ℕ × ℕ)
  | [], _, _ => []
  | t :: ts, p, o => (p, o) :: (edges t o ++ forestEdges ts p (o + (weights t).length))
end

/-- The linking matrix of the plumbing on `n` vertices: weights on the diagonal, `1` on each
edge, `0` elsewhere (Neumann 1981; Gompf–Stipsicz 1999, §6.1). -/
def linkMat (t : PTree) (n : ℕ) : Matrix (Fin n) (Fin n) ℤ :=
  Matrix.of fun i j =>
    if i = j then (weights t).getD i.val 0
    else if (i.val, j.val) ∈ edges t 0 ∨ (j.val, i.val) ∈ edges t 0 then 1 else 0

end PTree

/-! ## `Σ(2,3,5)` -/

/-- The `E₈` plumbing tree: all weights `−2`, a trivalent vertex with arms of `1`, `2` and `4`
vertices. Its boundary is the Poincaré homology sphere `Σ(2,3,5)`, the link of the `E₈`
singularity `x² + y³ + z⁵ = 0` (Milnor 1975; Gompf–Stipsicz 1999, §6.1). -/
def e8Tree : PTree :=
  .node (-2) [PlumbingDatum.chainTree (-2) [], PlumbingDatum.chainTree (-2) [-2],
    PlumbingDatum.chainTree (-2) [-2, -2, -2]]

theorem e8Tree_card : (PTree.weights e8Tree).length = 8 := by decide

/-- The integer inverse of the `E₈` linking matrix (minus the inverse Cartan matrix). -/
def e8Inv : Matrix (Fin 8) (Fin 8) ℤ :=
  !![-30, -15, -20, -10, -24, -18, -12, -6; -15, -8, -10, -5, -12, -9, -6, -3;
    -20, -10, -14, -7, -16, -12, -8, -4; -10, -5, -7, -4, -8, -6, -4, -2;
    -24, -12, -16, -8, -20, -15, -10, -5; -18, -9, -12, -6, -15, -12, -8, -4;
    -12, -6, -8, -4, -10, -8, -6, -3; -6, -3, -4, -2, -5, -4, -3, -2]

theorem e8_linkMat_mul_inv : PTree.linkMat e8Tree 8 * e8Inv = 1 := by decide

/-- **`|det| = 1` for the `E₈` plumbing**: its boundary `Σ(2,3,5)` is an integral homology sphere. -/
theorem isUnit_det_linkMat_e8 : IsUnit (PTree.linkMat e8Tree 8).det :=
  Matrix.isUnit_det_of_right_inverse e8_linkMat_mul_inv

/-- `H₁(Σ(2,3,5)) = coker(linkMat e8Tree) = 0`. -/
theorem H1_e8_subsingleton : Subsingleton (LinkingMatrix.H1 (PTree.linkMat e8Tree 8)) := by
  have h : LinearMap.range (PTree.linkMat e8Tree 8).mulVecLin = ⊤ :=
    LinearMap.range_eq_top.mpr fun v =>
      ⟨e8Inv *ᵥ v, by simp [Matrix.mulVec_mulVec, e8_linkMat_mul_inv]⟩
  exact Submodule.subsingleton_quotient_iff_eq_top.mpr h

/-- The Seifert star `(−1; −2, −3, −5)`. -/
def star235 : PTree := .node (-1) [.node (-2) [], .node (-3) [], .node (-5) []]

theorem star235_card : (PTree.weights star235).length = 4 := by decide

/-- The integer inverse of the star's linking matrix. -/
def star235Inv : Matrix (Fin 4) (Fin 4) ℤ :=
  !![30, 15, 10, 6; 15, 7, 5, 3; 10, 5, 3, 2; 6, 3, 2, 1]

theorem star235_linkMat_mul_inv : PTree.linkMat star235 4 * star235Inv = 1 := by decide

theorem isUnit_det_linkMat_star235 : IsUnit (PTree.linkMat star235 4).det :=
  Matrix.isUnit_det_of_right_inverse star235_linkMat_mul_inv

/-! ## Non-vacuity: the SU(2)_k / Temperley–Lieb data is a plumbing datum

Ring-first (§7c): the datum is built over any commutative domain with a primitive
`4(k+2)`-th root of unity. The one field-only step, that the vacuum entries `[j+1]` are
units, is the named hypothesis `hd`. Over a domain they are nonzero
(`qIntBal_succ_ne_zero`), so `hd` holds over every field; `tlPlumbing_zmod17` discharges it
concretely over `𝔽₁₇`. -/

section TL

open QOU.HeckeTemperleyLieb.TLRootOfUnity

variable {R : Type*} [CommRing R] [IsDomain R]

omit [IsDomain R] in
/-- The vacuum row `S_{0j} = [j+1]` of the level-`k` S-matrix has no zero entry: `[n] ≠ 0` for
`1 ≤ n ≤ k+1` at a primitive `2(k+2)`-th root of unity, over any commutative ring. -/
theorem qIntBal_succ_ne_zero {ζ : Rˣ} (k : ℕ) (hζ : IsPrimitiveRoot ζ (2 * (k + 2)))
    (j : Fin (k + 1)) : qIntBal ζ (j.val + 1) ≠ 0 := by
  intro h
  have e0 := qDelta_mul_qInt ζ (j.val + 1)
  rw [h, mul_zero] at e0
  have e : ζ ^ ((j.val + 1 : ℕ) : ℤ) = ζ ^ (-((j.val + 1 : ℕ) : ℤ)) :=
    Units.ext (sub_eq_zero.mp e0.symm)
  have h2 : ζ ^ ((j.val + 1 : ℕ) : ℤ) * ζ ^ ((j.val + 1 : ℕ) : ℤ) = 1 := by
    calc ζ ^ ((j.val + 1 : ℕ) : ℤ) * ζ ^ ((j.val + 1 : ℕ) : ℤ)
        = ζ ^ (-((j.val + 1 : ℕ) : ℤ)) * ζ ^ ((j.val + 1 : ℕ) : ℤ) := by rw [← e]
      _ = 1 := by rw [← zpow_add, neg_add_cancel, zpow_zero]
  rw [zpow_natCast, ← pow_add] at h2
  exact hζ.pow_ne_one_of_pos_of_lt (by omega) (by omega) h2

/-- **The SU(2)_k / Temperley–Lieb modular data is a `PlumbingDatum`** over every commutative
domain with a primitive `4(k+2)`-th root of unity in which the vacuum row `[j+1]` is invertible
(the named field-only step `hd`): `tlDatum` together with `S` symmetric. -/
noncomputable def tlPlumbing (ω : Rˣ) (k : ℕ) (hω : IsPrimitiveRoot ω (4 * (k + 2)))
    (hd : ∀ j : Fin (k + 1), IsUnit (qIntBal (ω ^ 2) (j.val + 1))) :
    PlumbingDatum (Fin (k + 1)) R where
  toModularSurgeryDatum := tlDatum ω k hω
  S_symm i j := by
    show sMatrix (ω ^ 2) k i j = sMatrix (ω ^ 2) k j i
    simp only [sMatrix, mul_comm]
  d j := (hd j).unit
  d_val j := by
    show qIntBal (ω ^ 2) (j.val + 1) = sMatrix (ω ^ 2) k 0 j
    simp [sMatrix]

end TL

/-- A concrete `PlumbingDatum` over `𝔽₁₇` (`ω = 2`, level `k = 0`): `hd` is discharged because
`[1] ≠ 0` and `𝔽₁₇` is a field, so the hypotheses of `PlumbingDatum` are jointly satisfiable. -/
noncomputable def tlPlumbing_zmod17 : PlumbingDatum (Fin 1) (ZMod 17) :=
  have hω : IsPrimitiveRoot QOU.HeckeTemperleyLieb.TLRootOfUnity.two17 (4 * (0 + 2)) := by
    rw [← IsPrimitiveRoot.coe_units_iff]
    exact QOU.HeckeTemperleyLieb.TLRootOfUnity.two_isPrimitiveRoot_eight_zmod17
  tlPlumbing QOU.HeckeTemperleyLieb.TLRootOfUnity.two17 0 hω fun j =>
    Ne.isUnit (qIntBal_succ_ne_zero 0
      (QOU.HeckeTemperleyLieb.TLRootOfUnity.isPrimitiveRoot_sq 0 hω) j)

end QOU.BraidKnot.Kirby
