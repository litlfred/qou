import MathlibExt.Electrical.RefinementTower

/-!
# Series subdivision: a Kron-exact refinement of any network

Put a midpoint on every edge. For each ordered pair `(x, y)` of distinct vertices with
`c(x, y) > 0` there is a midpoint `m` joined to `x` and to `y` with conductance `c(x, y)` each, and
the old edges are removed. Eliminating `m` gives `c·c/(2c) = c/2`; the two midpoints of the pair
give back `c(x, y)`.

* `subdiv`: the subdivided network on `V ⊕ N.Edge`.
* `subdiv_connected`: it is connected when `N` is.
* `subdiv_exact`: its Kron reduction onto the old vertices is `N`.
* `subdiv_effRes`: hence every effective resistance between old vertices is unchanged.

This works for every network, so it applies to Bring's 4-regular graph `Γ`, whose faces are
pentagons (the Kennelly 1→3 step needs triangles).
-/

set_option linter.unusedSectionVars false

namespace MathlibExt.Electrical

open Finset

variable {V : Type*} [Fintype V] [DecidableEq V]
variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

namespace Network

variable (N : Network V K)

/-- The edges of `N`: ordered pairs of distinct vertices with positive conductance. -/
abbrev Edge := {p : V × V // p.1 ≠ p.2 ∧ 0 < N.c p.1 p.2}

/-- Conductance between an old vertex and a midpoint. -/
def midC (x : V) (p : N.Edge) : K := if x = p.1.1 ∨ x = p.1.2 then N.c p.1.1 p.1.2 else 0

theorem midC_nonneg (x : V) (p : N.Edge) : 0 ≤ N.midC x p := by
  unfold midC; split_ifs
  · exact N.nonneg _ _
  · exact le_refl _

/-- Conductances of the subdivided network. -/
def subdivC : V ⊕ N.Edge → V ⊕ N.Edge → K
  | .inl _, .inl _ => 0
  | .inl x, .inr p => N.midC x p
  | .inr p, .inl x => N.midC x p
  | .inr _, .inr _ => 0

/-- **The series subdivision of `N`.** -/
def subdiv : Network (V ⊕ N.Edge) K where
  c := N.subdivC
  symm := by rintro (x | p) (y | q) <;> rfl
  nonneg := by
    rintro (x | p) (y | q)
    · exact le_refl _
    · exact N.midC_nonneg x q
    · exact N.midC_nonneg y p
    · exact le_refl _

/-- The old vertices inside the subdivision. -/
def old : Finset (V ⊕ N.Edge) := univ.map Function.Embedding.inl

theorem inl_mem_old (x : V) : (Sum.inl x : V ⊕ N.Edge) ∈ N.old := by simp [old]

theorem inr_not_mem_old (p : N.Edge) : (Sum.inr p : V ⊕ N.Edge) ∉ N.old := by simp [old]

theorem old_nonempty [Nonempty V] : N.old.Nonempty := by
  obtain ⟨x⟩ := ‹Nonempty V›
  exact ⟨_, N.inl_mem_old x⟩

/-- Old vertices are the vertices of `N`. -/
noncomputable def oldEquiv : V ≃ N.old :=
  Equiv.ofBijective (fun x => ⟨Sum.inl x, N.inl_mem_old x⟩) (by
    constructor
    · intro x y h; simpa using congrArg Subtype.val h
    · rintro ⟨u, hu⟩
      obtain ⟨x, -, rfl⟩ := mem_map.1 hu
      exact ⟨x, rfl⟩)

theorem oldEquiv_apply (x : V) : (N.oldEquiv x : V ⊕ N.Edge) = Sum.inl x := rfl

theorem subdiv_adj_mid (p : N.Edge) :
    N.subdiv.Adj (Sum.inl p.1.1) (Sum.inr p) ∧ N.subdiv.Adj (Sum.inr p) (Sum.inl p.1.2) := by
  constructor
  · show 0 < N.midC _ p; simp [midC, p.2.2]
  · show 0 < N.midC _ p; simp [midC, p.2.2]

theorem subdiv_connected (hN : N.Connected) : N.subdiv.Connected := by
  have hv : ∀ x y : V, Relation.ReflTransGen N.subdiv.Adj (Sum.inl x) (Sum.inl y) := by
    intro x y
    induction hN x y with
    | refl => exact .refl
    | @tail y z _ hyz ih =>
      by_cases h : y = z
      · subst h; exact ih
      · let p : N.Edge := ⟨(y, z), h, hyz⟩
        exact (ih.tail (N.subdiv_adj_mid p).1).tail (N.subdiv_adj_mid p).2
  have hp : ∀ p : N.Edge, Relation.ReflTransGen N.subdiv.Adj (Sum.inr p) (Sum.inl p.1.2) :=
    fun p => .single (N.subdiv_adj_mid p).2
  have hp' : ∀ p : N.Edge, Relation.ReflTransGen N.subdiv.Adj (Sum.inl p.1.1) (Sum.inr p) :=
    fun p => .single (N.subdiv_adj_mid p).1
  rintro (x | p) (y | q)
  · exact hv x y
  · exact (hv x q.1.1).trans (hp' q)
  · exact (hp p).trans (hv _ y)
  · exact ((hp p).trans (hv _ q.1.1)).trans (hp' q)

theorem subdiv_degree (p : N.Edge) : ∑ u, N.subdiv.c (Sum.inr p) u = 2 * N.c p.1.1 p.1.2 := by
  rw [Fintype.sum_sum_type]
  simp only [subdiv, subdivC, sum_const_zero, add_zero, midC]
  have e : ∀ x : V, (if x = p.1.1 ∨ x = p.1.2 then N.c p.1.1 p.1.2 else 0)
      = (if x = p.1.1 then N.c p.1.1 p.1.2 else 0) + (if x = p.1.2 then N.c p.1.1 p.1.2 else 0) := by
    intro x
    by_cases h1 : x = p.1.1
    · have : x ≠ p.1.2 := h1 ▸ p.2.1
      simp [h1, p.2.1]
    · by_cases h2 : x = p.1.2 <;> simp [h1, h2, Ne.symm p.2.1]
  simp_rw [e, sum_add_distrib, sum_ite_eq']
  simp; ring

theorem sum_edge_ite (q : V × V) (f : K) :
    ∑ p : N.Edge, (if (p : V × V) = q then f else 0)
      = if q.1 ≠ q.2 ∧ 0 < N.c q.1 q.2 then f else 0 := by
  split_ifs with hq
  · rw [sum_eq_single ⟨q, hq⟩]
    · simp
    · intro p _ hp; rw [if_neg]; intro h; exact hp (Subtype.ext h)
    · simp
  · refine sum_eq_zero fun p _ => ?_
    rw [if_neg]; rintro rfl; exact hq p.2

/-- The share of one midpoint on the pair `x ≠ y`. -/
theorem mid_share {x y : V} (hxy : x ≠ y) (p : N.Edge) :
    N.midC x p * N.midC y p / (2 * N.c p.1.1 p.1.2)
      = (if (p : V × V) = (x, y) then N.c x y / 2 else 0)
        + (if (p : V × V) = (y, x) then N.c x y / 2 else 0) := by
  obtain ⟨⟨a, b⟩, hab, hc⟩ := p
  simp only [midC] at *
  have hc' : N.c a b ≠ 0 := hc.ne'
  by_cases h1 : a = x ∧ b = y
  · obtain ⟨rfl, rfl⟩ := h1
    simp [hxy, Ne.symm hxy]
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination ((N.c a b)*2⁻¹) * (mul_inv_cancel₀ hc')
  by_cases h2 : a = y ∧ b = x
  · obtain ⟨rfl, rfl⟩ := h2
    simp [hxy, Ne.symm hxy, N.symm b a]
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination ((N.c a b)*2⁻¹) * (mul_inv_cancel₀ hc')
  have h1' : ¬ ((a, b) = (x, y)) := by simpa [Prod.ext_iff] using h1
  have h2' : ¬ ((a, b) = (y, x)) := by simpa [Prod.ext_iff] using h2
  simp only [h1', h2', if_false, add_zero]
  have : ¬ (x = a ∨ x = b) ∨ ¬ (y = a ∨ y = b) := by
    by_contra hcon
    push_neg at hcon
    obtain ⟨hx, hy⟩ := hcon
    rcases hx with rfl | rfl <;> rcases hy with rfl | rfl
    · exact hxy rfl
    · exact h1 ⟨rfl, rfl⟩
    · exact h2 ⟨rfl, rfl⟩
    · exact hxy rfl
  rcases this with h | h <;> simp [h]

/-- **The Kron reduction of the subdivision onto the old vertices is `N`** (for a network without
self-loops). -/
theorem subdiv_exact [Nonempty V] (hN : N.Connected) (hloop : ∀ x, N.c x x = 0) (x y : V) :
    (N.subdiv.kron (N.subdiv.liouville_of_connected (N.subdiv_connected hN)) N.old_nonempty
      (N.subdiv_connected hN)).c (N.oldEquiv x) (N.oldEquiv y) = N.c x y := by
  by_cases hxy : x = y
  · subst hxy
    change N.subdiv.kronC _ _ _ _ = _
    simp [kronC, hloop]
  have hne : N.oldEquiv x ≠ N.oldEquiv y := N.oldEquiv.injective.ne hxy
  have hind : ∀ u v, u ∉ N.old → v ∉ N.old → N.subdiv.c u v = 0 := by
    rintro (u | p) (v | q) hu hv
    · exact absurd (N.inl_mem_old u) hu
    · exact absurd (N.inl_mem_old u) hu
    · exact absurd (N.inl_mem_old v) hv
    · rfl
  have hd : ∀ u, u ∉ N.old → 0 < ∑ w, N.subdiv.c u w := by
    rintro (u | p) hu
    · exact absurd (N.inl_mem_old u) hu
    · rw [subdiv_degree]; have := p.2.2; positivity
  rw [N.subdiv.kron_independent _ _ _ hind hd _ _ hne, oldEquiv_apply, oldEquiv_apply]
  rw [sum_filter, Fintype.sum_sum_type]
  simp only [N.inl_mem_old, not_true_eq_false, if_false, sum_const_zero, zero_add,
    N.inr_not_mem_old, not_false_eq_true, if_true]
  have e : ∀ p : N.Edge, N.subdiv.c (Sum.inl x) (Sum.inr p) * N.subdiv.c (Sum.inr p) (Sum.inl y)
      / ∑ w, N.subdiv.c (Sum.inr p) w
      = (if (p : V × V) = (x, y) then N.c x y / 2 else 0)
        + (if (p : V × V) = (y, x) then N.c x y / 2 else 0) := by
    intro p; rw [subdiv_degree]; exact N.mid_share hxy p
  rw [sum_congr rfl fun p _ => e p, sum_add_distrib, sum_edge_ite, sum_edge_ite]
  show (0 : K) + _ = _
  simp only [ne_eq, hxy, not_false_eq_true, true_and, Ne.symm hxy, N.symm y x, zero_add]
  split_ifs with hc
  · ring
  · rw [add_zero]; exact (le_antisymm (not_lt.1 hc) (N.nonneg x y)).symm

/-- The subdivision has no self-loops, so it can be subdivided again. -/
theorem subdiv_loop (u : V ⊕ N.Edge) : N.subdiv.c u u = 0 := by
  rcases u with x | p <;> rfl

/-- **Series subdivision keeps every effective resistance.** -/
theorem subdiv_effRes [Nonempty V] (hN : N.Connected) (hloop : ∀ x, N.c x x = 0) (a b : V) :
    N.subdiv.effRes (Sum.inl a) (Sum.inl b) = N.effRes a b :=
  N.subdiv.effRes_refine _ (N.subdiv_connected hN) N.old_nonempty N N.oldEquiv
    (N.subdiv_exact hN hloop) a b

end Network

/-! ## The infinite series-subdivision tower -/

universe u

/-- One level of a tower: a finite, nonempty, connected, loopless network. -/
structure Level (K : Type*) [Field K] [LinearOrder K] [IsStrictOrderedRing K] where
  V : Type u
  [fin : Fintype V]
  [dec : DecidableEq V]
  [ne : Nonempty V]
  net : Network V K
  conn : net.Connected
  loop : ∀ x, net.c x x = 0

attribute [instance] Level.fin Level.dec Level.ne

/-- Subdivide every edge of a level. -/
def Level.next (L : Level.{u} K) : Level.{u} K where
  V := L.V ⊕ L.net.Edge
  net := L.net.subdiv
  conn := L.net.subdiv_connected L.conn
  loop := L.net.subdiv_loop

/-- The levels obtained from `L` by repeated series subdivision. -/
def Level.iter (L : Level.{u} K) : ℕ → Level.{u} K
  | 0 => L
  | n + 1 => (L.iter n).next

/-- **The series-subdivision tower over `L`.** -/
def Level.tower (L : Level.{u} K) : KronTower K where
  V n := (L.iter n).V
  fin n := (L.iter n).fin
  dec n := (L.iter n).dec
  net n := (L.iter n).net
  ne n := (L.iter n).ne

/-- The series-subdivision tower is Kron-exact. -/
noncomputable def Level.towerExact (L : Level.{u} K) : L.tower.Exact where
  liouville n := (L.iter n).net.liouville_of_connected (L.iter n).conn
  S n := (L.iter n).net.old
  hS n := (L.iter n).net.old_nonempty
  conn n := (L.iter (n + 1)).conn
  e n := (L.iter n).net.oldEquiv
  exact n x y := (L.iter n).net.subdiv_exact (L.iter n).conn (L.iter n).loop x y

end MathlibExt.Electrical
