import QOU.MassTheory.EmCouplingBringZeroMode
import Mathlib.GroupTheory.Perm.Cycle.Type
import Mathlib.Logic.Relation
import Mathlib.NumberTheory.Padics.PadicVal.Basic

/-!
# Stable graphs of Bring's genus: a combinatorial model of a Mumford degeneration

Bean `qou-l4t2`, epic 08a2 (germ route). Exploration only: no instance or term of
`GermPeriodShare`, no core change, nothing wired into compute. Audit:
`docs/audits/2026-12-04-phi-bring-degeneration.md`.

`PhiVanishingCyclePeriod` takes the number `g` of vanishing cycles as a bare `ℕ`. This file
supplies the combinatorial object that a count of vanishing cycles comes from: the **dual graph**
of the special fibre of a stable degeneration (Deligne–Mumford 1969; Arbarello–Cornalba–Griffiths
Vol. II Ch. X). A vertex is a component, with its geometric genus; a half-edge is a branch of a
node; the involution `ι` pairs the two branches of each node. For a connected graph the first
Betti number is `b₁ = |E| − |V| + 1` (Baker–Norine 2007), and the arithmetic genus of the special
fibre is `b₁ + Σ g_v`. A degeneration is **totally degenerate** (Mumford 1972: the special fibre
is a tree-like union of `ℙ¹`s, the generic fibre a Mumford curve) when every `g_v = 0`; it is
**maximal** in the boundary-stratum sense when, moreover, every vertex is trivalent.

What is proved, with Bring's genus taken from the `(2,4,5)` tiling (`bringTiling_b1`), not as a
literal:

* `bringGenus_eq`: `g(Bring) = (2 − χ)/2 = 4`.
* `b1_eq_bringGenus`, `b1_eq_four`: any totally degenerate stable graph of arithmetic genus
  `g(Bring)` has `b₁ = g(Bring) = 4`.
* `card_le_six`, `numEdges_le_nine`: stability bounds such a graph to `|V| ≤ 6`, `|E| ≤ 9`.
* `trivalent_iff_card_six`: it is trivalent (maximal) iff `|V| = 6` (then `|E| = 9`).
* `k33`, `k33_b1`, `k33_isTotallyDegenerate`, `k33_arithGenus`, `k33_trivalent`: the complete
  bipartite graph `K₃,₃` is a trivalent, totally degenerate stable graph with
  `b₁ = 9 − 6 + 1 = 4 = g(Bring)`. The class is non-empty. `K₃,₃` is **an** example; nothing
  here says it is the dual graph of a degeneration of Bring's curve.
* `aut_trivial_of_pow_five`: a trivalent stable graph with six vertices (every maximal genus-4
  graph) has **no automorphism of order 5**. So neither `S₅` nor its `C₅` can act faithfully on a
  maximal degeneration of a genus-4 curve, and an `S₅`-equivariant totally degenerate
  degeneration of Bring's curve, if one exists, is not trivalent.
* `serreJ_padicVal_two`, `serreJ_padicVal_five`: the `j`-invariant `−25/2` of the elliptic factor
  of `Jac(Bring)` (`QOU.QBeta.bring_serre_j_invariant`) has `v₂ = −1 < 0` and `v₅ = 2 ≥ 0`. By
  Tate (Silverman AEC VII.5.5) the factor has potentially multiplicative reduction at `2` only.
  The step from this to the stable reduction of Bring's curve (isogeny invariance of the toric
  rank, Raynaud's toric rank `= b₁`) is cited in the audit, not formalised.

Pure combinatorics and rational arithmetic; no `ℝ`, no measured value.

