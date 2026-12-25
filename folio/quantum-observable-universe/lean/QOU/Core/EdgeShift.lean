/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.IdealGluingFree

/-!
# QOU.Core.EdgeShift — shifts of the edges that every face pairing respects

Let a gluing of tetrahedra give, for each face `(i, k)` and vertex `m` of this face, a number `a i k m`,
which changes sign when the face is crossed the other way. (For ideal tetrahedra, it is the logarithm of
the factor by which the face pairing scales the vertex vector.) If the sum of `a m - a u` is zero round
each edge `{m, u}`, then the edges have shifts `s i m u = - s i u m` that a face pairing changes by a
fixed positive multiple of `a m - a u` (`exists_edgeShift`).

**Why.** The function `m ↦ ∑ j < m, f (T^j x)` of partial sums along a cycle is a solution up to its
starting point, and its sum over the cycle does not depend on the starting point. The two directions round the
edge, and the two ends of the edge, are treated alike by adding over both.

Everything holds over any additive commutative group.

-- Ref: [thurston1978] Ch. 4 (incomplete structures from the edge equations)
-/

set_option autoImplicit false

namespace QOU.Core.EdgeShift

open Finset QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingFree

variable {A : Type*} [AddCommGroup A]

/-- Partial sums along an orbit. -/
def orbitSum {X : Type*} (T : X → X) (f : X → A) (m : ℕ) (x : X) : A := ∑ j ∈ range m, f (T^[j] x)

