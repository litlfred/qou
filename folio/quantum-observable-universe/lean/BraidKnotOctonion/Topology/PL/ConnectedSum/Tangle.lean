/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.ConnectedSum.Reverse
import Mathlib.LinearAlgebra.AffineSpace.AffineMap

set_option autoImplicit false

/-!
# Inserting a knotted piece on an edge

A connected sum replaces an edge of a link by a knotted arc. Here the arc is a family of directed
edges `(s i, t i)` from `p` to `q` that lies on one side of a plane through `p` and `q` and
touches the plane only there (`IsTangle`). It is put on the edge `(a, b)` of a host link with `p`
and `q` inside `[a, b]` (`Placed`), and the result has the edges of the host other than `(a, b)`,
the edges of the arc, and the two rests `(a, p)` and `(q, b)` of the edge (`insEdges`).

## What is a THEOREM here

* `IsTangle.edgeSystem_ins` : the result is an edge system when the arc misses the other edges of
  the host.
* `IsTangle.map` : an injective affine map carries such an arc to such an arc.
* `IsTangle.reverse`, `Placed.reverse` : so does reversing the direction.

Scalars: `ℝ`. The argument needs that every number between `γ` and `δ` is a convex combination of
the two, which is division: over `ℤ[1/2]` the number `1/2` is not in the segment from `0` to `3`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set AffineMap

variable {E : Type*} [AddCommGroup E] [Module ℝ E]

/-! ## Points of a line -/

lemma mem_segment_iff_lineMap {a b x : E} :
    x ∈ segment ℝ a b ↔ ∃ γ ∈ Icc (0 : ℝ) 1, lineMap a b γ = x := by
  rw [segment_eq_image_lineMap]; rfl

lemma mem_openSegment_iff_lineMap {a b x : E} :
    x ∈ openSegment ℝ a b ↔ ∃ γ ∈ Ioo (0 : ℝ) 1, lineMap a b γ = x := by
  rw [openSegment_eq_image_lineMap]; rfl

lemma lineMap_inj {a b : E} (hab : a ≠ b) {γ δ : ℝ} (h : lineMap a b γ = lineMap a b δ) :
    γ = δ :=
  AffineMap.lineMap_injective ℝ hab h

/-- A segment on a line. -/
lemma mem_segment_lineMap {a b x : E} {γ δ : ℝ} (h : γ ≤ δ) :
    x ∈ segment ℝ (lineMap a b γ) (lineMap a b δ) ↔ ∃ ε ∈ Icc γ δ, lineMap a b ε = x := by
  rw [← image_segment (𝕜 := ℝ) (lineMap a b : ℝ →ᵃ[ℝ] E), segment_eq_Icc h]; rfl

lemma left_lineMap {a b x : E} {δ : ℝ} (h : 0 ≤ δ) :
    x ∈ segment ℝ a (lineMap a b δ) ↔ ∃ ε ∈ Icc 0 δ, lineMap a b ε = x := by
  simpa using mem_segment_lineMap (a := a) (b := b) (x := x) h

lemma right_lineMap {a b x : E} {γ : ℝ} (h : γ ≤ 1) :
    x ∈ segment ℝ (lineMap a b γ) b ↔ ∃ ε ∈ Icc γ 1, lineMap a b ε = x := by
  simpa using mem_segment_lineMap (a := a) (b := b) (x := x) h

/-! ## Arcs on one side of a plane -/

variable {n : ℕ}

/-- **An arc from `p` to `q` on one side of a plane.** With the edge `(q, p)` it is an edge system,
and it touches the plane only in `p` and `q`. -/
structure IsTangle (s t : Fin n → E) (p q : E) : Prop where
  sys : EdgeSystem ℝ (fun o : Option (Fin n) => o.elim q s) (fun o => o.elim p t)
  plane : ∃ (φ : E →ₗ[ℝ] ℝ) (c : ℝ), φ p = c ∧ φ q = c ∧
    ∀ i, ∀ x ∈ segment ℝ (s i) (t i), φ x ≤ c ∧ (φ x = c → x = p ∨ x = q)