-- Ref: [mumford1972] D. Mumford, An analytic construction of degenerating curves over complete
--   local rings, Compositio Math. 24 (1972) 129–174.
-- Ref: [gerritzen-vdput1980] L. Gerritzen, M. van der Put, Schottky Groups and Mumford Curves,
--   LNM 817, Springer 1980.
-- Ref: [deligne-mumford1969] P. Deligne, D. Mumford, The irreducibility of the space of curves of
--   given genus, Publ. Math. IHÉS 36 (1969) 75–109 (stable curves; Aut is finite and unramified).
-- Ref: [acg2011] E. Arbarello, M. Cornalba, P. Griffiths, Geometry of Algebraic Curves II,
--   Grundlehren 268, Springer 2011, Ch. X (dual graphs, stratification of the boundary).
-- Ref: [baker-norine2007] M. Baker, S. Norine, Riemann–Roch and Abel–Jacobi theory on a finite
--   graph, Adv. Math. 215 (2007) 766–788 (genus of a connected graph `|E| − |V| + 1`).
-- Ref: [riera-rodriguez-1992] G. Riera, R. Rodríguez, The period matrix of Bring's curve,
--   Pacific J. Math. 154 (1992) 179–200 (Serre: `Jac(Bring) ~ E⁴`).
-- Ref: [silverman2009] J. Silverman, The Arithmetic of Elliptic Curves, GTM 106, 2nd ed.,
--   Prop. VII.5.5 (potentially multiplicative reduction iff `v(j) < 0`).
-/

set_option autoImplicit false

namespace QOU.MassTheory
namespace BringMaximalDegeneration

open Finset QOU.Archimedean

/-! ## Bring's genus from the tiling -/

/-- Bring's genus, read off the `(2,4,5)` tiling: `g = (2 − χ)/2`. -/
def bringGenus : ℤ := (2 - bringTilingEuler) / 2

theorem bringGenus_eq : bringGenus = 4 := by
  unfold bringGenus; rw [bringTiling_b1]; norm_num

/-- The surface Betti number is twice the genus: `2 g(Bring) = 2 − χ = 8`. -/
theorem two_mul_bringGenus : 2 * bringGenus = 2 - bringTilingEuler := by
  rw [bringGenus_eq, bringTiling_b1]; norm_num

/-! ## Stable graphs -/

/-- Adjacency in a half-edge graph: two vertices joined by an edge (loops and multiplicity
forgotten). Used only to state connectedness. -/
def Adj {V H : Type*} (vert : H → V) (ι : H → H) (u v : V) : Prop :=
  ∃ h, vert h = u ∧ vert (ι h) = v

/-- A **stable graph** (dual graph of a stable curve): vertices `V` with genera, half-edges `H`,
the vertex of each half-edge, and a fixed-point-free involution `ι` pairing the two branches of
each node. Connected, and every vertex is stable: `2 g_v + val(v) ≥ 3`. -/
structure StableGraph (V H : Type*) [Fintype V] [Fintype H] [DecidableEq V] where
  vert : H → V
  ι : Equiv.Perm H
  ι_invol : ∀ h, ι (ι h) = h
  ι_ne : ∀ h, ι h ≠ h
  genus : V → ℕ
  connected : ∀ u v, Relation.ReflTransGen (Adj vert ι) u v
  stable : ∀ v, 3 ≤ 2 * genus v + (univ.filter fun h => vert h = v).card

variable {V H : Type*} [Fintype V] [Fintype H] [DecidableEq V] [DecidableEq H]

namespace StableGraph

variable (Γ : StableGraph V H)

/-- The valence of a vertex: the number of half-edges at it. -/
def valence (v : V) : ℕ := (univ.filter fun h => Γ.vert h = v).card

/-- The number of edges (nodes): half the number of half-edges. -/
def numEdges (_ : StableGraph V H) : ℕ := Fintype.card H / 2

/-- The first Betti number of the (connected) graph, `|E| − |V| + 1`. -/
def b1 : ℤ := (Γ.numEdges : ℤ) - Fintype.card V + 1

/-- The arithmetic genus of the stable curve with this dual graph: `b₁ + Σ g_v`. -/
def arithGenus : ℤ := Γ.b1 + ∑ v, (Γ.genus v : ℤ)

/-- **Totally degenerate** (Mumford): every component is rational. -/
def IsTotallyDegenerate : Prop := ∀ v, Γ.genus v = 0

/-- **Maximal** (zero-dimensional boundary stratum): every vertex is trivalent. -/
def IsTrivalent : Prop := ∀ v, Γ.valence v = 3

omit [DecidableEq H] in
theorem ι_sq : Γ.ι ^ 2 = 1 := by
  ext h; simp [sq, Γ.ι_invol]

