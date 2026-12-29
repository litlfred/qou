/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.ConnectedSum.Tangle
import QOU.Transcendental.BraidKnotOctonion.ConnectedSum.EdgeSystemFamily

set_option autoImplicit false

/-!
# Carrying a small knotted piece along a host link

`Carries M P N a b z`: up to Δ-equivalence, `M` is the host link with edges `N` and an arc of the
class `P` inserted on the edge `(a, b)`, as close to the point `z` of that edge as we like.

An `ArcClass` is a class of arcs that is closed under affine motions. Every link `M₁` gives the class
`ArcClass.closure M₁` of the arcs whose closure by a segment is Δ-equivalent to `M₁`, and
`Carries M M₁ N a b z` is about this class.

`Carries.transport` moves the arc by affine maps while the host moves too. Every point moves along
a line at constant speed (`Straight`), and `EdgeSystem.deltaEquiv_of_straight` compares the two
ends. Its archimedean step is `EdgeSystem.deltaEquiv_of_family`, behind the boundary.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set AffineMap Metric

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

section

variable {n : ℕ} {s t : Fin n → E} {p q : E}

lemma IsTangle.start_ball (h : IsTangle s t p q) {z : E} {ε : ℝ}
    (hb : ∀ i, segment ℝ (s i) (t i) ⊆ ball z ε) : p ∈ ball z ε := by
  obtain ⟨_ | i, hi⟩ := h.sys.ends none
  · exact absurd hi.symm h.ne
  · have : s i = p := hi
    exact this ▸ hb i (left_mem_segment ℝ _ _)

lemma IsTangle.end_ball (h : IsTangle s t p q) {z : E} {ε : ℝ}
    (hb : ∀ i, segment ℝ (s i) (t i) ⊆ ball z ε) : q ∈ ball z ε :=
  h.reverse.start_ball fun i => by rw [segment_symm]; exact hb i

/-- The edges of the closed arc are the edge set of its system. -/
lemma IsTangle.edgeSet_closed (s t : Fin n → E) (p q : E) :
    edgeSet (fun o : Option (Fin n) => o.elim q s) (fun o => o.elim p t) =
      insert (q, p) (edgeSet s t) := by
  ext e
  constructor
  · rintro ⟨_ | i, rfl⟩
    · exact Or.inl rfl
    · exact Or.inr ⟨i, rfl⟩
  · rintro (rfl | ⟨i, rfl⟩)
    · exact ⟨none, rfl⟩
    · exact ⟨some i, rfl⟩

end

/-- **A path that is a straight line run through at constant speed.** -/
def Straight (f : unitInterval → E) : Prop := ∃ a v : E, ∀ θ, f θ = a + θ.1 • v

lemma straight_const (a : E) : Straight fun _ => a := ⟨a, 0, fun _ => by simp⟩

/-- A straight path that misses a closed set stays away from it. -/
lemma Straight.exists_ball {f : unitInterval → E} (hf : Straight f) {Z : Set E} (hZ : IsClosed Z)
    (h : ∀ θ, f θ ∉ Z) : ∃ δ > 0, ∀ θ, Disjoint (ball (f θ) δ) Z := by
  obtain ⟨a, v, e⟩ := hf
  have hd : Disjoint (range f) Z := by
    rw [Set.disjoint_left]; rintro _ ⟨θ, rfl⟩; exact h θ
  obtain ⟨δ, hδ, hd⟩ := hd.exists_thickenings (isCompact_range (by rw [funext e]; fun_prop)) hZ
  exact ⟨δ, hδ, fun θ => (hd.mono_left (ball_subset_thickening (mem_range_self θ) δ)).mono_right
    (self_subset_thickening hδ Z)⟩

/-- A point outside a closed set has a ball outside it. -/
lemma exists_ball_point {z : E} {Z : Set E} (hZ : IsClosed Z) (h : z ∉ Z) :
    ∃ δ > 0, Disjoint (ball z δ) Z := by
  obtain ⟨δ, hδ, hd⟩ := (straight_const z).exists_ball hZ fun _ => h
  exact ⟨δ, hδ, hd 0⟩

