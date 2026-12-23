/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.Reduce

set_option autoImplicit false

/-!
# A small change of the vertices of a closed braid

Let the vertices of a closed braid move a little. The new polygons again form a closed braid, and it
is joined to the old one by isotopy steps through closed braids
(`PolygonalLink.IsBraided.exists_nhd`).

The vertices are moved one at a time. To move `v` to `w`, first insert `w` on the edge that leaves
`v`, then remove `v`. Both Δ-moves have only positively turning edges when `w` lies ahead of `v`, that
is, when the edge `(v, w)` turns positively. The triangles are swept by edges of closed braids in the
same neighbourhood, so they avoid all edges except the two at `v`, and for these two a plane through
the three vertices `u, v, x` separates, when `w` is not in it. Any two positions near a vertex have
such a point `w` in common: a point a little ahead of both, outside finitely many planes.

## What is a DEFINITION here

* `GoodEquiv L L'` : `L` and `L'` are closed braids joined by isotopy steps through closed braids.

## What is a THEOREM here

* `eventually_plane` : the curve `v + (t, t², t³)` leaves every plane at once.
* `Sys.eventually` : being an edge system with positive turns is an open condition on the vertices.
* `good_move_generic`, `good_move` : moving one vertex.
* `PolygonalLink.IsBraided.exists_nhd` : moving all of them.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink Topology