/-- Half-edges come in pairs: `2 |E| = |H|`. -/
theorem two_mul_numEdges : 2 * Γ.numEdges = Fintype.card H := by
  have hc := Equiv.Perm.card_compl_support_modEq (p := 2) (n := 1) (σ := Γ.ι)
    (by rw [pow_one]; exact Γ.ι_sq)
  have hempty : Γ.ι.supportᶜ = ∅ := by
    ext h; simp [Equiv.Perm.mem_support, Γ.ι_ne h]
  rw [hempty, card_empty] at hc
  have hdvd : 2 ∣ Fintype.card H := (Nat.modEq_zero_iff_dvd).mp hc.symm
  unfold numEdges; exact Nat.mul_div_cancel' hdvd

/-- The handshake lemma: `Σ val(v) = |H| = 2 |E|`. -/
theorem sum_valence : ∑ v, Γ.valence v = 2 * Γ.numEdges := by
  rw [two_mul_numEdges]
  unfold valence
  rw [← card_univ (α := H)]
  exact (card_eq_sum_card_fiberwise (fun h _ => mem_univ (Γ.vert h))).symm

omit [DecidableEq H] in
theorem arithGenus_eq_b1 (hT : Γ.IsTotallyDegenerate) : Γ.arithGenus = Γ.b1 := by
  unfold arithGenus
  rw [sum_eq_zero (fun v _ => by simp [hT v]), add_zero]

/-! ### Totally degenerate stable graphs of Bring's genus -/

omit [DecidableEq H] in
/-- **`b₁ = g(Bring)`.** A totally degenerate stable graph of arithmetic genus `g(Bring)` has
first Betti number `g(Bring)`: its `g` independent cycles are the vanishing cycles. -/
theorem b1_eq_bringGenus (hT : Γ.IsTotallyDegenerate) (hg : Γ.arithGenus = bringGenus) :
    Γ.b1 = bringGenus := by
  rw [← Γ.arithGenus_eq_b1 hT, hg]

omit [DecidableEq H] in
theorem b1_eq_four (hT : Γ.IsTotallyDegenerate) (hg : Γ.arithGenus = bringGenus) :
    Γ.b1 = 4 := by
  rw [Γ.b1_eq_bringGenus hT hg, bringGenus_eq]

omit [DecidableEq H] in
theorem three_le_valence (hT : Γ.IsTotallyDegenerate) (v : V) : 3 ≤ Γ.valence v := by
  have := Γ.stable v; rw [hT v] at this; simpa [valence] using this

/-- `3 |V| ≤ 2 |E|` for a totally degenerate stable graph. -/
theorem three_mul_card_le (hT : Γ.IsTotallyDegenerate) :
    3 * Fintype.card V ≤ 2 * Γ.numEdges := by
  rw [← Γ.sum_valence, ← card_univ, card_eq_sum_ones, mul_sum]
  exact sum_le_sum fun v _ => by simpa using Γ.three_le_valence hT v

/-- **Stability bound, vertices.** At most six components. -/
theorem card_le_six (hT : Γ.IsTotallyDegenerate) (hg : Γ.arithGenus = bringGenus) :
    Fintype.card V ≤ 6 := by
  have hb := Γ.b1_eq_four hT hg
  have h3 := Γ.three_mul_card_le hT
  unfold b1 at hb
  omega

/-- **Stability bound, edges.** At most nine nodes, so at most nine vanishing cycles' worth of
nodes, of which `g(Bring) = 4` are independent. -/
theorem numEdges_le_nine (hT : Γ.IsTotallyDegenerate) (hg : Γ.arithGenus = bringGenus) :
    Γ.numEdges ≤ 9 := by
  have hb := Γ.b1_eq_four hT hg
  have h6 := Γ.card_le_six hT hg
  unfold b1 at hb
  omega

/-- **Maximal ⇔ six components.** A totally degenerate stable graph of Bring's genus is trivalent
iff it has `6 = 2g − 2` vertices (then `9 = 3g − 3` edges). -/
theorem trivalent_iff_card_six (hT : Γ.IsTotallyDegenerate) (hg : Γ.arithGenus = bringGenus) :
    Γ.IsTrivalent ↔ Fintype.card V = 6 := by
  have hb := Γ.b1_eq_four hT hg
  unfold b1 at hb
  have hs := Γ.sum_valence
  constructor
  · intro htri
    simp only [IsTrivalent] at htri
    rw [sum_congr rfl (fun v _ => htri v), sum_const, card_univ, smul_eq_mul] at hs
    omega
  · intro h6 v
    have hsum : ∑ v, Γ.valence v = ∑ _v : V, 3 := by
      rw [hs, sum_const, card_univ, smul_eq_mul]; omega
    have := (sum_eq_sum_iff_of_le (s := univ) (fun v _ => Γ.three_le_valence hT v)).mp hsum.symm
    exact (this v (mem_univ v)).symm