/-- **The averaged potential of a function with zero sum along a cycle.** -/
theorem sum_orbitSum_next {X : Type*} (T : X → X) (f : X → A) {N : ℕ} {x : X}
    (h : orbitSum T f N x = 0) :
    -∑ m ∈ range N, orbitSum T f m (T x) = -∑ m ∈ range N, orbitSum T f m x + N • f x := by
  have h1 : ∀ m, orbitSum T f m (T x) = orbitSum T f (m + 1) x - f x := fun m => by
    rw [orbitSum, orbitSum, sum_range_succ', Function.iterate_zero_apply, add_sub_cancel_right]
    rfl
  have h2 : ∑ m ∈ range N, orbitSum T f (m + 1) x = ∑ m ∈ range N, orbitSum T f m x := by
    have h3 := sum_range_succ (fun m => orbitSum T f m x) N
    rw [sum_range_succ', h, add_zero] at h3
    rw [← h3, orbitSum, range_zero, sum_empty, add_zero]
  simp only [h1, sum_sub_distrib, sum_const, card_range, h2]
  abel

variable {n : ℕ} (G : Gluing n)

/-- A flag with the two ends of its edge. -/
abbrev EndFlag (n : ℕ) := Fin n × Fin 4 × Fin 4 × Fin 4 × Fin 4

/-- One step round an edge, with the two ends of the edge. -/
def nextEnd (x : EndFlag n) : EndFlag n :=
  ((G.partner x.1 x.2.1).1, G.perm x.1 x.2.1 x.2.2.1, G.perm x.1 x.2.1 x.2.1,
    G.perm x.1 x.2.1 x.2.2.2.1, G.perm x.1 x.2.1 x.2.2.2.2)

/-- The four labels of a flag with ends are the four vertices. -/
def Proper (x : EndFlag n) : Prop := [x.2.1, x.2.2.1, x.2.2.2.1, x.2.2.2.2].Nodup

variable {G}

theorem nextEnd_injective (h : G.WellFormed) : Function.Injective (nextEnd G) := by
  rintro ⟨i, k, l, m, u⟩ ⟨i', k', l', m', u'⟩ e
  simp only [nextEnd, Prod.mk.injEq] at e
  obtain ⟨e1, e2, e3, e4, e5⟩ := e
  have e0 := G.next_injective h (a₁ := (i, k, l)) (a₂ := (i', k', l'))
    (Prod.ext e1 (Prod.ext e2 e3))
  simp only [Prod.mk.injEq] at e0
  obtain ⟨rfl, rfl, rfl⟩ := e0
  rw [perm_injective h i k e4, perm_injective h i k e5]

theorem proper_nextEnd (h : G.WellFormed) {x : EndFlag n} (hx : Proper x) : Proper (nextEnd G x) := by
  have h1 := (hx.map (perm_injective h x.1 x.2.1)).perm (List.Perm.swap _ _ _)
  exact h1

theorem exists_iterate_eq_id (h : G.WellFormed) : ∃ N, 0 < N ∧ ∀ x, (nextEnd G)^[N] x = x := by
  let e : Equiv.Perm (EndFlag n) :=
    Equiv.ofBijective _ (Finite.injective_iff_bijective.1 (nextEnd_injective h))
  refine ⟨orderOf e, orderOf_pos e, fun x => ?_⟩
  have h1 : (e ^ orderOf e) x = x := by rw [pow_orderOf_eq_one]; rfl
  rwa [Equiv.Perm.coe_pow] at h1

theorem sum_proper_const (m u : Fin 4) (hmu : m ≠ u) (c : A) :
    (∑ k, ∑ l, if [k, l, m, u].Nodup then c else 0) = 2 • c := by
  have h : ∀ m u : Fin 4, m ≠ u →
      (univ.filter fun p : Fin 4 × Fin 4 => [p.1, p.2, m, u].Nodup).card = 2 := by decide
  rw [← Fintype.sum_prod_type' (f := fun k l : Fin 4 => if [k, l, m, u].Nodup then c else 0),
    ← sum_filter, sum_const, h m u hmu]

/-- **Shifts of the edges.** -/
theorem exists_edgeShift (h : G.WellFormed) (a : Fin n → Fin 4 → Fin 4 → A)
    (ha : ∀ i k m, m ≠ k → a (G.partner i k).1 (G.perm i k k) (G.perm i k m) = -a i k m)
    (h0 : ∀ (x : EndFlag n) (N : ℕ), Proper x → (nextEnd G)^[N] x = x →
      orbitSum (nextEnd G) (fun y => a y.1 y.2.1 y.2.2.2.1 - a y.1 y.2.1 y.2.2.2.2) N x = 0) :
    ∃ (M : ℕ) (s : Fin n → Fin 4 → Fin 4 → A), 0 < M ∧ (∀ i m u, s i u m = -s i m u) ∧
      ∀ i k m u, m ≠ k → u ≠ k →
        s (G.partner i k).1 (G.perm i k m) (G.perm i k u) = s i m u + M • (a i k m - a i k u) := by
  obtain ⟨N, hN, hid⟩ := exists_iterate_eq_id h
  let f : EndFlag n → A := fun y => a y.1 y.2.1 y.2.2.2.1 - a y.1 y.2.1 y.2.2.2.2
  let U : EndFlag n → A := fun x => -∑ m ∈ range N, orbitSum (nextEnd G) f m x
  have hU : ∀ x, Proper x → U (nextEnd G x) = U x + N • f x := fun x hx =>
    sum_orbitSum_next _ _ (h0 x N hx (hid x))
  let t : Fin n → Fin 4 → Fin 4 → A := fun i m u =>
    ∑ k, ∑ l, if [k, l, m, u].Nodup then U (i, k, l, m, u) else 0
  -- one step changes each term by the same amount
  have hstep : ∀ i k k' l' m u, m ≠ k → u ≠ k → [k', l', m, u].Nodup →
      U ((G.partner i k).1, G.perm i k k', G.perm i k l', G.perm i k m, G.perm i k u) =
        U (i, l', k', m, u) + N • (a i k m - a i k u) := by
    intro i k k' l' m u hm hu hnd
    have hc : ∀ k k' l' m u : Fin 4, m ≠ k → u ≠ k → [k', l', m, u].Nodup → k' = k ∨ l' = k := by decide
    rcases hc k k' l' m u hm hu hnd with rfl | rfl
    · -- the reverse direction: cross back
      have hz : Proper ((G.partner i k').1, G.perm i k' k', G.perm i k' l', G.perm i k' m, G.perm i k' u) :=
        hnd.map (perm_injective h i k')
      have h1 := hU _ hz
      have h2 : nextEnd G ((G.partner i k').1, G.perm i k' k', G.perm i k' l', G.perm i k' m,
          G.perm i k' u) = (i, l', k', m, u) := by
        have h3 : ∀ m, G.perm (G.partner i k').1 (G.perm i k' k') (G.perm i k' m) = m := by
          rw [h.2.2.1 i k']; exact h.2.2.2.1 i k'
        have h4 : G.partner (G.partner i k').1 (G.perm i k' k') = (i, k') := by
          rw [h.2.2.1 i k']; exact h.2.1 i k'
        simp only [nextEnd, h3, h4]
      rw [h2] at h1
      rw [h1]
      simp only [f, ha i k' m hm, ha i k' u hu]
      rw [add_assoc, ← smul_add]
      simp
    · have h1 := hU (i, l', k', m, u) (hnd.perm (List.Perm.swap _ _ _))
      exact h1
  have ht : ∀ i k m u, m ≠ k → u ≠ k → m ≠ u →
      t (G.partner i k).1 (G.perm i k m) (G.perm i k u) = t i m u + (2 * N) • (a i k m - a i k u) := by
    intro i k m u hm hu hmu
    have hb : Function.Bijective (G.perm i k) := Finite.injective_iff_bijective.1 (perm_injective h i k)
    have e1 : t (G.partner i k).1 (G.perm i k m) (G.perm i k u) = ∑ k', ∑ l',
        if [k', l', m, u].Nodup then U (i, l', k', m, u) + N • (a i k m - a i k u) else 0 := by
      refine (Function.Bijective.sum_comp hb _).symm.trans (sum_congr rfl fun k' _ => ?_)
      refine (Function.Bijective.sum_comp hb _).symm.trans (sum_congr rfl fun l' _ => ?_)
      have e : [G.perm i k k', G.perm i k l', G.perm i k m, G.perm i k u].Nodup ↔ [k', l', m, u].Nodup :=
        List.nodup_map_iff (l := [k', l', m, u]) hb.1
      by_cases hnd : [k', l', m, u].Nodup
      · rw [if_pos (e.2 hnd), if_pos hnd, hstep i k k' l' m u hm hu hnd]
      · rw [if_neg fun h' => hnd (e.1 h'), if_neg hnd]
    have e2 : ∀ k' l', (if [k', l', m, u].Nodup then U (i, l', k', m, u) + N • (a i k m - a i k u) else 0) =
        (if [l', k', m, u].Nodup then U (i, l', k', m, u) else 0) +
          if [k', l', m, u].Nodup then N • (a i k m - a i k u) else 0 := by
      intro k' l'
      have e : [k', l', m, u].Nodup ↔ [l', k', m, u].Nodup := (List.Perm.swap _ _ _).nodup_iff
      by_cases hnd : [k', l', m, u].Nodup
      · rw [if_pos hnd, if_pos (e.1 hnd), if_pos hnd]
      · rw [if_neg hnd, if_neg fun h' => hnd (e.2 h'), if_neg hnd, add_zero]
    rw [e1]
    simp only [e2, sum_add_distrib]
    rw [sum_proper_const m u hmu, sum_comm, mul_smul]
  refine ⟨4 * N, fun i m u => t i m u - t i u m, by omega, fun i m u => (neg_sub _ _).symm,
    fun i k m u hm hu => ?_⟩
  by_cases hmu : m = u
  · subst hmu; simp
  · simp only []
    rw [ht i k m u hm hu hmu, ht i k u m hu hm (Ne.symm hmu)]
    have : (4 * N) = 2 * N + 2 * N := by ring
    rw [this, add_smul, ← neg_sub (a i k m) (a i k u), smul_neg]
    abel

end QOU.Core.EdgeShift