/-- `p` and `q` lie inside the edge `(a, b)`, in this order. -/
def Placed (a b p q : E) : Prop :=
  ∃ α β : ℝ, 0 < α ∧ α < β ∧ β < 1 ∧ p = lineMap a b α ∧ q = lineMap a b β

/-- **The edges with the arc inserted on `(a, b)`.** -/
def insEdges (N : Set (E × E)) (a b : E) (s t : Fin n → E) (p q : E) : Set (E × E) :=
  (N \ {(a, b)}) ∪ edgeSet s t ∪ {(a, p), (q, b)}

lemma Placed.reverse {a b p q : E} (h : Placed a b p q) : Placed b a q p := by
  obtain ⟨α, β, h0, h1, h2, rfl, rfl⟩ := h
  exact ⟨1 - β, 1 - α, by linarith, by linarith, by linarith,
    by rw [AffineMap.lineMap_apply_one_sub], by rw [AffineMap.lineMap_apply_one_sub]⟩

namespace IsTangle

variable {s t : Fin n → E} {p q : E}

lemma ne (h : IsTangle s t p q) : p ≠ q := (h.sys.ne none).symm

lemma start_mem (h : IsTangle s t p q) {i : Fin n} (hp : p ∈ segment ℝ (s i) (t i)) : p = s i := by
  rcases h.sys.meet (i := some i) (j := none) (by simp) hp (right_mem_segment ℝ q p) with h1 | h1
  · exact absurd h1.2 h.ne
  · exact h1.1

lemma end_mem (h : IsTangle s t p q) {i : Fin n} (hq : q ∈ segment ℝ (s i) (t i)) : q = t i := by
  rcases h.sys.meet (i := some i) (j := none) (by simp) hq (left_mem_segment ℝ q p) with h1 | h1
  · exact h1.1
  · exact absurd h1.2.symm h.ne

/-- Reversing the arc. -/
theorem reverse (h : IsTangle s t p q) : IsTangle t s q p where
  sys := h.sys.swap
  plane := by
    obtain ⟨φ, c, hp, hq, H⟩ := h.plane
    refine ⟨φ, c, hq, hp, fun i x hx => ?_⟩
    rw [segment_symm] at hx
    exact ⟨(H i x hx).1, fun e => ((H i x hx).2 e).symm⟩