variable {L L' : PolygonalLink ℝ (Fin 3 → ℝ)} {a b u v w x z : Fin 3 → ℝ}

/-- `L` and `L'` are closed braids joined by isotopy steps through closed braids. -/
def GoodEquiv (L L' : PolygonalLink ℝ (Fin 3 → ℝ)) : Prop :=
  ∃ (h : L.IsBraided) (h' : L'.IsBraided),
    Relation.EqvGen (fun B B' : ClosedBraidLink => GoodStep B.1 B'.1) ⟨L, h⟩ ⟨L', h'⟩

lemma GoodEquiv.symm : GoodEquiv L L' → GoodEquiv L' L := fun ⟨h, h', e⟩ =>
  ⟨h', h, Relation.EqvGen.symm _ _ e⟩

lemma GoodEquiv.trans {L'' : PolygonalLink ℝ (Fin 3 → ℝ)} :
    GoodEquiv L L' → GoodEquiv L' L'' → GoodEquiv L L'' := fun ⟨h, _, e⟩ ⟨_, h'', e'⟩ =>
  ⟨h, h'', Relation.EqvGen.trans _ _ _ e e'⟩

lemma GoodEquiv.step (h : L.IsBraided) (h' : L'.IsBraided) (e : GoodStep L L') : GoodEquiv L L' :=
  ⟨h, h', Relation.EqvGen.rel _ _ e⟩

lemma GoodEquiv.mk : GoodEquiv L L' → Mk L L' := fun ⟨h, h', e⟩ =>
  ⟨h, h', e.mono fun _ _ => Or.inl⟩

/-! ## Generic points -/

/-- A polynomial that is not zero has no zero in some interval `(0, ε)`. -/
lemma eventually_poly {P : Polynomial ℝ} (hP : P ≠ 0) : ∀ᶠ t in 𝓝[>] (0 : ℝ), P.eval t ≠ 0 := by
  have hf : ({t | P.IsRoot t} \ {0}).Finite := (Polynomial.finite_setOf_isRoot hP).diff
  have h0 : ({t | P.IsRoot t} \ {0})ᶜ ∈ 𝓝 (0 : ℝ) := hf.isClosed.isOpen_compl.mem_nhds (by simp)
  filter_upwards [nhdsWithin_le_nhds h0, self_mem_nhdsWithin] with t h1 h2 h3
  exact h1 ⟨h3, ne_of_gt h2⟩

/-- The point `v + (t, t², t³)`. -/
def curve (v : Fin 3 → ℝ) (t : ℝ) : Fin 3 → ℝ := ![v 0 + t, v 1 + t ^ 2, v 2 + t ^ 3]

lemma continuous_curve (v : Fin 3 → ℝ) : Continuous (curve v) := by
  refine continuous_pi fun i => ?_
  fin_cases i <;> simp only [curve] <;> simp <;> fun_prop

lemma curve_zero (v : Fin 3 → ℝ) : curve v 0 = v := by
  funext i; fin_cases i <;> simp [curve]

/-- **The curve leaves every plane at once.** -/
theorem eventually_plane (v : Fin 3 → ℝ) (c₀ c₁ c₂ d : ℝ) (h : c₀ ≠ 0 ∨ c₁ ≠ 0 ∨ c₂ ≠ 0) :
    ∀ᶠ t in 𝓝[>] (0 : ℝ),
      c₀ * curve v t 0 + c₁ * curve v t 1 + c₂ * curve v t 2 + d ≠ 0 := by
  set P : Polynomial ℝ := Polynomial.C (c₀ * v 0 + c₁ * v 1 + c₂ * v 2 + d) +
    Polynomial.C c₀ * Polynomial.X + Polynomial.C c₁ * Polynomial.X ^ 2 +
    Polynomial.C c₂ * Polynomial.X ^ 3 with hP
  have h1 : P.coeff 1 = c₀ := by simp [hP, Polynomial.coeff_C]
  have h2 : P.coeff 2 = c₁ := by simp [hP]
  have h3 : P.coeff 3 = c₂ := by simp [hP]
  have h0 : P ≠ 0 := by
    intro e
    rw [e] at h1 h2 h3
    simp only [Polynomial.coeff_zero] at h1 h2 h3
    rcases h with h | h | h
    · exact h h1.symm
    · exact h h2.symm
    · exact h h3.symm
  filter_upwards [eventually_poly h0] with t ht e
  refine ht ?_
  rw [← e]
  simp [hP, curve]; ring

/-- Three points of space lie in a plane. -/
lemma exists_plane (u v x : Fin 3 → ℝ) : ∃ c₀ c₁ c₂ d : ℝ, (c₀ ≠ 0 ∨ c₁ ≠ 0 ∨ c₂ ≠ 0) ∧
    c₀ * u 0 + c₁ * u 1 + c₂ * u 2 + d = 0 ∧ c₀ * v 0 + c₁ * v 1 + c₂ * v 2 + d = 0 ∧
    c₀ * x 0 + c₁ * x 1 + c₂ * x 2 + d = 0 := by
  -- the normal is the vector product, or, when it is zero, any vector normal to one side
  have side : ∀ p q : Fin 3 → ℝ, ∃ c₀ c₁ c₂ : ℝ, (c₀ ≠ 0 ∨ c₁ ≠ 0 ∨ c₂ ≠ 0) ∧
      c₀ * p 0 + c₁ * p 1 + c₂ * p 2 = 0 ∧ c₀ * q 0 + c₁ * q 1 + c₂ * q 2 = 0 := by
    intro p q
    by_cases h : p 1 * q 2 - p 2 * q 1 ≠ 0 ∨ p 2 * q 0 - p 0 * q 2 ≠ 0 ∨ p 0 * q 1 - p 1 * q 0 ≠ 0
    · exact ⟨_, _, _, h, by ring, by ring⟩
    · push_neg at h
      obtain ⟨h0, h1, h2⟩ := h
      have one : ∀ p q : Fin 3 → ℝ, p 1 * q 2 - p 2 * q 1 = 0 → p 2 * q 0 - p 0 * q 2 = 0 →
          p 0 * q 1 - p 1 * q 0 = 0 → (p 0 ≠ 0 ∨ p 1 ≠ 0 ∨ p 2 ≠ 0) →
          ∃ c₀ c₁ c₂ : ℝ, (c₀ ≠ 0 ∨ c₁ ≠ 0 ∨ c₂ ≠ 0) ∧
          c₀ * p 0 + c₁ * p 1 + c₂ * p 2 = 0 ∧ c₀ * q 0 + c₁ * q 1 + c₂ * q 2 = 0 := by
        intro p q h0 h1 h2 h
        by_cases h3 : p 0 = 0
        · by_cases h4 : p 1 = 0
          · have h5 : p 2 ≠ 0 := by tauto
            refine ⟨1, 0, 0, Or.inl one_ne_zero, by rw [h3]; ring, ?_⟩
            rw [h3, zero_mul, sub_zero] at h1
            rw [(mul_eq_zero.1 h1).resolve_left h5]; ring
          · exact ⟨p 1, -p 0, 0, Or.inl h4, by ring, by linarith⟩
        · exact ⟨p 1, -p 0, 0, Or.inr (Or.inl (neg_ne_zero.2 h3)), by ring, by linarith⟩
      by_cases hp : p 0 ≠ 0 ∨ p 1 ≠ 0 ∨ p 2 ≠ 0
      · exact one p q h0 h1 h2 hp
      · push_neg at hp
        by_cases hq : q 0 ≠ 0 ∨ q 1 ≠ 0 ∨ q 2 ≠ 0
        · obtain ⟨c₀, c₁, c₂, h3, h4, h5⟩ := one q p (by linarith) (by linarith) (by linarith) hq
          exact ⟨c₀, c₁, c₂, h3, h5, h4⟩
        · push_neg at hq
          exact ⟨1, 0, 0, Or.inl one_ne_zero, by rw [hp.1, hp.2.1, hp.2.2]; ring,
            by rw [hq.1, hq.2.1, hq.2.2]; ring⟩
  obtain ⟨c₀, c₁, c₂, h, h1, h2⟩ := side (u - v) (x - v)
  simp only [Pi.sub_apply] at h1 h2
  exact ⟨c₀, c₁, c₂, -(c₀ * v 0 + c₁ * v 1 + c₂ * v 2), h, by linarith, by ring, by linarith⟩

/-! ## Edge systems with a fixed successor -/

section

variable {I : Type*} [Finite I] {σ : Equiv.Perm I} {V W : I → Fin 3 → ℝ}

/-- The edges `(V i, V (σ i))` are an edge system. -/
def Sys (σ : Equiv.Perm I) (V : I → Fin 3 → ℝ) : Prop := EdgeSystem V (V ∘ σ)

omit [Finite I] in
lemma Sys.ne (h : Sys σ V) (i : I) : V i ≠ V (σ i) := EdgeSystem.ne h i

/-- Two consecutive edges meet only in the common vertex. -/
lemma Sys.corner (h : Sys σ V) {i j : I} (hij : i ≠ j) (e : V (σ i) = V j) {z : Fin 3 → ℝ}
    (h1 : z ∈ segment ℝ (V i) (V (σ i))) (h2 : z ∈ segment ℝ (V j) (V (σ j))) : z = V j := by
  rcases EdgeSystem.meet h hij h1 h2 with h3 | ⟨h3, h4⟩
  · exact h3.2
  · -- otherwise the two edges have the same ends, and share their midpoint
    exfalso
    have h5 : V i = V (σ j) := h3.symm.trans h4
    have hm : (1 / 2 : ℝ) • V i + (1 / 2 : ℝ) • V (σ i) ∈ segment ℝ (V i) (V (σ i)) :=
      ⟨1 / 2, 1 / 2, by norm_num, by norm_num, by norm_num, rfl⟩
    have hm' : (1 / 2 : ℝ) • V i + (1 / 2 : ℝ) • V (σ i) ∈ segment ℝ (V j) (V (σ j)) :=
      ⟨1 / 2, 1 / 2, by norm_num, by norm_num, by norm_num, by rw [e, h5, add_comm]⟩
    have h6 : V i = V (σ i) := by
      rcases EdgeSystem.meet h hij hm hm' with ⟨h6, -⟩ | ⟨h6, -⟩
      · simp only [Function.comp_apply] at h6
        have : (1 / 2 : ℝ) • (V i - V (σ i)) = 0 := by rw [← sub_eq_zero.2 h6]; module
        exact sub_eq_zero.1 ((smul_eq_zero.1 this).resolve_left (by norm_num))
      · have : (1 / 2 : ℝ) • (V (σ i) - V i) = 0 := by rw [← sub_eq_zero.2 h6]; module
        exact (sub_eq_zero.1 ((smul_eq_zero.1 this).resolve_left (by norm_num))).symm
    exact h.ne i h6

omit [Finite I] in
lemma Sys.succ_ne (h : Sys σ V) (i : I) : i ≠ σ i := fun e => h.ne i (congrArg V e)

/-- The direction of an edge is never opposite to the direction of the next one. -/
lemma Sys.direction (h : Sys σ V) (i : I) :
    (0 : Fin 3 → ℝ) ∉ segment ℝ (V i - V (σ i)) (V (σ i) - V (σ (σ i))) := by
  rintro ⟨α, β, h0, h1, h2, h3⟩
  have hz : V (σ i) + α • (V i - V (σ i)) = V (σ i) := by
    refine h.corner (h.succ_ne i) rfl ⟨α, β, h0, h1, h2, ?_⟩ ⟨α, β, h0, h1, h2, ?_⟩
    · obtain rfl : β = 1 - α := by linarith
      module
    · have : V (σ i) + α • (V i - V (σ i)) = V (σ i) - β • (V (σ i) - V (σ (σ i))) := by
        rw [← sub_eq_zero, ← h3]; module
      rw [this]
      obtain rfl : α = 1 - β := by linarith
      module
  have e1 : α • (V i - V (σ i)) = 0 := by simpa using hz
  have e2 : β • (V (σ i) - V (σ (σ i))) = 0 := by rw [e1, zero_add] at h3; exact h3
  have e3 : α = 0 := (smul_eq_zero.1 e1).resolve_right (sub_ne_zero.2 (h.ne i))
  have e4 : β = 0 := (smul_eq_zero.1 e2).resolve_right (sub_ne_zero.2 (h.ne (σ i)))
  linarith

omit [Finite I] in
/-- An edge system from the directions and the pairs of edges that are not consecutive. -/
lemma Sys.of_direction
    (h : ∀ i, (0 : Fin 3 → ℝ) ∉ segment ℝ (V i - V (σ i)) (V (σ i) - V (σ (σ i))))
    (h' : ∀ i j, i ≠ j → σ i ≠ j → σ j ≠ i →
      Disjoint (segment ℝ (V i) (V (σ i))) (segment ℝ (V j) (V (σ j)))) : Sys σ V := by
  have cor : ∀ i, ∀ z ∈ segment ℝ (V i) (V (σ i)), z ∈ segment ℝ (V (σ i)) (V (σ (σ i))) →
      z = V (σ i) := by
    rintro i z ⟨α, β, h0, h1, h2, rfl⟩ ⟨γ, δ, g0, g1, g2, g3⟩
    by_contra hne
    have hα : 0 < α := lt_of_le_of_ne h0 (by
      rintro rfl; apply hne; rw [zero_add] at h2; rw [h2]; simp)
    refine h i ⟨α / (α + δ), δ / (α + δ), by positivity, by positivity, by
      rw [← add_div, div_self (by positivity)], ?_⟩
    have : (α / (α + δ)) • (V i - V (σ i)) + (δ / (α + δ)) • (V (σ i) - V (σ (σ i))) =
        (1 / (α + δ)) • (α • (V i - V (σ i)) + δ • (V (σ i) - V (σ (σ i)))) := by
      rw [smul_add, smul_smul, smul_smul]; congr 2 <;> ring
    rw [this]
    have e : α • (V i - V (σ i)) + δ • (V (σ i) - V (σ (σ i))) = 0 := by
      rw [← sub_eq_zero] at g3
      obtain rfl : β = 1 - α := by linarith
      obtain rfl : γ = 1 - δ := by linarith
      rw [← neg_eq_zero, ← g3]; module
    rw [e, smul_zero]
  refine EdgeSystem.of_closed (fun i e => h i ?_) ?_ (fun i => ⟨σ i, rfl⟩)
    (fun i => ⟨σ.symm i, by simp⟩)
  · simp only [Function.comp_apply] at e
    rw [e, sub_self]; exact left_mem_segment ℝ _ _
  · intro i j hij z hz hz'
    by_cases h1 : σ i = j
    · subst h1
      have := cor i z hz hz'
      exact Or.inl ⟨this, this⟩
    · by_cases h2 : σ j = i
      · subst h2
        have := cor j z hz' hz
        exact Or.inr ⟨this, this⟩
      · exact absurd hz' (disjoint_left.1 (h' i j hij h1 h2) hz)

/-- A point of a segment is close to a segment with close ends. -/
lemma near_seg {a b a' b' z : Fin 3 → ℝ} {ε : ℝ} (ha : dist a' a < ε) (hb : dist b' b < ε)
    (hz : z ∈ segment ℝ a' b') : ∃ y ∈ segment ℝ a b, dist z y < ε := by
  obtain ⟨α, β, h0, h1, h2, rfl⟩ := hz
  refine ⟨α • a + β • b, ⟨α, β, h0, h1, h2, rfl⟩, ?_⟩
  have := convex_ball (0 : Fin 3 → ℝ) ε (x := a' - a) (by simpa [dist_eq_norm] using ha)
    (y := b' - b) (by simpa [dist_eq_norm] using hb) h0 h1 h2
  rw [mem_ball_zero_iff] at this
  rw [dist_eq_norm]
  refine lt_of_eq_of_lt (congrArg _ ?_) this
  module

/-- **Disjoint segments stay disjoint** when their ends move a little. -/
lemma eventually_disjoint_seg {X : Type*} [TopologicalSpace X] {x₀ : X} {a b c d : X → Fin 3 → ℝ}
    (ha : Continuous a) (hb : Continuous b) (hc : Continuous c) (hd : Continuous d)
    (h : Disjoint (segment ℝ (a x₀) (b x₀)) (segment ℝ (c x₀) (d x₀))) :
    ∀ᶠ x in 𝓝 x₀, Disjoint (segment ℝ (a x) (b x)) (segment ℝ (c x) (d x)) := by
  have hcp : IsCompact (segment ℝ (a x₀) (b x₀)) := by
    rw [← convexHull_pair]; exact Set.Finite.isCompact_convexHull (by simp)
  have hcl : IsClosed (segment ℝ (c x₀) (d x₀)) := by
    rw [← convexHull_pair]; exact (Set.Finite.isCompact_convexHull (by simp)).isClosed
  obtain ⟨δ, hδ, h'⟩ := h.exists_thickenings hcp hcl
  have ev : ∀ {f : X → Fin 3 → ℝ}, Continuous f → ∀ᶠ x in 𝓝 x₀, dist (f x) (f x₀) < δ :=
    fun hf => (hf.tendsto x₀).eventually (Metric.ball_mem_nhds _ hδ)
  filter_upwards [ev ha, ev hb, ev hc, ev hd] with x h1 h2 h3 h4
  refine disjoint_left.2 fun z hz hz' => ?_
  obtain ⟨y, hy, hy'⟩ := near_seg h1 h2 hz
  obtain ⟨y₂, hy₂, hy₂'⟩ := near_seg h3 h4 hz'
  exact disjoint_left.1 h' (Metric.mem_thickening_iff.2 ⟨y, hy, hy'⟩)
    (Metric.mem_thickening_iff.2 ⟨y₂, hy₂, hy₂'⟩)

/-- All edges of the system turn positively. -/
def Pos (σ : Equiv.Perm I) (V : I → Fin 3 → ℝ) : Prop := ∀ i, 0 < turn (V i) (V (σ i))

/-- **An open condition**: vertices close to those of a closed braid form a closed braid. -/
theorem Sys.eventually (h : Sys σ V) (hV : Pos σ V) :
    ∃ ε > 0, ∀ W : I → Fin 3 → ℝ, (∀ i, dist (W i) (V i) < ε) → Sys σ W ∧ Pos σ W := by
  haveI := Fintype.ofFinite I
  have cv : ∀ i, Continuous fun W : I → Fin 3 → ℝ => W i := fun i => continuous_apply i
  have h1 : ∀ᶠ W in 𝓝 V, ∀ i, Disjoint (segment ℝ (W i - W (σ i)) (W (σ i) - W (σ (σ i))))
      (segment ℝ (0 : Fin 3 → ℝ) 0) := by
    refine Filter.eventually_all.2 fun i => eventually_disjoint_seg ((cv _).sub (cv _))
      ((cv _).sub (cv _)) continuous_const continuous_const ?_
    rw [segment_same, disjoint_singleton_right]
    exact h.direction i
  have h2 : ∀ᶠ W in 𝓝 V, ∀ i j, i ≠ j → σ i ≠ j → σ j ≠ i →
      Disjoint (segment ℝ (W i) (W (σ i))) (segment ℝ (W j) (W (σ j))) := by
    refine Filter.eventually_all.2 fun i => Filter.eventually_all.2 fun j => ?_
    by_cases hc : i ≠ j ∧ σ i ≠ j ∧ σ j ≠ i
    · filter_upwards [eventually_disjoint_seg (x₀ := V) (cv i) (cv (σ i)) (cv j) (cv (σ j))
        (disjoint_left.2 fun z hz hz' => by
          rcases EdgeSystem.meet h hc.1 hz hz' with ⟨h3, h4⟩ | ⟨h3, h4⟩
          · exact hc.2.1 (EdgeSystem.start_injective h (h3.symm.trans h4))
          · exact hc.2.2 (EdgeSystem.start_injective h (h4.symm.trans h3)))] with W hW _ _ _
      exact hW
    · filter_upwards with W h3 h4 h5
      exact absurd ⟨h3, h4, h5⟩ hc
  have h3 : ∀ᶠ W in 𝓝 V, Pos σ W := by
    refine Filter.eventually_all.2 fun i => ?_
    have hc : Continuous fun W : I → Fin 3 → ℝ => turn (W i) (W (σ i)) := by
      unfold turn; fun_prop
    exact continuousAt_const.eventually_lt hc.continuousAt (hV i)
  obtain ⟨ε, hε, H⟩ := Metric.eventually_nhds_iff.1 ((h1.and h2).and h3)
  refine ⟨ε, hε, fun W hW => ?_⟩
  obtain ⟨⟨k1, k2⟩, k3⟩ := H ((dist_pi_lt_iff hε).2 hW)
  refine ⟨Sys.of_direction (fun i => ?_) k2, k3⟩
  have := k1 i
  rwa [segment_same, disjoint_singleton_right] at this

/-! ## Moving one vertex -/

/-- `w` is in general position with respect to the corner `u, v, x`. -/
structure Generic (u v x w : Fin 3 → ℝ) : Prop where
  frame₁ : Frame v x w
  frame₂ : Frame u w v
  plane : ∃ c₀ c₁ c₂ d : ℝ, c₀ * u 0 + c₁ * u 1 + c₂ * u 2 + d = 0 ∧
    c₀ * v 0 + c₁ * v 1 + c₂ * v 2 + d = 0 ∧ c₀ * x 0 + c₁ * x 1 + c₂ * x 2 + d = 0 ∧
    c₀ * w 0 + c₁ * w 1 + c₂ * w 2 + d ≠ 0

/-- A point outside a plane through two different points is not on their line. -/
lemma frame_of_plane {c₀ c₁ c₂ d : ℝ} (hab : a ≠ b) (ha : c₀ * a 0 + c₁ * a 1 + c₂ * a 2 + d = 0)
    (hb : c₀ * b 0 + c₁ * b 1 + c₂ * b 2 + d = 0) (hw : c₀ * w 0 + c₁ * w 1 + c₂ * w 2 + d ≠ 0) :
    Frame a b w := by
  intro p q e
  have e0 := congrFun e 0
  have e1 := congrFun e 1
  have e2 := congrFun e 2
  simp only [Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul, Pi.zero_apply] at e0 e1 e2
  have hq : q = 0 := by
    refine (mul_eq_zero.1 (show q * (c₀ * w 0 + c₁ * w 1 + c₂ * w 2 + d) = 0 from ?_)).resolve_right
      hw
    linear_combination c₀ * e0 + c₁ * e1 + c₂ * e2 + (p + q) * ha - p * hb
  subst hq
  rw [zero_smul, add_zero] at e
  exact ⟨(smul_eq_zero.1 e).resolve_right (sub_ne_zero.2 hab.symm), rfl⟩

/-- **Points in general position are everywhere.** -/
theorem eventually_generic (huv : u ≠ v) (hvx : v ≠ x) (p : Fin 3 → ℝ) :
    ∀ᶠ t in 𝓝[>] (0 : ℝ), Generic u v x (curve p t) := by
  obtain ⟨c₀, c₁, c₂, d, h, h1, h2, h3⟩ := exists_plane u v x
  filter_upwards [eventually_plane p _ _ _ d h] with t k0
  exact ⟨frame_of_plane hvx h2 h3 k0, (frame_of_plane huv h1 h2 k0).swap,
    c₀, c₁, c₂, d, h1, h2, h3, k0⟩

/-- A triangle is swept by the segments from one corner to the opposite side. -/
lemma sweep (hz : z ∈ convexHull ℝ {v, x, w}) : ∃ y ∈ segment ℝ v w, z ∈ segment ℝ y x := by
  obtain ⟨α, β, γ, h0, h1, h2, h3, rfl⟩ := mem_tri.1 hz
  rcases eq_or_lt_of_le (add_nonneg h0 h2) with h | h
  · have e0 : α = 0 := by linarith
    have e2 : γ = 0 := by linarith
    subst e0 e2
    exact ⟨v, left_mem_segment ℝ _ _, 0, β, le_rfl, h1, by linarith, by module⟩
  · refine ⟨(α / (α + γ)) • v + (γ / (α + γ)) • w, ⟨_, _, by positivity, by positivity, by
      rw [← add_div, div_self h.ne'], rfl⟩, α + γ, β, h.le, h1, by linarith, ?_⟩
    rw [smul_add, smul_smul, smul_smul, mul_div_cancel₀ _ h.ne', mul_div_cancel₀ _ h.ne']
    module

variable [DecidableEq I]

omit [Finite I] in
lemma range_split (σ : Equiv.Perm I) (V : I → Fin 3 → ℝ) (k : I) {e : (Fin 3 → ℝ) × (Fin 3 → ℝ)} :
    e ∈ edgeSet V (V ∘ σ) ↔ (∃ j, j ≠ k ∧ j ≠ σ k ∧ e = (V j, V (σ j))) ∨ e = (V k, V (σ k)) ∨
      e = (V (σ k), V (σ (σ k))) := by
  constructor
  · rintro ⟨j, rfl⟩
    by_cases h1 : j = k
    · subst h1; exact Or.inr (Or.inl rfl)
    · by_cases h2 : j = σ k
      · subst h2; exact Or.inr (Or.inr rfl)
      · exact Or.inl ⟨j, h1, h2, rfl⟩
  · rintro (⟨j, -, -, rfl⟩ | rfl | rfl)
    exacts [⟨j, rfl⟩, ⟨k, rfl⟩, ⟨σ k, rfl⟩]

/-- **Moving one vertex to a point ahead of it in general position.** The positions between the old
and the new one all give closed braids. -/
theorem good_move_generic {k : I} (hU : ∀ y ∈ segment ℝ (V (σ k)) w,
      Sys σ (Function.update V (σ k) y) ∧ Pos σ (Function.update V (σ k) y))
    (hw : Generic (V k) (V (σ k)) (V (σ (σ k))) w) (hvw : 0 < turn (V (σ k)) w)
    (hL : L.dedges = edgeSet V (V ∘ σ))
    (hL' : L'.dedges = edgeSet (Function.update V (σ k) w) (Function.update V (σ k) w ∘ σ)) :
    GoodEquiv L L' := by
  have h0 := hU _ (left_mem_segment ℝ _ _)
  rw [Function.update_eq_self] at h0
  obtain ⟨hS, hP⟩ := h0
  have hS' := (hU _ (right_mem_segment ℝ _ _)).1
  have hP' := (hU _ (right_mem_segment ℝ _ _)).2
  have n1 : k ≠ σ k := hS.succ_ne k
  have n2 : σ k ≠ σ (σ k) := hS.succ_ne (σ k)
  have n3 : k ≠ σ (σ k) := fun e => by
    have := hP (σ k)
    rw [← e, turn_swap] at this
    linarith [hP k]
  -- the changed system
  have up : ∀ (y : Fin 3 → ℝ) {j}, j ≠ σ k → Function.update V (σ k) y j = V j := fun y j hj =>
    Function.update_of_ne hj _ _
  have ups : ∀ (y : Fin 3 → ℝ), Function.update V (σ k) y (σ k) = y := fun y =>
    Function.update_self _ _ _
  have upn : ∀ (y : Fin 3 → ℝ) {j}, j ≠ k → Function.update V (σ k) y (σ j) = V (σ j) :=
    fun y j hj => up y fun e => hj (σ.injective e)
  set u := V k with hu
  set v := V (σ k) with hv
  set x := V (σ (σ k)) with hx
  have mL : ∀ {e}, e ∈ L.dedges ↔ (∃ j, j ≠ k ∧ j ≠ σ k ∧ e = (V j, V (σ j))) ∨ e = (u, v) ∨
      e = (v, x) := by
    intro e; rw [hL, range_split σ V k]
  have mL' : ∀ {e}, e ∈ L'.dedges ↔ (∃ j, j ≠ k ∧ j ≠ σ k ∧ e = (V j, V (σ j))) ∨ e = (u, w) ∨
      e = (w, x) := by
    intro e; rw [hL', range_split σ _ k, up w n1, ups, up w n2.symm]
    constructor
    · rintro (⟨j, h1, h2, h3⟩ | h)
      · rw [up w h2, upn w h1] at h3; exact Or.inl ⟨j, h1, h2, h3⟩
      · exact Or.inr h
    · rintro (⟨j, h1, h2, h3⟩ | h)
      · exact Or.inl ⟨j, h1, h2, by rw [up w h2, upn w h1]; exact h3⟩
      · exact Or.inr h
  -- the plane
  obtain ⟨c₀, c₁, c₂, d, pu, pv, px, pw⟩ := hw.plane
  set f : (Fin 3 → ℝ) → ℝ := fun z => c₀ * z 0 + c₁ * z 1 + c₂ * z 2 + d with hf
  have f3 : ∀ {α β γ : ℝ}, α + β + γ = 1 → ∀ p q r : Fin 3 → ℝ,
      f (α • p + β • q + γ • r) = α * f p + β * f q + γ * f r := by
    intro α β γ h p q r
    simp only [hf, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    linear_combination (-d) * h
  have f2 : ∀ {α β : ℝ}, α + β = 1 → ∀ p q : Fin 3 → ℝ,
      f (α • p + β • q) = α * f p + β * f q := by
    intro α β h p q
    simp only [hf, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    linear_combination (-d) * h
  replace pu : f u = 0 := pu
  replace pv : f v = 0 := pv
  replace px : f x = 0 := px
  replace pw : f w ≠ 0 := pw
  -- the triangle `v x w` meets the other edges in `x` at most
  have T₁ : ∀ j, j ≠ k → j ≠ σ k → convexHull ℝ {v, x, w} ∩ segment ℝ (V j) (V (σ j)) ⊆ {x} := by
    rintro j h1 h2 z ⟨hz, hz'⟩
    obtain ⟨y, hy, hz⟩ := sweep hz
    have hY := (hU y hy).1
    have := EdgeSystem.meet hY h2.symm (x := z) (by simpa [ups, up y n2.symm] using hz)
      (by simpa [up y h2, upn y h1] using hz')
    simp only [Function.comp_apply, ups, up y n2.symm, up y h2, upn y h1] at this
    rcases this with ⟨h3, -⟩ | ⟨h3, h4⟩
    · exact h3
    · exfalso
      have := EdgeSystem.end_injective hY (a₁ := j) (a₂ := k)
        (by simp only [Function.comp_apply, ups, upn y h1]; rw [← h4, h3])
      exact h1 this
  have T₂ : ∀ j, j ≠ k → j ≠ σ k → convexHull ℝ {u, w, v} ∩ segment ℝ (V j) (V (σ j)) ⊆ {u} := by
    rintro j h1 h2 z ⟨hz, hz'⟩
    rw [show ({u, w, v} : Set (Fin 3 → ℝ)) = {v, u, w} by
      ext y; simp only [mem_insert_iff, mem_singleton_iff]; tauto] at hz
    obtain ⟨y, hy, hz⟩ := sweep hz
    have hY := (hU y hy).1
    rw [segment_symm] at hz
    have := EdgeSystem.meet hY h1.symm (x := z) (by simpa [ups, up y n1] using hz)
      (by simpa [up y h2, upn y h1] using hz')
    simp only [Function.comp_apply, ups, up y n1, up y h2, upn y h1] at this
    rcases this with ⟨h3, h4⟩ | ⟨h3, -⟩
    · exfalso
      have := EdgeSystem.start_injective hY (a₁ := j) (a₂ := σ k)
        (by simp only [ups, up y h2]; rw [← h4, h3])
      exact h2 this
    · exact h3
  -- insert `w` on the edge `(v, x)`
  have nL : L.IsBraided := by
    rw [isBraided_iff, hL]; rintro _ ⟨j, rfl⟩; exact hP j
  have nL' : L'.IsBraided := by
    rw [isBraided_iff, hL']; rintro _ ⟨j, rfl⟩; exact hP' j
  obtain ⟨M, hM⟩ := exists_isDelta_of_frame (L := L) (a := v) (b := x) (x := w)
    (mL.2 (Or.inr (Or.inr rfl))) hw.frame₁ (by
      intro e he
      rcases mL.1 he with ⟨j, h1, h2, rfl⟩ | rfl | rfl
      · exact (T₁ j h1 h2).trans (singleton_subset_iff.2 (right_mem_segment ℝ _ _))
      · rintro z ⟨hz, hz'⟩
        obtain ⟨α, β, γ, h0, h1, h2, h3, rfl⟩ := mem_tri.1 hz
        have h4 : f (α • v + β • x + γ • w) = 0 := by
          obtain ⟨p, q, _, _, h7, h8⟩ := hz'
          rw [← h8, f2 h7, pu, pv]; ring
        rw [f3 h3, pv, px, mul_zero, mul_zero, zero_add, zero_add] at h4
        have h5 := (mul_eq_zero.1 h4).resolve_right pw
        subst h5
        exact ⟨α, β, h0, h1, by linarith, by module⟩
      · exact inter_subset_right)
  have hwx : 0 < turn w x := by
    have := hP' (σ k); rwa [ups, up w n2.symm] at this
  have huw : 0 < turn u w := by
    have := hP' k; rwa [ups, up w n1] at this
  have nM : M.IsBraided := isBraided_iff.2 fun e he => by
    rcases hM.cases he with he | rfl | rfl
    · exact isBraided_iff.1 nL e he.1
    · exact hvw
    · exact hwx
  have uvx : ∀ {z}, z ∈ segment ℝ u v → z ∈ segment ℝ v x → z = v := fun h1 h2 =>
    hS.corner n1 rfl h1 h2
  have hxv : x ≠ v := (hS.ne (σ k)).symm
  -- remove `v`
  have hM' : IsDelta L' M u w v := by
    refine ⟨mL'.2 (Or.inr (Or.inl rfl)), ?_, ?_⟩
    · intro e he
      rcases mL'.1 he with ⟨j, h1, h2, rfl⟩ | rfl | rfl
      · exact (T₂ j h1 h2).trans (singleton_subset_iff.2 (left_mem_segment ℝ _ _))
      · exact inter_subset_right
      · rintro z ⟨hz, p, q, h5, h6, h7, h8⟩
        obtain ⟨α, β, γ, h0, h1, h2, h3, rfl⟩ := mem_tri.1 hz
        have h4 := congrArg f h8
        simp only at h4
        rw [f2 h7, f3 h3, pu, pv, px, mul_zero, mul_zero, mul_zero, add_zero, add_zero,
          zero_add] at h4
        obtain rfl := mul_right_cancel₀ pw h4
        have h9 : q • x = α • u + γ • v := by
          have := sub_eq_zero.2 h8
          rw [← sub_eq_zero, ← this]; module
        rcases eq_or_lt_of_le h6 with h | h
        · have e1 : α = 0 := by linarith
          have e2 : γ = 0 := by linarith
          subst e1 e2
          exact ⟨0, p, le_rfl, h5, by linarith, by module⟩
        · exfalso
          refine hxv (uvx (z := x) ⟨α / q, γ / q, by positivity, by positivity, ?_, ?_⟩
            (right_mem_segment ℝ _ _))
          · rw [← add_div, div_eq_one_iff_eq h.ne']; linarith
          · have : x = (1 / q) • (q • x) := by
              rw [smul_smul, one_div_mul_cancel h.ne', one_smul]
            rw [this, h9, smul_add, smul_smul, smul_smul]
            congr 2 <;> ring
    · rw [hM.eq]
      ext e
      simp only [mem_union, mem_diff, mem_insert_iff, mem_singleton_iff, mL, mL']
      have nvw : v ≠ w := hM.ca.symm
      have a1 : ∀ j, j ≠ k → j ≠ σ k → e = (V j, V (σ j)) → e ≠ (v, x) ∧ e ≠ (u, w) := by
        rintro j h1 h2 rfl
        refine ⟨fun h3 => h2 (EdgeSystem.start_injective hS (congrArg Prod.fst h3)),
          fun h3 => h1 (EdgeSystem.start_injective hS (congrArg Prod.fst h3))⟩
      have b1 : ((u, v) : (Fin 3 → ℝ) × (Fin 3 → ℝ)) ≠ (v, x) := fun h =>
        hS.ne k (congrArg Prod.fst h)
      have b2 : ((w, x) : (Fin 3 → ℝ) × (Fin 3 → ℝ)) ≠ (u, w) := fun h =>
        hM.cb_ne (congrArg Prod.snd h).symm
      constructor
      · rintro (⟨⟨j, h1, h2, h3⟩ | rfl | rfl, h4⟩ | rfl | rfl)
        · exact Or.inl ⟨Or.inl ⟨j, h1, h2, h3⟩, (a1 j h1 h2 h3).2⟩
        · exact Or.inr (Or.inl rfl)
        · exact absurd rfl h4
        · exact Or.inr (Or.inr rfl)
        · exact Or.inl ⟨Or.inr (Or.inr rfl), b2⟩
      · rintro (⟨⟨j, h1, h2, h3⟩ | rfl | rfl, h4⟩ | rfl | rfl)
        · exact Or.inl ⟨Or.inl ⟨j, h1, h2, h3⟩, (a1 j h1 h2 h3).1⟩
        · exact absurd rfl h4
        · exact Or.inr (Or.inr rfl)
        · exact Or.inl ⟨Or.inr (Or.inl rfl), b1⟩
        · exact Or.inr (Or.inl rfl)
  exact (GoodEquiv.step nL nM (.delta _ _ _ hM (hP (σ k)) hvw hwx)).trans
    (GoodEquiv.step nL' nM (.delta _ _ _ hM' huw (hP k) hvw)).symm

/-- A set of vertices, given by balls around the vertices of `V₀`, in which all systems are closed
braids. -/
def Box (σ : Equiv.Perm I) (V₀ : I → Fin 3 → ℝ) (ε : ℝ) : Prop :=
  ∀ W : I → Fin 3 → ℝ, (∀ i, dist (W i) (V₀ i) < ε) → Sys σ W ∧ Pos σ W

/-- **A point ahead** of all positions near a vertex. -/
lemma exists_ahead (hp : 0 < turn u v) {ε : ℝ} (hε : 0 < ε) : ∃ c₀, dist c₀ u < ε ∧
    ∀ᶠ y in 𝓝 u, 0 < turn y c₀ := by
  have hn : 0 < u 0 ^ 2 + u 1 ^ 2 := by
    by_contra h
    have h0 : u 0 = 0 := by nlinarith [sq_nonneg (u 0), sq_nonneg (u 1)]
    have h1 : u 1 = 0 := by nlinarith [sq_nonneg (u 0), sq_nonneg (u 1)]
    unfold turn at hp; rw [h0, h1] at hp; simp at hp
  have hc : Continuous fun s : ℝ => u + s • ![-u 1, u 0, 0] := by fun_prop
  have h1 : ∀ᶠ s in 𝓝[>] (0 : ℝ), dist (u + s • ![-u 1, u 0, 0]) u < ε := by
    refine nhdsWithin_le_nhds ?_
    have := hc.tendsto 0
    simp only [zero_smul, add_zero] at this
    exact this.eventually (Metric.ball_mem_nhds _ hε)
  obtain ⟨s, h1, h2⟩ := (h1.and self_mem_nhdsWithin).exists
  refine ⟨_, h1, ?_⟩
  have hc' : Continuous fun y : Fin 3 → ℝ => turn y (u + s • ![-u 1, u 0, 0]) := by
    unfold turn; fun_prop
  refine continuousAt_const.eventually_lt hc'.continuousAt ?_
  have : turn u (u + s • ![-u 1, u 0, 0]) = s * (u 0 ^ 2 + u 1 ^ 2) := by
    simp [turn]; ring
  rw [this]
  exact mul_pos h2 hn

/-- **Moving one vertex.** -/
theorem good_move {V₀ : I → Fin 3 → ℝ} {ε : ℝ} (hB : Box σ V₀ ε) (hV : ∀ i, dist (V i) (V₀ i) < ε)
    (i : I) (hw : dist w (V₀ i) < ε) {c₀ : Fin 3 → ℝ} (hc : dist c₀ (V₀ i) < ε)
    (h1 : 0 < turn (V i) c₀) (h2 : 0 < turn w c₀) (hL : L.dedges = edgeSet V (V ∘ σ))
    (hL' : L'.dedges = edgeSet (Function.update V i w) (Function.update V i w ∘ σ)) :
    GoodEquiv L L' := by
  obtain ⟨k, rfl⟩ := σ.surjective i
  have near : ∀ {y}, dist y (V₀ (σ k)) < ε → ∀ j, dist (Function.update V (σ k) y j) (V₀ j) < ε := by
    intro y hy j
    by_cases h : j = σ k
    · subst h; rwa [Function.update_self]
    · rw [Function.update_of_ne h]; exact hV j
  have seg : ∀ {y y'}, dist y (V₀ (σ k)) < ε → dist y' (V₀ (σ k)) < ε → ∀ z ∈ segment ℝ y y',
      dist z (V₀ (σ k)) < ε := fun h h' z hz => (convex_ball _ ε).segment_subset h h' hz
  have hS := hB V hV
  have hS' := hB _ (near hw)
  -- a point ahead of both positions, in general position for both
  have g1 := eventually_generic (hS.1.ne k) (hS.1.ne (σ k)) c₀
  have g2 := eventually_generic (hS'.1.ne k) (hS'.1.ne (σ k)) c₀
  have g0 := (continuous_curve c₀).tendsto 0
  rw [curve_zero] at g0
  have g3 : ∀ᶠ t in 𝓝[>] (0 : ℝ), dist (curve c₀ t) (V₀ (σ k)) < ε :=
    nhdsWithin_le_nhds (g0.eventually (Metric.isOpen_ball.mem_nhds hc))
  have g4 : ∀ y : Fin 3 → ℝ, 0 < turn y c₀ → ∀ᶠ t in 𝓝[>] (0 : ℝ), 0 < turn y (curve c₀ t) := by
    intro y hy
    have hc : Continuous fun z : Fin 3 → ℝ => turn y z := by unfold turn; fun_prop
    exact nhdsWithin_le_nhds (g0.eventually (continuousAt_const.eventually_lt hc.continuousAt hy))
  obtain ⟨t, ⟨h3, h4⟩, h5, h6, h7⟩ := ((g1.and g2).and (g3.and ((g4 _ h1).and (g4 _ h2)))).exists
  set c := curve c₀ t
  obtain ⟨M, hM⟩ := (hB _ (near h5)).1.exists_link
  refine (good_move_generic (fun y hy => hB _ (near (seg (hV _) h5 y hy))) h3 h6 hL hM).trans
    (good_move_generic (V := Function.update V (σ k) w) (w := c) (fun y hy => ?_) h4
      (by rw [Function.update_self]; exact h7) hL' ?_).symm
  · rw [Function.update_idem]
    rw [Function.update_self] at hy
    exact hB _ (near (seg hw h5 y hy))
  · rw [Function.update_idem]; exact hM

/-- **Moving all vertices.** -/
theorem good_box {V₀ : I → Fin 3 → ℝ} {ε : ℝ} (hB : Box σ V₀ ε) (hV : ∀ i, dist (V i) (V₀ i) < ε)
    (hW : ∀ i, dist (W i) (V₀ i) < ε)
    (hc : ∀ i, ∃ c₀, dist c₀ (V₀ i) < ε ∧ 0 < turn (V i) c₀ ∧ 0 < turn (W i) c₀) (hL : L.dedges = edgeSet V (V ∘ σ))
    (hL' : L'.dedges = edgeSet W (W ∘ σ)) : GoodEquiv L L' := by
  haveI := Fintype.ofFinite I
  have key : ∀ S : Finset I, ∀ M : PolygonalLink ℝ (Fin 3 → ℝ),
      M.dedges = edgeSet (S.piecewise W V) (S.piecewise W V ∘ σ) → GoodEquiv L M := by
    intro S
    induction S using Finset.induction_on with
    | empty =>
      intro M hM
      rw [Finset.piecewise_empty] at hM
      have hb : ∀ {N : PolygonalLink ℝ (Fin 3 → ℝ)}, N.dedges = edgeSet V (V ∘ σ) → N.IsBraided := by
        intro N hN
        rw [isBraided_iff, hN]; rintro _ ⟨j, rfl⟩; exact (hB V hV).2 j
      exact GoodEquiv.step (hb hL) (hb hM) (.same (hL.trans hM.symm))
    | insert i S hi ih =>
      intro M hM
      have hn : ∀ j, dist (S.piecewise W V j) (V₀ j) < ε := fun j => by
        by_cases h : j ∈ S
        · rw [Finset.piecewise_eq_of_mem _ _ _ h]; exact hW j
        · rw [Finset.piecewise_eq_of_notMem _ _ _ h]; exact hV j
      obtain ⟨N, hN⟩ := (hB _ hn).1.exists_link
      rw [Finset.piecewise_insert] at hM
      obtain ⟨c₀, h1, h2, h3⟩ := hc i
      exact (ih N hN).trans (good_move hB hn i (hW i) h1
        (by rw [Finset.piecewise_eq_of_notMem _ _ _ hi]; exact h2) h3 hN hM)
  exact key Finset.univ L' (by rw [Finset.piecewise_univ]; exact hL')

end

/-- **A small change of the vertices of a closed braid** is an isotopy through
closed braids. -/
theorem PolygonalLink.IsBraided.exists_nhd (hL : L.IsBraided) :
    ∃ ε > 0, ∀ f : (Fin 3 → ℝ) → Fin 3 → ℝ, (∀ e ∈ L.dedges, dist (f e.1) e.1 < ε) →
      ∀ K : PolygonalLink ℝ (Fin 3 → ℝ), K.dedges = Prod.map f f '' L.dedges →
        GoodEquiv L K := by
  classical
  obtain ⟨σ, hσ⟩ := L.edgeSystem.exists_perm
  set V : L.dedges → Fin 3 → ℝ := fun e => e.1.1 with hV
  have e0 : (fun e : L.dedges => e.1.2) = V ∘ σ := funext hσ
  have hS : Sys σ V := by
    have := L.edgeSystem
    rw [e0] at this; exact this
  have hP : Pos σ V := fun e => by
    have := isBraided_iff.1 hL _ e.2
    rwa [show e.1.2 = V (σ e) from hσ e] at this
  obtain ⟨ε, hε, hB⟩ := hS.eventually hP
  have hahead : ∀ i, ∃ c₀, dist c₀ (V i) < ε ∧ ∀ᶠ y in 𝓝 (V i), 0 < turn y c₀ := fun i =>
    exists_ahead (hP i) hε
  choose c h1 h2 using hahead
  have h3 : ∀ᶠ r in 𝓝[>] (0 : ℝ), ∀ i, ∀ y, dist y (V i) < r → 0 < turn y (c i) := by
    refine Filter.eventually_all.2 fun i => ?_
    obtain ⟨r, hr, H⟩ := Metric.eventually_nhds_iff.1 (h2 i)
    filter_upwards [Ioo_mem_nhdsGT hr] with r' hr' y hy
    exact H (hy.trans hr'.2)
  obtain ⟨r, h3, hr⟩ := (h3.and (Ioo_mem_nhdsGT hε)).exists
  refine ⟨r, hr.1, fun f hf K hK => ?_⟩
  have hL0 : L.dedges = edgeSet V (V ∘ σ) := by
    conv_lhs => rw [← L.edgeSet_dedges]
    rw [e0]
  have hK' : K.dedges = edgeSet (f ∘ V) ((f ∘ V) ∘ σ) := by
    refine hK.trans ((congrArg (Prod.map f f '' ·) hL0).trans ?_)
    simp only [edgeSet, ← range_comp]; rfl
  have hn : ∀ i, dist ((f ∘ V) i) (V i) < r := fun i => hf _ i.2
  exact good_box hB (fun i => by rw [dist_self]; exact hε) (fun i => (hn i).trans hr.2)
    (fun i => ⟨c i, h1 i, h3 i _ (by rw [dist_self]; exact hr.1), h3 i _ (hn i)⟩) hL0 hK'

end QOU.MathlibExt.PL
