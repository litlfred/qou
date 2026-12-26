import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Sum
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The response of an electrical network, and local moves

A network is a finite graph, with parallel edges and loops allowed, whose edges carry conductances
in a commutative ring. Its vertices are the boundary `B` and the interior `I`. The response is the
relation between the boundary potentials `f` and the currents `g` that flow in at the boundary, when
no current is lost at the interior vertices. It is defined for every network. When the block of the
Kirchhoff matrix at the interior vertices is invertible, it is the graph of the response matrix,
the Schur complement of that block.

* `response_glue`: the response of a network that is glued from an outside network and a local one
  depends on the local one only through its own response;
* `response_congr`: hence a local network can be replaced by any other with the same response;
* `star_mesh`: a star with any number of terminals, the sum of whose conductances is a unit, has the
  response of the mesh on its terminals;
* `parallel`, `loop`, `series`, `pendant`: **Lam–Pylyavskyy, Proposition 2.1**.

There is no positivity and no connectedness hypothesis.

## References

* T. Lam, P. Pylyavskyy, *Electrical networks and Lie theory*, Algebra Number Theory 9 (2015)
  1401–1418, Proposition 2.1. [lam-pylyavskyy2015]
-/

namespace MathlibExt.Electrical.LocalMoves

open Finset

variable {R : Type*} [CommRing R]

/-- A network with vertices `V` and edges `E`: the two ends and the conductance of every edge. -/
structure Net (V E R : Type*) where
  s : E → V
  t : E → V
  w : E → R

variable {V E : Type*} [DecidableEq V] [Fintype E]

/-- The current that flows out of the vertex `x` into the edges, for the potential `φ`. -/
def Net.lap (N : Net V E R) (φ : V → R) (x : V) : R :=
  ∑ e, ((if N.s e = x then N.w e * (φ (N.s e) - φ (N.t e)) else 0)
    + if N.t e = x then N.w e * (φ (N.t e) - φ (N.s e)) else 0)

section Glue

variable {B I T J Eo Em : Type*} [DecidableEq B] [DecidableEq I] [DecidableEq T] [DecidableEq J]
  [Fintype Eo] [Fintype Em] [Fintype T]

/-- Boundary potentials `f` and boundary currents `g` of a network with boundary `B` and interior
`I`: there are potentials at the interior vertices for which no current is lost there. -/
def Response (N : Net (B ⊕ I) E R) (f g : B → R) : Prop :=
  ∃ u : I → R, (∀ b, N.lap (Sum.elim f u) (.inl b) = g b) ∧ ∀ i, N.lap (Sum.elim f u) (.inr i) = 0

/-- The outside network `N` with the local network `M` attached: the terminals `T` of `M` are placed
by `τ`, and the interior vertices `J` of `M` become new interior vertices. -/
def glue (N : Net (B ⊕ I) Eo R) (τ : T → B ⊕ I) (M : Net (T ⊕ J) Em R) :
    Net (B ⊕ (I ⊕ J)) (Eo ⊕ Em) R where
  s := Sum.elim (fun e => Sum.map id .inl (N.s e))
    fun e => Sum.elim (fun k => Sum.map id .inl (τ k)) (fun j => .inr (.inr j)) (M.s e)
  t := Sum.elim (fun e => Sum.map id .inl (N.t e))
    fun e => Sum.elim (fun k => Sum.map id .inl (τ k)) (fun j => .inr (.inr j)) (M.t e)
  w := Sum.elim N.w M.w

omit [CommRing R] [DecidableEq T] [Fintype T] [DecidableEq B] [DecidableEq I] [DecidableEq J] in
theorem elim_embed (f : B → R) (u : I → R) (v : J → R) (x : B ⊕ I) :
    Sum.elim f (Sum.elim u v) (Sum.map id .inl x) = Sum.elim f u x := by
  rcases x with b | i <;> rfl

omit [DecidableEq T] [Fintype T] [DecidableEq B] [DecidableEq I] [DecidableEq J] in
theorem embed_injective : Function.Injective (Sum.map id .inl : B ⊕ I → B ⊕ (I ⊕ J)) :=
  Sum.map_injective.2 ⟨Function.injective_id, Sum.inl_injective⟩

omit [DecidableEq T] [Fintype T] [DecidableEq B] [DecidableEq I] [DecidableEq J] in
theorem embed_ne (x : B ⊕ I) (j : J) :
    (Sum.map id .inl x : B ⊕ (I ⊕ J)) ≠ .inr (.inr j) := by
  rcases x with b | i <;> simp