/-- **The arc meets the line through `p` and `q` only in `p` and `q`.** -/
lemma line (h : IsTangle s t p q) {a b : E} (hP : Placed a b p q) {i : Fin n} {γ : ℝ}
    (hx : lineMap a b γ ∈ segment ℝ (s i) (t i)) : lineMap a b γ = p ∨ lineMap a b γ = q := by
  obtain ⟨φ, c, hp, hq, H⟩ := h.plane
  obtain ⟨α, β, -, h1, -, rfl, rfl⟩ := hP
  refine (H i _ hx).2 ?_
  rw [AffineMap.lineMap_apply_module'] at hp hq ⊢
  simp only [map_add, map_smul, smul_eq_mul] at hp hq ⊢
  have h0 : (β - α) * φ (b - a) = 0 := by linarith
  have h2 : φ (b - a) = 0 := by
    rcases mul_eq_zero.1 h0 with h | h
    · linarith
    · exact h
  rw [h2] at hp ⊢
  linarith

variable {J : Type*} [Finite J] {sh th : J → E} {a b : E}

/-- The starts of the edges with the arc inserted. -/
def insS (sh : J → E) (a : E) (s : Fin n → E) (q : E) : J ⊕ (Fin n ⊕ Bool) → E :=
  Sum.elim sh (Sum.elim s fun o => if o then a else q)

/-- The ends of the edges with the arc inserted. -/
def insT (th : J → E) (b : E) (t : Fin n → E) (p : E) : J ⊕ (Fin n ⊕ Bool) → E :=
  Sum.elim th (Sum.elim t fun o => if o then p else b)

/-- **The arc on the edge `(a, b)` of a host system that it meets nowhere else is a system.** -/
theorem edgeSystem_ins (h : IsTangle s t p q)
    (H : EdgeSystem ℝ (fun o : Option J => o.elim a sh) (fun o => o.elim b th))
    (hP : Placed a b p q)
    (hd : ∀ j i, Disjoint (segment ℝ (sh j) (th j)) (segment ℝ (s i) (t i))) :
    EdgeSystem ℝ (insS sh a s q) (insT th b t p) := by
  have hab : a ≠ b := H.ne none
  have hL : ∀ {i : Fin n} {γ : ℝ}, lineMap a b γ ∈ segment ℝ (s i) (t i) →
      lineMap a b γ = p ∨ lineMap a b γ = q := fun hx => h.line hP hx
  obtain ⟨α, β, h0, h1, h2, hp, hq⟩ := id hP
  have hne := h.ne
  have hap : ∀ x, x ∈ segment ℝ a p ↔ ∃ ε ∈ Icc 0 α, lineMap a b ε = x := fun x => by
    rw [hp, left_lineMap h0.le]
  have hqb : ∀ x, x ∈ segment ℝ q b ↔ ∃ ε ∈ Icc β 1, lineMap a b ε = x := fun x => by
    rw [hq, right_lineMap h2.le]
  have inab : ∀ {ε : ℝ}, 0 ≤ ε → ε ≤ 1 → lineMap a b ε ∈ segment ℝ a b := fun h h' =>
    mem_segment_iff_lineMap.2 ⟨_, ⟨h, h'⟩, rfl⟩
  have e0 : ∀ {ε : ℝ}, lineMap a b ε = a → ε = 0 := fun h =>
    lineMap_inj hab (h.trans (lineMap_apply_zero a b).symm)
  have e1 : ∀ {ε : ℝ}, lineMap a b ε = b → ε = 1 := fun h =>
    lineMap_inj hab (h.trans (lineMap_apply_one a b).symm)
  -- the meets, for each pair of kinds
  let R : J ⊕ (Fin n ⊕ Bool) → J ⊕ (Fin n ⊕ Bool) → Prop := fun i j =>
    ∀ x ∈ segment ℝ (insS sh a s q i) (insT th b t p i),
      x ∈ segment ℝ (insS sh a s q j) (insT th b t p j) →
      (x = insT th b t p i ∧ x = insS sh a s q j) ∨ (x = insS sh a s q i ∧ x = insT th b t p j)
  have Rs : ∀ {i j}, R i j → R j i := fun h x hx hx' => (h x hx' hx).symm.imp And.symm And.symm
  have r1 : ∀ j k, j ≠ k → R (.inl j) (.inl k) := fun j k hjk x hx hx' =>
    H.meet (i := some j) (j := some k) (by simpa using hjk) hx hx'
  have r2 : ∀ j i, R (.inl j) (.inr (.inl i)) := fun j i x hx hx' =>
    absurd hx' (Set.disjoint_left.1 (hd j i) hx)
  have r3 : ∀ j, R (.inl j) (.inr (.inr true)) := fun j x hx hx' => by
    obtain ⟨ε, hε, rfl⟩ := (hap x).1 hx'
    rcases H.meet (i := some j) (j := none) (by simp) hx (inab hε.1 (by linarith [hε.2])) with g | g
    · exact Or.inl g
    · linarith [e1 g.2, hε.2]
  have r4 : ∀ j, R (.inl j) (.inr (.inr false)) := fun j x hx hx' => by
    obtain ⟨ε, hε, rfl⟩ := (hqb x).1 hx'
    rcases H.meet (i := some j) (j := none) (by simp) hx (inab (by linarith [hε.1]) hε.2) with g | g
    · linarith [e0 g.2, hε.1]
    · exact Or.inr g
  have r5 : ∀ i k, i ≠ k → R (.inr (.inl i)) (.inr (.inl k)) := fun i k hik x hx hx' =>
    h.sys.meet (i := some i) (j := some k) (by simpa using hik) hx hx'
  have r6 : ∀ i, R (.inr (.inl i)) (.inr (.inr true)) := fun i x hx hx' => by
    obtain ⟨ε, hε, rfl⟩ := (hap x).1 hx'
    rcases hL hx with g | g
    · exact Or.inr ⟨g.trans (h.start_mem (g ▸ hx)), g⟩
    · have := lineMap_inj hab (g.trans hq); linarith [hε.2]
  have r7 : ∀ i, R (.inr (.inl i)) (.inr (.inr false)) := fun i x hx hx' => by
    obtain ⟨ε, hε, rfl⟩ := (hqb x).1 hx'
    rcases hL hx with g | g
    · have := lineMap_inj hab (g.trans hp); linarith [hε.1]
    · exact Or.inl ⟨g.trans (h.end_mem (g ▸ hx)), g⟩
  have r8 : R (.inr (.inr true)) (.inr (.inr false)) := fun x hx hx' => by
    obtain ⟨ε, hε, rfl⟩ := (hap x).1 hx
    obtain ⟨δ, hδ, e⟩ := (hqb _).1 hx'
    have := lineMap_inj hab e; linarith [hε.2, hδ.1]
  refine EdgeSystem.of_closed ?_ ?_ ?_ ?_
  · rintro (j | i | o)
    · exact H.ne (some j)
    · exact h.sys.ne (some i)
    · cases o
      · intro e
        have := e1 (hq.symm.trans e); linarith
      · intro e
        have := e0 (hp.symm.trans e.symm); linarith
  · rintro (j | i | o) (k | k | o') hjk
    · exact r1 j k (by simpa using hjk)
    · exact r2 j k
    · cases o'
      · exact r4 j
      · exact r3 j
    · exact Rs (r2 k i)
    · exact r5 i k (by simpa using hjk)
    · cases o'
      · exact r7 i
      · exact r6 i
    · cases o
      · exact Rs (r4 k)
      · exact Rs (r3 k)
    · cases o
      · exact Rs (r7 k)
      · exact Rs (r6 k)
    · cases o <;> cases o'
      · exact absurd rfl hjk
      · exact Rs r8
      · exact r8
      · exact absurd rfl hjk
  · have hosts : ∀ k : Option J, ∃ i, insS sh a s q i = (k.elim a sh) := by
      rintro (_ | k)
      · exact ⟨.inr (.inr true), rfl⟩
      · exact ⟨.inl k, rfl⟩
    have arcs : ∀ k : Option (Fin n), ∃ i, insS sh a s q i = (k.elim q s) := by
      rintro (_ | k)
      · exact ⟨.inr (.inr false), rfl⟩
      · exact ⟨.inr (.inl k), rfl⟩
    rintro (j | i | o)
    · obtain ⟨k, hk⟩ := H.ends (some j)
      obtain ⟨i, hi⟩ := hosts k
      exact ⟨i, hi.trans hk⟩
    · obtain ⟨k, hk⟩ := h.sys.ends (some i)
      obtain ⟨i, hi⟩ := arcs k
      exact ⟨i, hi.trans hk⟩
    · cases o
      · obtain ⟨k, hk⟩ := H.ends none
        obtain ⟨i, hi⟩ := hosts k
        exact ⟨i, hi.trans hk⟩
      · obtain ⟨k, hk⟩ := h.sys.ends none
        obtain ⟨i, hi⟩ := arcs k
        exact ⟨i, hi.trans hk⟩
  · have hosts : ∀ k : Option J, ∃ i, insT th b t p i = (k.elim b th) := by
      rintro (_ | k)
      · exact ⟨.inr (.inr false), rfl⟩
      · exact ⟨.inl k, rfl⟩
    have arcs : ∀ k : Option (Fin n), ∃ i, insT th b t p i = (k.elim p t) := by
      rintro (_ | k)
      · exact ⟨.inr (.inr true), rfl⟩
      · exact ⟨.inr (.inl k), rfl⟩
    rintro (j | i | o)
    · obtain ⟨k, hk⟩ := H.starts (some j)
      obtain ⟨i, hi⟩ := hosts k
      exact ⟨i, hi.trans hk⟩
    · obtain ⟨k, hk⟩ := h.sys.starts (some i)
      obtain ⟨i, hi⟩ := arcs k
      exact ⟨i, hi.trans hk⟩
    · cases o
      · obtain ⟨k, hk⟩ := h.sys.starts none
        obtain ⟨i, hi⟩ := arcs k
        exact ⟨i, hi.trans hk⟩
      · obtain ⟨k, hk⟩ := H.starts none
        obtain ⟨i, hi⟩ := hosts k
        exact ⟨i, hi.trans hk⟩

/-- The edges of the system with the arc inserted. -/
lemma edgeSet_ins : edgeSet (insS sh a s q) (insT th b t p) =
    edgeSet sh th ∪ edgeSet s t ∪ {(a, p), (q, b)} := by
  ext e
  constructor
  · rintro ⟨j | i | o, rfl⟩
    · exact Or.inl (Or.inl ⟨j, rfl⟩)
    · exact Or.inl (Or.inr ⟨i, rfl⟩)
    · cases o
      · exact Or.inr (Or.inr rfl)
      · exact Or.inr (Or.inl rfl)
  · rintro ((⟨j, rfl⟩ | ⟨i, rfl⟩) | rfl | rfl)
    · exact ⟨.inl j, rfl⟩
    · exact ⟨.inr (.inl i), rfl⟩
    · exact ⟨.inr (.inr true), rfl⟩
    · exact ⟨.inr (.inr false), rfl⟩

/-- **An injective affine map carries an arc on one side of a plane to such an arc.** The map
`g` takes the plane `φ = c` to the plane `ψ = d`, keeping its sides. -/
theorem map (h : IsTangle s t p q) (g : E →ᵃ[ℝ] E) (hg : Function.Injective g)
    (hpl : ∀ φ : E →ₗ[ℝ] ℝ, ∀ c, ∃ (ψ : E →ₗ[ℝ] ℝ) (d k : ℝ), 0 < k ∧
      ∀ x, ψ (g x) - d = k * (φ x - c)) :
    IsTangle (fun i => g (s i)) (fun i => g (t i)) (g p) (g q) where
  sys := by
    have e : ∀ (u : ℝ) (x y : E), g ((1 - u) • x + u • y) = (1 - u) • g x + u • g y := by
      intro u x y
      have h1 := g.apply_lineMap x y u
      rw [AffineMap.lineMap_apply_module, AffineMap.lineMap_apply_module] at h1
      exact h1
    have es : (fun o : Option (Fin n) => o.elim (g q) fun i => g (s i)) =
        fun o => g (o.elim q s) := by funext o; cases o <;> rfl
    have et : (fun o : Option (Fin n) => o.elim (g p) fun i => g (t i)) =
        fun o => g (o.elim p t) := by funext o; cases o <;> rfl
    rw [es, et]
    refine ⟨fun i j u v hu hv H => h.sys.inj i j u v hu hv (hg ?_), fun i => ?_, fun i => ?_⟩
    · rw [e, e]; exact H
    · obtain ⟨j, hj⟩ := h.sys.ends i
      exact ⟨j, congrArg g hj⟩
    · obtain ⟨j, hj⟩ := h.sys.starts i
      exact ⟨j, congrArg g hj⟩
  plane := by
    obtain ⟨φ, c, hp, hq, H⟩ := h.plane
    obtain ⟨ψ, d, k, hk, hψ⟩ := hpl φ c
    have z : ∀ x, ψ (g x) = d ↔ φ x = c := fun x => by
      have := hψ x
      constructor
      · intro hx
        have h0 : k * (φ x - c) = 0 := by linarith
        rcases mul_eq_zero.1 h0 with h | h <;> linarith
      · intro hx
        rw [hx, sub_self, mul_zero] at this
        linarith
    refine ⟨ψ, d, (z p).2 hp, (z q).2 hq, fun i x hx => ?_⟩
    rw [← image_segment (𝕜 := ℝ) g] at hx
    obtain ⟨y, hy, rfl⟩ := hx
    obtain ⟨h1, h2⟩ := H i y hy
    refine ⟨?_, fun e => ((h2 ((z y).1 e)).imp (congrArg g) (congrArg g))⟩
    have := hψ y
    nlinarith

end IsTangle

end QOU.MathlibExt.PL