theorem numEdges_eq_nine_of_trivalent (hT : Γ.IsTotallyDegenerate)
    (hg : Γ.arithGenus = bringGenus) (htri : Γ.IsTrivalent) : Γ.numEdges = 9 := by
  have hb := Γ.b1_eq_four hT hg
  have h6 := (Γ.trivalent_iff_card_six hT hg).mp htri
  unfold b1 at hb
  omega

/-! ### No automorphism of order five on a maximal genus-4 graph -/

/-- An automorphism of a stable graph: compatible permutations of half-edges and vertices. -/
structure Aut (Γ : StableGraph V H) where
  σH : Equiv.Perm H
  σV : Equiv.Perm V
  vert_comm : ∀ h, Γ.vert (σH h) = σV (Γ.vert h)
  ι_comm : ∀ h, Γ.ι (σH h) = σH (Γ.ι h)

/-- At a vertex fixed by an automorphism of order dividing 5, a trivalent fibre is fixed
pointwise (a permutation of three things of order dividing five is trivial). -/
theorem fiber_fixed (a : Γ.Aut) (h5 : a.σH ^ 5 = 1) (v : V) (hv : a.σV v = v)
    (h3 : Γ.valence v = 3) (h : H) (hh : Γ.vert h = v) : a.σH h = h := by
  haveI : Fact (Nat.Prime 5) := ⟨by decide⟩
  have hf : ∀ x, Γ.vert (a.σH x) = v ↔ Γ.vert x = v := by
    intro x
    rw [a.vert_comm]
    constructor
    · intro hx; exact a.σV.injective (hx.trans hv.symm)
    · intro hx; rw [hx, hv]
  let ρ := a.σH.subtypePerm (p := fun x => Γ.vert x = v) hf
  have hρ : ρ ^ 5 ^ 1 = 1 := by
    simp only [ρ, pow_one, Equiv.Perm.subtypePerm_pow, h5]
    ext x; simp
  have hc := Equiv.Perm.card_compl_support_modEq hρ
  have hcard : Fintype.card {x // Γ.vert x = v} = 3 := by
    rw [Fintype.card_subtype]; exact h3
  rw [hcard] at hc
  have hle : ρ.supportᶜ.card ≤ 3 := hcard ▸ card_le_univ _
  have h3' : ρ.supportᶜ.card = 3 := by
    unfold Nat.ModEq at hc; omega
  have huniv : ρ.supportᶜ = univ := eq_univ_of_card _ (h3'.trans hcard.symm)
  have hmem : (⟨h, hh⟩ : {x // Γ.vert x = v}) ∈ ρ.supportᶜ := huniv ▸ mem_univ _
  rw [mem_compl, Equiv.Perm.mem_support, not_not] at hmem
  exact congrArg Subtype.val hmem

/-- **No automorphism of order 5.** On a trivalent stable graph with six vertices (every maximal
graph of genus 4), an automorphism `(σH, σV)` with `σH⁵ = 1` and `σV⁵ = 1` is the identity.

Proof: `σV` has `≡ 6 ≡ 1 (mod 5)` fixed vertices, so 1 or 6. With 6, every trivalent fibre is
fixed pointwise. With exactly one fixed vertex `v₀`, its three half-edges are fixed, so are their
partners under `ι`, which therefore sit at a fixed vertex, i.e. at `v₀`; then `ι` would be a
fixed-point-free involution of a three-element set, which is impossible. -/
theorem aut_trivial_of_pow_five (htri : Γ.IsTrivalent) (h6 : Fintype.card V = 6) (a : Γ.Aut)
    (h5H : a.σH ^ 5 = 1) (h5V : a.σV ^ 5 = 1) : a.σH = 1 ∧ a.σV = 1 := by
  haveI : Fact (Nat.Prime 5) := ⟨by decide⟩
  have hc := Equiv.Perm.card_compl_support_modEq (p := 5) (n := 1) (σ := a.σV)
    (by rw [pow_one]; exact h5V)
  rw [h6] at hc
  have hle : a.σV.supportᶜ.card ≤ 6 := h6 ▸ card_le_univ _
  have hfix : ∀ w, w ∈ a.σV.supportᶜ ↔ a.σV w = w := by
    intro w; rw [mem_compl, Equiv.Perm.mem_support, not_not]
  have hcases : a.σV.supportᶜ.card = 1 ∨ a.σV.supportᶜ.card = 6 := by
    unfold Nat.ModEq at hc; omega
  rcases hcases with h1 | h6'
  · -- exactly one fixed vertex: contradiction
    exfalso
    obtain ⟨v₀, hv₀⟩ := card_eq_one.mp h1
    have hv₀fix : a.σV v₀ = v₀ := (hfix v₀).mp (hv₀ ▸ mem_singleton_self v₀)
    have honly : ∀ w, a.σV w = w → w = v₀ := by
      intro w hw; have := (hfix w).mpr hw; rw [hv₀] at this; exact mem_singleton.mp this
    have hpres : ∀ x, Γ.vert x = v₀ → Γ.vert (Γ.ι x) = v₀ := by
      intro x hx
      have hxf : a.σH x = x := Γ.fiber_fixed a h5H v₀ hv₀fix (htri v₀) x hx
      have hix : a.σH (Γ.ι x) = Γ.ι x := by rw [← a.ι_comm, hxf]
      apply honly
      rw [← a.vert_comm, hix]
    have hf : ∀ x, Γ.vert (Γ.ι x) = v₀ ↔ Γ.vert x = v₀ := by
      intro x; constructor
      · intro hx; have := hpres _ hx; rwa [Γ.ι_invol] at this
      · exact hpres x
    haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
    let q := Γ.ι.subtypePerm (p := fun x => Γ.vert x = v₀) hf
    have hq : q ^ 2 ^ 1 = 1 := by
      simp only [q, pow_one, Equiv.Perm.subtypePerm_pow, Γ.ι_sq]
      ext x; simp
    have hc2 := Equiv.Perm.card_compl_support_modEq hq
    have hempty : q.supportᶜ = ∅ := by
      ext x
      simp only [mem_compl, Equiv.Perm.mem_support, not_not, notMem_empty, iff_false]
      intro hx
      exact Γ.ι_ne x.1 (congrArg Subtype.val hx)
    have hcard : Fintype.card {x // Γ.vert x = v₀} = 3 := by
      rw [Fintype.card_subtype]; exact htri v₀
    rw [hempty, card_empty, hcard] at hc2
    unfold Nat.ModEq at hc2; omega
  · -- every vertex fixed
    have huniv : a.σV.supportᶜ = univ := eq_univ_of_card _ (h6'.trans h6.symm)
    have hV : ∀ w, a.σV w = w := fun w => (hfix w).mp (huniv ▸ mem_univ w)
    refine ⟨?_, ?_⟩
    · ext h
      exact Γ.fiber_fixed a h5H (Γ.vert h) (hV _) (htri _) h rfl
    · ext w; exact hV w

end StableGraph

/-! ## An example: `K₃,₃` -/

/-- Vertices of `K₃,₃`: two sides of three. -/
abbrev K33V := Fin 3 ⊕ Fin 3

/-- Half-edges of `K₃,₃`: edge `(i, j)` and a side. -/
abbrev K33H := Fin 3 × Fin 3 × Bool

/-- The vertex of a half-edge. -/
def k33Vert (x : K33H) : K33V := cond x.2.2 (Sum.inr x.2.1) (Sum.inl x.1)

/-- The branch swap. -/
def k33Iota : Equiv.Perm K33H where
  toFun x := (x.1, x.2.1, !x.2.2)
  invFun x := (x.1, x.2.1, !x.2.2)
  left_inv x := by simp
  right_inv x := by simp

theorem k33_adj (i j : Fin 3) : Adj k33Vert k33Iota (Sum.inl i) (Sum.inr j) :=
  ⟨(i, j, false), rfl, rfl⟩

theorem k33_adj' (i j : Fin 3) : Adj k33Vert k33Iota (Sum.inr j) (Sum.inl i) :=
  ⟨(i, j, true), rfl, rfl⟩

theorem k33_connected (u v : K33V) : Relation.ReflTransGen (Adj k33Vert k33Iota) u v := by
  have hr : ∀ u : K33V, Relation.ReflTransGen (Adj k33Vert k33Iota) (Sum.inl 0) u := by
    intro u
    rcases u with i | j
    · exact Relation.ReflTransGen.tail (Relation.ReflTransGen.single (k33_adj 0 0)) (k33_adj' i 0)
    · exact Relation.ReflTransGen.single (k33_adj 0 j)
  have hr' : ∀ u : K33V, Relation.ReflTransGen (Adj k33Vert k33Iota) u (Sum.inl 0) := by
    intro u
    rcases u with i | j
    · exact Relation.ReflTransGen.tail (Relation.ReflTransGen.single (k33_adj i 0)) (k33_adj' 0 0)
    · exact Relation.ReflTransGen.single (k33_adj' 0 j)
  exact (hr' u).trans (hr v)

/-- **`K₃,₃` as a stable graph** with all components rational. -/
def k33 : StableGraph K33V K33H where
  vert := k33Vert
  ι := k33Iota
  ι_invol x := by simp [k33Iota]
  ι_ne x := by
    rcases x with ⟨i, j, b⟩
    cases b <;> simp [k33Iota]
  genus _ := 0
  connected := k33_connected
  stable v := by revert v; decide

theorem k33_isTotallyDegenerate : k33.IsTotallyDegenerate := fun _ => rfl

theorem k33_trivalent : k33.IsTrivalent := by
  unfold StableGraph.IsTrivalent StableGraph.valence; decide

theorem k33_numEdges : k33.numEdges = 9 := by
  simp [StableGraph.numEdges]

/-- **`b₁(K₃,₃) = 9 − 6 + 1 = 4`**, computed from the graph. -/
theorem k33_b1 : k33.b1 = 4 := by
  simp [StableGraph.b1, k33_numEdges]

/-- `K₃,₃` has arithmetic genus `g(Bring)`, and its `b₁` equals `g(Bring)`. -/
theorem k33_arithGenus : k33.arithGenus = bringGenus := by
  rw [k33.arithGenus_eq_b1 k33_isTotallyDegenerate, k33_b1, bringGenus_eq]

/-- **The class is non-empty.** There is a maximal (trivalent, totally degenerate) stable graph
of Bring's genus. -/
theorem exists_maximal_bring_graph :
    ∃ Γ : StableGraph K33V K33H, Γ.IsTotallyDegenerate ∧ Γ.IsTrivalent ∧
      Γ.arithGenus = bringGenus :=
  ⟨k33, k33_isTotallyDegenerate, k33_trivalent, k33_arithGenus⟩

/-! ## Where `Jac(Bring)` can be toric: the `j`-invariant of its elliptic factor -/

/-- `v₂(−25/2) = −1 < 0`: the elliptic factor has potentially multiplicative reduction at `2`. -/
theorem serreJ_padicVal_two : padicValRat 2 (-25 / 2 : ℚ) = -1 := by
  rw [neg_div, padicValRat.neg, padicValRat.div (by norm_num) (by norm_num)]
  have h1 : padicValRat 2 (25 : ℚ) = 0 := by
    rw [show (25 : ℚ) = ((25 : ℕ) : ℚ) by norm_num, padicValRat.of_nat]; simp
  have h2 : padicValRat 2 (2 : ℚ) = 1 := by
    rw [show (2 : ℚ) = ((2 : ℕ) : ℚ) by norm_num, padicValRat.of_nat]; simp
  rw [h1, h2]; norm_num

/-- `v₅(−25/2) = 2 ≥ 0`: at `5` the elliptic factor has potentially good reduction. -/
theorem serreJ_padicVal_five : padicValRat 5 (-25 / 2 : ℚ) = 2 := by
  haveI : Fact (Nat.Prime 5) := ⟨by decide⟩
  rw [neg_div, padicValRat.neg, padicValRat.div (by norm_num) (by norm_num)]
  have h1 : padicValRat 5 (25 : ℚ) = 2 := by
    rw [show (25 : ℚ) = ((5 ^ 2 : ℕ) : ℚ) by norm_num, padicValRat.of_nat,
      padicValNat.prime_pow]; rfl
  have h2 : padicValRat 5 (2 : ℚ) = 0 := by
    rw [show (2 : ℚ) = ((2 : ℕ) : ℚ) by norm_num, padicValRat.of_nat]; simp
  rw [h1, h2]; norm_num

end BringMaximalDegeneration
end QOU.MassTheory