/-- **The ends of a family of edge systems whose vertices move on straight lines are
Δ-equivalent.** -/
theorem EdgeSystem.deltaEquiv_of_straight {I : Type*} [Finite I] (s t : unitInterval → I → E)
    (hs : ∀ i, Straight fun x => s x i) (ht : ∀ i, Straight fun x => t x i)
    (h : ∀ x, EdgeSystem ℝ (s x) (t x)) {L L' : PolygonalLink ℝ E}
    (hL : L.dedges = edgeSet (s 0) (t 0)) (hL' : L'.dedges = edgeSet (s 1) (t 1)) :
    DeltaEquiv L L' :=
  EdgeSystem.deltaEquiv_of_family s t
    (fun i => by obtain ⟨a, v, e⟩ := hs i; rw [funext e]; fun_prop)
    (fun i => by obtain ⟨a, v, e⟩ := ht i; rw [funext e]; fun_prop) h hL hL'

lemma isClosed_segment (a b : E) : IsClosed (segment ℝ a b) := by
  rw [← convexHull_pair]
  exact ((finite_singleton b).insert a).isCompact_convexHull (𝕜 := ℝ) |>.isClosed

/-- **A class of arcs closed under affine motions**, in which every point moves along a line at
constant speed. -/
structure ArcClass (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] where
  /-- The arc with edges `(s i, t i)` from `p` to `q` belongs to the class. -/
  mem : ∀ {n : ℕ}, (Fin n → E) → (Fin n → E) → E → E → Prop
  /-- The class is closed under affine motions. -/
  move : ∀ {n : ℕ} {s t : Fin n → E} {p q : E} (g : unitInterval → E →ᵃ[ℝ] E),
    (∀ x, g 0 x = x) → (∀ x, Straight fun θ => g θ x) → (∀ θ, Function.Injective (g θ)) →
    (∀ θ, IsTangle (fun i => g θ (s i)) (fun i => g θ (t i)) (g θ p) (g θ q)) →
    mem s t p q → mem (fun i => g 1 (s i)) (fun i => g 1 (t i)) (g 1 p) (g 1 q)

/-- **The arcs whose closure by a segment is Δ-equivalent to `M₁`.** -/
def ArcClass.closure (M₁ : PolygonalLink ℝ E) : ArcClass E where
  mem s t p q := ∃ K₁, DeltaEquiv M₁ K₁ ∧ K₁.dedges = insert (q, p) (edgeSet s t)
  move := by
    rintro n s t p q g g0 cg - T ⟨K₁, hK₁, eK₁⟩
    obtain ⟨K₁', eK₁'⟩ := (T 1).sys.exists_link
    refine ⟨K₁', Relation.EqvGen.trans _ _ _ hK₁ ?_, ?_⟩
    · refine EdgeSystem.deltaEquiv_of_straight
        (fun θ => fun o : Option (Fin n) => o.elim (g θ q) fun i => g θ (s i))
        (fun θ => fun o : Option (Fin n) => o.elim (g θ p) fun i => g θ (t i)) ?_ ?_
        (fun θ => (T θ).sys) ?_ eK₁'
      · rintro (_ | i)
        · exact cg q
        · exact cg (s i)
      · rintro (_ | i)
        · exact cg p
        · exact cg (t i)
      · rw [eK₁, IsTangle.edgeSet_closed]
        simp only [g0]
    · rw [eK₁', IsTangle.edgeSet_closed]

instance : Coe (PolygonalLink ℝ E) (ArcClass E) := ⟨ArcClass.closure⟩

/-- **The reversed arcs.** -/
def ArcClass.reverse (P : ArcClass E) : ArcClass E where
  mem s t p q := P.mem t s q p
  move g g0 cg hg T h := P.move g g0 cg hg (fun θ => (T θ).reverse) h

/-- **`M` is the host `N` with an arc of the class `P` inserted at `z` on the edge `(a, b)`, as small
as we like.** -/
def Carries (M : PolygonalLink ℝ E) (P : ArcClass E) (N : Set (E × E)) (a b z : E) : Prop :=
  ∀ ε > 0, ∃ (n : ℕ) (s t : Fin n → E) (p q : E) (K : PolygonalLink ℝ E),
    IsTangle s t p q ∧ Placed a b p q ∧ (∀ i, segment ℝ (s i) (t i) ⊆ ball z ε) ∧
    DeltaEquiv M K ∧ K.dedges = insEdges N a b s t p q ∧ P.mem s t p q

/-- **The arc moves with the host.** The maps `g θ` start at the identity, keep the arc on its edge,
and keep a ball around `z` inside a ball around `zz θ`, which stays away from the rest of the
host. -/
theorem Carries.transport {M : PolygonalLink ℝ E} {M₁ : ArcClass E} {N N' : Set (E × E)} {z : E}
    {J : Type*} [Finite J] {a b zz : unitInterval → E} {sh th : unitInterval → J → E}
    (h : Carries M M₁ N (a 0) (b 0) z)
    (hN : N \ {(a 0, b 0)} = edgeSet (sh 0) (th 0)) (hN' : N' \ {(a 1, b 1)} = edgeSet (sh 1) (th 1))
    (ca : Straight a) (cb : Straight b) (cs : ∀ j, Straight fun θ => sh θ j)
    (ct : ∀ j, Straight fun θ => th θ j)
    (H : ∀ θ, EdgeSystem ℝ (fun o : Option J => o.elim (a θ) (sh θ)) (fun o => o.elim (b θ) (th θ)))
    (g : unitInterval → E →ᵃ[ℝ] E) (g0 : ∀ x, g 0 x = x) (cg : ∀ x, Straight fun θ => g θ x)
    (hg : ∀ θ, Function.Injective (g θ))
    (hpl : ∀ θ, ∀ φ : E →ₗ[ℝ] ℝ, ∀ c, ∃ (ψ : E →ₗ[ℝ] ℝ) (d k : ℝ), 0 < k ∧
      ∀ x, ψ (g θ x) - d = k * (φ x - c))
    {ε₀ C δ : ℝ} (hε₀ : 0 < ε₀) (hC : 0 < C) (hδ : 0 < δ)
    (hP : ∀ θ p q, p ∈ ball z ε₀ → q ∈ ball z ε₀ → Placed (a 0) (b 0) p q →
      Placed (a θ) (b θ) (g θ p) (g θ q))
    (hball : ∀ θ, ∀ ε, ∀ x ∈ ball z ε, g θ x ∈ ball (zz θ) (C * ε))
    (hdis : ∀ θ j, Disjoint (ball (zz θ) δ) (segment ℝ (sh θ j) (th θ j))) :
    Carries M M₁ N' (a 1) (b 1) (zz 1) := by
  intro ε hε
  set η := min ε₀ (min (δ / C) (ε / C))
  have hη : 0 < η := lt_min hε₀ (lt_min (div_pos hδ hC) (div_pos hε hC))
  have h1 : η ≤ ε₀ := min_le_left _ _
  have h2 : C * η ≤ δ := by
    have : η ≤ δ / C := (min_le_right _ _).trans (min_le_left _ _)
    rw [le_div_iff₀ hC] at this; linarith
  have h3 : C * η ≤ ε := by
    have : η ≤ ε / C := (min_le_right _ _).trans (min_le_right _ _)
    rw [le_div_iff₀ hC] at this; linarith
  obtain ⟨n, s, t, p, q, K, hT, hpq, hb, hK, eK, hK₁⟩ := h η hη
  have T : ∀ θ, IsTangle (fun i => g θ (s i)) (fun i => g θ (t i)) (g θ p) (g θ q) :=
    fun θ => hT.map (g θ) (hg θ) (hpl θ)
  have seg : ∀ θ i, segment ℝ (g θ (s i)) (g θ (t i)) ⊆ ball (zz θ) (C * η) := by
    intro θ i x hx
    rw [← image_segment (𝕜 := ℝ) (g θ)] at hx
    obtain ⟨y, hy, rfl⟩ := hx
    exact hball θ η y (hb i hy)
  have P : ∀ θ, Placed (a θ) (b θ) (g θ p) (g θ q) := fun θ =>
    hP θ p q (ball_subset_ball h1 (hT.start_ball hb)) (ball_subset_ball h1 (hT.end_ball hb)) hpq
  have S : ∀ θ, EdgeSystem ℝ (IsTangle.insS (sh θ) (a θ) (fun i => g θ (s i)) (g θ q))
      (IsTangle.insT (th θ) (b θ) (fun i => g θ (t i)) (g θ p)) := fun θ =>
    (T θ).edgeSystem_ins (H θ) (P θ) fun j i =>
      ((hdis θ j).mono_left ((seg θ i).trans (ball_subset_ball h2))).symm
  obtain ⟨K', eK'⟩ := (S 1).exists_link
  refine ⟨n, _, _, _, _, K', T 1, P 1, fun i => (seg 1 i).trans (ball_subset_ball h3),
    Relation.EqvGen.trans _ _ _ hK ?_, ?_, M₁.move g g0 cg hg T hK₁⟩
  · refine EdgeSystem.deltaEquiv_of_straight
      (fun θ => IsTangle.insS (sh θ) (a θ) (fun i => g θ (s i)) (g θ q))
      (fun θ => IsTangle.insT (th θ) (b θ) (fun i => g θ (t i)) (g θ p)) ?_ ?_ S ?_ eK'
    · rintro (j | i | o)
      · exact cs j
      · exact cg (s i)
      · cases o
        · exact cg q
        · exact ca
    · rintro (j | i | o)
      · exact ct j
      · exact cg (t i)
      · cases o
        · exact cb
        · exact cg p
    · rw [eK, IsTangle.edgeSet_ins, insEdges, hN]
      simp only [g0]
  · rw [eK', IsTangle.edgeSet_ins, insEdges, hN']

end QOU.MathlibExt.PL