omit [CommRing R] [DecidableEq T] [Fintype T] [DecidableEq B] [DecidableEq I] [DecidableEq J] in
theorem elim_attach (f : B → R) (u : I → R) (v : J → R) (τ : T → B ⊕ I) (y : T ⊕ J) :
    Sum.elim f (Sum.elim u v)
        (Sum.elim (fun k => Sum.map id .inl (τ k)) (fun j => .inr (.inr j)) y)
      = Sum.elim (fun k => Sum.elim f u (τ k)) v y := by
  rcases y with k | j
  · exact elim_embed f u v (τ k)
  · rfl

omit [Fintype T] in
/-- At a new vertex only the local network contributes. -/
theorem lap_glue_new (N : Net (B ⊕ I) Eo R) (τ : T → B ⊕ I) (M : Net (T ⊕ J) Em R) (f : B → R)
    (u : I → R) (v : J → R) (j : J) :
    (glue N τ M).lap (Sum.elim f (Sum.elim u v)) (.inr (.inr j))
      = M.lap (Sum.elim (fun k => Sum.elim f u (τ k)) v) (.inr j) := by
  have h : ∀ y : T ⊕ J, (Sum.elim (fun k => Sum.map id .inl (τ k)) (fun j => .inr (.inr j)) y
      : B ⊕ (I ⊕ J)) = .inr (.inr j) ↔ y = .inr j := by
    rintro (k | j')
    · simp [embed_ne]
    · simp
  simp only [Net.lap, Fintype.sum_sum_type, glue, Sum.elim_inl, Sum.elim_inr, embed_ne, if_false,
    add_zero, sum_const_zero, zero_add, elim_attach, h]

/-- At an old vertex the currents of the two networks add up. -/
theorem lap_glue_old (N : Net (B ⊕ I) Eo R) (τ : T → B ⊕ I) (M : Net (T ⊕ J) Em R) (f : B → R)
    (u : I → R) (v : J → R) (x : B ⊕ I) :
    (glue N τ M).lap (Sum.elim f (Sum.elim u v)) (Sum.map id .inl x)
      = N.lap (Sum.elim f u) x
        + ∑ k, if τ k = x then M.lap (Sum.elim (fun k => Sum.elim f u (τ k)) v) (.inl k)
          else 0 := by
  have h : ∀ (y : T ⊕ J) (c : R),
      (if (Sum.elim (fun k => Sum.map id .inl (τ k)) (fun j => .inr (.inr j)) y : B ⊕ (I ⊕ J))
        = Sum.map id .inl x then c else 0)
      = ∑ k, if τ k = x then (if y = .inl k then c else 0) else 0 := by
    rintro (k | j) c
    · rw [sum_eq_single k (fun k' _ hk => by simp [hk.symm]) (by simp)]
      simp [embed_injective.eq_iff]
    · simp [(embed_ne x j).symm]
  simp only [Net.lap, Fintype.sum_sum_type, glue, Sum.elim_inl, Sum.elim_inr,
    embed_injective.eq_iff, elim_embed, elim_attach, h]
  congr 1
  simp only [← sum_add_distrib]
  rw [sum_comm]
  refine sum_congr rfl fun k _ => ?_
  split_ifs
  · rfl
  · simp

/-- **The response of a glued network** depends on the local network only through its response. -/
theorem response_glue (N : Net (B ⊕ I) Eo R) (τ : T → B ⊕ I) (M : Net (T ⊕ J) Em R) (f g : B → R) :
    Response (glue N τ M) f g ↔ ∃ (u : I → R) (h : T → R),
      Response M (fun k => Sum.elim f u (τ k)) h ∧
      (∀ b, N.lap (Sum.elim f u) (.inl b) + ∑ k, (if τ k = .inl b then h k else 0) = g b) ∧
      ∀ i, N.lap (Sum.elim f u) (.inr i) + ∑ k, (if τ k = .inr i then h k else 0) = 0 := by
  constructor
  · rintro ⟨u, h1, h2⟩
    obtain ⟨u, v, rfl⟩ : ∃ u₁ u₂, u = Sum.elim u₁ u₂ := ⟨_, _, (Sum.elim_comp_inl_inr u).symm⟩
    refine ⟨u, _, ⟨v, fun k => rfl, fun j => ?_⟩, fun b => ?_, fun i => ?_⟩
    · rw [← lap_glue_new N]; exact h2 _
    · rw [← lap_glue_old N τ M f u v (.inl b)]; exact h1 b
    · rw [← lap_glue_old N τ M f u v (.inr i)]; exact h2 _
  · rintro ⟨u, h, ⟨v, k1, k2⟩, h1, h2⟩
    refine ⟨Sum.elim u v, fun b => ?_, ?_⟩
    · refine (lap_glue_old N τ M f u v (.inl b)).trans ?_
      simp only [k1]; exact h1 b
    · rintro (i | j)
      · refine (lap_glue_old N τ M f u v (.inr i)).trans ?_
        simp only [k1]; exact h2 i
      · rw [lap_glue_new]; exact k2 j

/-- **Local moves.** A local network can be replaced by another with the same response: the response
of the whole network does not change. -/
theorem response_congr {J' Em' : Type*} [DecidableEq J'] [Fintype Em'] {M : Net (T ⊕ J) Em R}
    {M' : Net (T ⊕ J') Em' R} (h : ∀ p c, Response M p c ↔ Response M' p c)
    (N : Net (B ⊕ I) Eo R) (τ : T → B ⊕ I) (f g : B → R) :
    Response (glue N τ M) f g ↔ Response (glue N τ M') f g := by
  simp only [response_glue, h]

end Glue

/-! ## Local networks -/

section Local

variable {T : Type*} [DecidableEq T] [Fintype T]

/-- The star: a new interior vertex, joined to the terminal `k` with conductance `a k`. -/
def star (a : T → R) : Net (T ⊕ Unit) T R := ⟨.inl, fun _ => .inr (), a⟩

theorem response_star (a p c : T → R) : Response (star a) p c ↔
    ∃ u : R, (∀ k, a k * (p k - u) = c k) ∧ ∑ k, a k * (u - p k) = 0 := by
  have h1 : ∀ (u : Unit → R) k, (star a).lap (Sum.elim p u) (.inl k) = a k * (p k - u ()) := by
    intro u k
    simp [Net.lap, star]
  have h2 : ∀ (u : Unit → R), (star a).lap (Sum.elim p u) (.inr ()) = ∑ k, a k * (u () - p k) := by
    intro u
    simp [Net.lap, star]
  constructor
  · rintro ⟨u, k1, k2⟩
    exact ⟨u (), fun k => by rw [← h1, k1], by rw [← h2, k2]⟩
  · rintro ⟨u, k1, k2⟩
    exact ⟨fun _ => u, fun k => by rw [h1, k1], fun _ => by rw [h2, k2]⟩

/-- The response of a star, when the sum of its conductances is a unit. -/
theorem response_star_iff (a p c : T → R) {d : R} (hd : (∑ k, a k) * d = 1) :
    Response (star a) p c ↔ ∀ k, ∑ j, a k * a j * d * (p k - p j) = c k := by
  have key : ∀ k, ∑ j, a k * a j * d * (p k - p j) = a k * (p k - d * ∑ j, a j * p j) := by
    intro k
    have : ∑ j, a k * a j * d * (p k - p j)
        = a k * d * p k * ∑ j, a j - a k * d * ∑ j, a j * p j := by
      rw [mul_sum, mul_sum, ← sum_sub_distrib]
      exact sum_congr rfl fun j _ => by ring
    rw [this]
    linear_combination a k * p k * hd
  have hu : ∀ u, ∑ k, a k * (u - p k) = (∑ k, a k) * u - ∑ k, a k * p k := fun u => by
    rw [sum_mul, ← sum_sub_distrib]
    exact sum_congr rfl fun k _ => by ring
  rw [response_star]
  simp only [key, hu]
  constructor
  · rintro ⟨u, h1, h2⟩ k
    rw [← h1]
    linear_combination a k * d * h2 - a k * u * hd
  · intro h
    exact ⟨_, h, by linear_combination (∑ j, a j * p j) * hd⟩

omit [Fintype T] in
/-- A network without interior vertices has the response of its Laplacian. -/
theorem response_of_isEmpty {J : Type*} [DecidableEq J] [IsEmpty J] (M : Net (T ⊕ J) E R)
    (p c : T → R) :
    Response M p c ↔ ∀ k, M.lap (Sum.elim p fun j => isEmptyElim j) (.inl k) = c k := by
  constructor
  · rintro ⟨u, h, -⟩ k
    rw [← h k]; congr!
  · exact fun h => ⟨_, h, fun j => isEmptyElim j⟩

/-- The mesh: the terminals `i < j` are joined with conductance `m i j`. -/
def mesh [LinearOrder T] (m : T → T → R) : Net (T ⊕ Empty) {p : T × T // p.1 < p.2} R :=
  ⟨fun e => .inl e.1.1, fun e => .inl e.1.2, fun e => m e.1.1 e.1.2⟩

/-- **Star–mesh.** A star has the response of the mesh with the conductances `a i a j / ∑ a`. -/
theorem star_mesh {T : Type*} [LinearOrder T] [Fintype T] (a : T → R) {d : R}
    (hd : (∑ k, a k) * d = 1) (p c : T → R) :
    Response (star a) p c ↔ Response (mesh fun i j => a i * a j * d) p c := by
  rw [response_star_iff a p c hd, response_of_isEmpty]
  refine forall_congr' fun k => Eq.congr_left ?_
  have h : ∀ F : T → T → R, ∑ e : {p : T × T // p.1 < p.2}, F e.1.1 e.1.2
      = ∑ i, ∑ j, if i < j then F i j else 0 := fun F => by
    rw [← Fintype.sum_prod_type' (f := fun i j => if i < j then F i j else 0), ← sum_filter]
    exact (sum_subtype (univ.filter fun p : T × T => p.1 < p.2)
      (fun p => by rw [mem_filter, and_iff_right (mem_univ p)]) fun p => F p.1 p.2).symm
  have h' := h fun i j => (if i = k then a i * a j * d * (p i - p j) else 0)
    + if j = k then a i * a j * d * (p j - p i) else 0
  simp only [Net.lap, mesh, Sum.inl.injEq, Sum.elim_inl]
  rw [h']
  have e : ∀ i j : T, (if i < j then (if i = k then a i * a j * d * (p i - p j) else 0)
      + (if j = k then a i * a j * d * (p j - p i) else 0) else 0)
      = (if i = k then (if k < j then a k * a j * d * (p k - p j) else 0) else 0)
        + if j = k then (if i < k then a k * a i * d * (p k - p i) else 0) else 0 := by
    intro i j
    by_cases h1 : i = k <;> by_cases h2 : j = k
    · subst h1; subst h2; simp
    · subst h1; simp [h2]
    · subst h2; simp only [h1, if_false, if_true, zero_add]
      split_ifs
      · ring
      · rfl
    · simp [h1, h2]
  simp only [e, sum_add_distrib]
  rw [sum_comm (f := fun i j => if j = k then (if i < k then _ else 0) else 0)]
  simp only [sum_ite_irrel, sum_const_zero, sum_ite_eq', mem_univ, if_true]
  rw [← sum_add_distrib]
  refine sum_congr rfl fun j _ => ?_
  rcases lt_trichotomy k j with h | h | h
  · simp [h, h.not_gt]
  · subst h; simp
  · simp [h, h.not_gt]

/-- The network without edges. -/
def empty (T R : Type*) : Net (T ⊕ Empty) Empty R := ⟨Empty.elim, Empty.elim, Empty.elim⟩

/-- Edges between two terminals, with the conductances `a`. -/
def edges (a : E → R) : Net (Fin 2 ⊕ Empty) E R := ⟨fun _ => .inl 0, fun _ => .inl 1, a⟩

/-- **Parallel edges** can be replaced by one edge with the sum of the conductances. -/
theorem parallel (a : E → R) (p c : Fin 2 → R) :
    Response (edges a) p c ↔ Response (edges fun _ : Unit => ∑ e, a e) p c := by
  rw [response_of_isEmpty, response_of_isEmpty]
  refine forall_congr' fun k => Eq.congr_left ?_
  fin_cases k <;> simp [Net.lap, edges, sum_mul]

/-- **Loops** can be removed. -/
theorem loop (a : R) (p c : Unit → R) :
    Response (⟨fun _ => .inl (), fun _ => .inl (), fun _ => a⟩ : Net (Unit ⊕ Empty) Unit R) p c
      ↔ Response (empty Unit R) p c := by
  rw [response_of_isEmpty, response_of_isEmpty]
  refine forall_congr' fun k => Eq.congr_left ?_
  simp [Net.lap]

/-- **An interior vertex of degree one** can be removed. -/
theorem pendant {a d : R} (hd : a * d = 1) (p c : Unit → R) :
    Response (star fun _ : Unit => a) p c ↔ Response (empty Unit R) p c := by
  rw [response_star_iff _ p c (d := d) (by simpa using hd), response_of_isEmpty]
  refine forall_congr' fun k => Eq.congr_left ?_
  simp [Net.lap]

/-- **Edges in series**: the conductances `a, b` give `a b / (a + b)`. -/
theorem series {a b d : R} (hd : (a + b) * d = 1) (p c : Fin 2 → R) :
    Response (star ![a, b]) p c ↔ Response (edges fun _ : Unit => a * b * d) p c := by
  rw [response_star_iff _ p c (d := d) (by simpa using hd), response_of_isEmpty]
  refine forall_congr' fun k => Eq.congr_left ?_
  fin_cases k <;> simp [Net.lap, edges]; ring

end Local

end MathlibExt.Electrical.LocalMoves
