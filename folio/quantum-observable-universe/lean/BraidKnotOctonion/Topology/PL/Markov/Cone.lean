/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.Delta

set_option autoImplicit false

/-!
# The closed braid of a link under a triangle move, II

The remaining cases: `(a, b)` turns negatively, and so does at least one new edge. For a small
triangle there is one apex `c` beyond the axis such that the three triangles that join `c` to the
sides of `(a, b, x)` avoid the rest of the link (`exists_cone`). Throw the negatively turning edges
through `c`. The two results differ by a triangle move with corner `c`, whose old edge turns
positively (`cls_cone_left`, `cls_cone_right`), and this case is known.

Together with the first part, and the reduction to small triangles, this gives

* `cls_delta` : **two links related by a Δ-move have the same closed braid**, when no edge has turn
  `0` and the triangle is flat or not parallel to the axis.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink Topology Filter

variable {a b c m p q r u v w x z a₀ b₀ x₀ : Fin 3 → ℝ} {d η : ℝ}
  {l l' l₁ l₂ : List ((Fin 3 → ℝ) × (Fin 3 → ℝ))}
  {L L' M M' L₁ L₂ : PolygonalLink ℝ (Fin 3 → ℝ)} {O : Set (Fin 3 → ℝ)}

/-- The affine function that vanishes on the plane through `a, b, x`. -/
def pl (a b x z : Fin 3 → ℝ) : ℝ := det₃ (b - a) (x - a) (z - a)

lemma pl_tri {α β γ : ℝ} (h : α + β + γ = 1) (u v w : Fin 3 → ℝ) :
    pl a b x (α • u + β • v + γ • w) = α * pl a b x u + β * pl a b x v + γ * pl a b x w := by
  obtain rfl : α = 1 - β - γ := by linarith
  simp only [pl, det₃, Pi.sub_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring

lemma pl_a : pl a b x a = 0 := by simp [pl, det₃]
lemma pl_b : pl a b x b = 0 := by simp only [pl, det₃, Pi.sub_apply]; ring
lemma pl_x : pl a b x x = 0 := by simp only [pl, det₃, Pi.sub_apply]; ring

lemma pl_hull (hz : z ∈ convexHull ℝ {a, b, x}) : pl a b x z = 0 := by
  obtain ⟨α, β, γ, -, -, -, h, rfl⟩ := mem_tri.1 hz
  rw [pl_tri h, pl_a, pl_b, pl_x]; ring

/-- A point of the plane in a triangle with one corner off the plane lies in the opposite side. -/
lemma mem_base (hu : pl a b x u = 0) (hv : pl a b x v = 0) (hc : pl a b x c ≠ 0)
    (hz : z ∈ convexHull ℝ {u, v, c}) (h0 : pl a b x z = 0) : z ∈ segment ℝ u v := by
  obtain ⟨α, β, γ, h1, h2, h3, h4, rfl⟩ := mem_tri.1 hz
  rw [pl_tri h4, hu, hv, mul_zero, mul_zero, zero_add, zero_add] at h0
  have h5 := (mul_eq_zero.1 h0).resolve_right hc
  subst h5
  exact ⟨α, β, h1, h2, by linarith, by module⟩

/-- A point of `[u, c]` in the triangle `v, w, c`, when `u, v, w` are not on a line and `c` is not in
their plane. -/
lemma mem_edge (hF : Frame u v w) (hu : pl a b x u = 0) (hv : pl a b x v = 0)
    (hw : pl a b x w = 0) (hc : pl a b x c ≠ 0) (hz : z ∈ convexHull ℝ {v, w, c})
    (hz' : z ∈ segment ℝ u c) : z = c := by
  obtain ⟨α, β, γ, h1, h2, h3, h4, rfl⟩ := mem_tri.1 hz
  obtain ⟨α', β', g1, g2, g3, g4⟩ := hz'
  have e1 := pl_tri (a := a) (b := b) (x := x) h4 v w c
  have e2 := pl_tri (a := a) (b := b) (x := x) (α := α') (β := 0) (γ := β') (by linarith) u v c
  rw [show α' • u + (0 : ℝ) • v + β' • c = α' • u + β' • c by module, g4, e1, hu, hv, hw] at e2
  have e3 : (γ - β') * pl a b x c = 0 := by linarith
  have e4 : γ = β' := by linarith [(mul_eq_zero.1 e3).resolve_right hc]
  subst e4
  have e5 : α' • u = α • v + β • w := by
    have : α' • u + γ • c = α • v + β • w + γ • c := g4
    exact add_right_cancel this
  have e6 : α + β = α' := by linarith
  have := hF α β (by
    have : α • (v - u) + β • (w - u) = (α • v + β • w) - (α + β) • u := by module
    rw [this, e6, e5, sub_self])
  rw [this.1, this.2, show γ = 1 by linarith [this.1, this.2]]; module

lemma swap_hull (a b c : Fin 3 → ℝ) : convexHull ℝ {a, b, c} = convexHull ℝ {b, a, c} := by
  congr 1; ext z; simp only [mem_insert_iff, mem_singleton_iff]; tauto

lemma rot_hull (a b c : Fin 3 → ℝ) : convexHull ℝ {a, b, c} = convexHull ℝ {b, c, a} := by
  congr 1; ext z; simp only [mem_insert_iff, mem_singleton_iff]; tauto

/-- The apex `c` sees the triangle `(a, b, x)`: the three triangles that join it to the sides avoid
the other edges of `L`. -/
structure Sees (L : PolygonalLink ℝ (Fin 3 → ℝ)) (a b x c : Fin 3 → ℝ) : Prop where
  off : pl a b x c ≠ 0
  ab : ∀ e ∈ L.dedges, e ≠ (a, b) → convexHull ℝ {a, b, c} ∩ segment ℝ e.1 e.2 ⊆ segment ℝ a b
  ax : ∀ e ∈ L.dedges, e ≠ (a, b) → convexHull ℝ {a, x, c} ∩ segment ℝ e.1 e.2 ⊆ segment ℝ a x
  xb : ∀ e ∈ L.dedges, e ≠ (a, b) → convexHull ℝ {x, b, c} ∩ segment ℝ e.1 e.2 ⊆ segment ℝ x b

lemma Sees.c_not (h : Sees L a b x c) : c ∉ convexHull ℝ {a, b, x} := fun h' => h.off (pl_hull h')

lemma Sees.not_vertex (h : Sees L a b x c) {e : (Fin 3 → ℝ) × (Fin 3 → ℝ)} (he : e ∈ L.dedges)
    (hne : e ≠ (a, b)) : e.1 ≠ c ∧ e.2 ≠ c := by
  constructor <;> rintro rfl
  · exact h.c_not (tri_ab (h.ab e he hne ⟨hull₃, left_mem_segment ℝ _ _⟩))
  · exact h.c_not (tri_ab (h.ab e he hne ⟨hull₃, right_mem_segment ℝ _ _⟩))

/-- The first throw: `(a, b)` through `c`. -/
lemma Sees.throw (hs : Sees L a b x c) (h : IsDelta L L' a b x) (h0 : turn a b < 0)
    (h1 : 0 < turn a c) (h2 : 0 < turn c b) : ∃ L₁, Throw L a b [(c, b)] L₁ :=
  Throw.exists_link h.mem h0 ⟨h0, h1, h2, right_mem_segment ℝ _ _, by simp [fanSet], rfl⟩
    fun e he hne => ⟨fun _ hz => h.meet he hne (tri_ab (hs.ab e he hne hz)) hz.2, trivial⟩

/-- **The first new edge turns negatively.** -/
theorem cls_cone_left (hL : NoFlat L) (h : IsDelta L L' a b x) (hF : Frame a b x)
    (hs : Sees L a b x c) (h0 : turn a b < 0) (h1 : turn a x < 0) (h2 : turn x b ≠ 0)
    (k1 : 0 < turn a c) (k2 : 0 < turn c x) (k3 : 0 < turn c b) : Cls L L' := by
  have nL' := noFlat_delta h hL h1.ne h2
  obtain ⟨L₁, t₁⟩ := hs.throw h h0 k1 k3
  have ha : a ∉ segment ℝ x b := fun h' => by
    obtain ⟨y, -, -, e⟩ := pt_of_seg h'
    exact hF.rot.rot.swap.not_mem_line y e
  have hb : b ∉ segment ℝ a x := fun h' => by
    obtain ⟨y, -, -, e⟩ := pt_of_seg h'
    exact hF.swap.not_mem_line y e
  obtain ⟨L₂, t₂⟩ := Throw.exists_link (L := L') (a := a) (b := x) (l := [(c, x)]) h.ac h1
    ⟨h1, k1, k2, right_mem_segment ℝ _ _, by simp [fanSet], rfl⟩ (fun e he hne => by
      refine ⟨?_, trivial⟩
      rintro z ⟨hz, hz'⟩
      rcases h.cases he with ⟨he, he'⟩ | rfl | rfl
      · have h3 := hs.ax e he he' ⟨hz, hz'⟩
        rcases h.meet he he' (tri_ax h3) hz' with rfl | rfl
        · exact Or.inl rfl
        · exact absurd h3 hb
      · exact absurd rfl hne
      · have h3 := mem_base pl_a pl_x hs.off hz (pl_hull (tri_xb hz'))
        right
        exact h.seg ⟨h3, hz'⟩)
  have nab : ∀ e ∈ L.dedges \ {(a, b)}, e ≠ (a, x) ∧ e ≠ (c, b) := fun e he => by
    refine ⟨?_, ?_⟩ <;> rintro rfl
    · exact (h.not_mem_ax _ he.1 he.2).1 rfl
    · exact (hs.not_vertex he.1 he.2).1 rfl
  have hcb : c ≠ b := fun e => hs.c_not (e ▸ hull₂)
  have hca : c ≠ a := fun e => hs.c_not (e ▸ hull₁)
  have eq₁ : L₁.dedges = (L.dedges \ {(a, b)}) ∪ {(a, c), (c, b)} := by
    rw [t₁.eq]; simp [fanEdges]
  have hδ : IsDelta L₁ L₂ c b x := by
    refine ⟨by rw [eq₁]; simp, fun e he => ?_, ?_⟩
    · rw [eq₁] at he
      rw [rot_hull c b x, swap_hull b x c]
      rintro z ⟨hz, hz'⟩
      rcases he with he | rfl | rfl
      · have h3 := hs.xb e he.1 he.2 ⟨hz, hz'⟩
        rcases h.meet he.1 he.2 (tri_xb h3) hz' with rfl | rfl
        · exact absurd h3 ha
        · exact right_mem_segment ℝ _ _
      · rw [mem_edge hF.swap pl_a pl_x pl_b hs.off hz hz']
        exact left_mem_segment ℝ _ _
      · exact hz'
    · rw [t₂.eq, h.eq, eq₁]
      ext e
      simp only [fanEdges, mem_union, mem_diff, mem_insert_iff, mem_singleton_iff,
        mem_empty_iff_false, or_false]
      constructor
      · rintro (⟨h3 | rfl | rfl, h4⟩ | rfl | rfl)
        · exact Or.inl ⟨Or.inl h3, (nab e h3).2⟩
        · exact absurd rfl h4
        · exact Or.inr (Or.inr rfl)
        · exact Or.inl ⟨Or.inr (Or.inl rfl), fun e => hca (congrArg Prod.fst e).symm⟩
        · exact Or.inr (Or.inl rfl)
      · rintro (⟨h3 | rfl | rfl, h4⟩ | rfl | rfl)
        · exact Or.inl ⟨Or.inl h3, (nab e h3).1⟩
        · exact Or.inr (Or.inl rfl)
        · exact absurd rfl h4
        · exact Or.inr (Or.inr rfl)
        · exact Or.inl ⟨Or.inr (Or.inr rfl), fun e => h.ca (congrArg Prod.fst e)⟩
  have n₁ := t₁.noFlat hL
  refine ((t₁.cls hL).trans ?_).trans (t₂.cls nL').symm
  rcases lt_or_gt_of_ne h2 with h2 | h2
  · exact cls_right n₁ hδ k3 k2 h2
  · exact cls_all_good n₁ hδ k3 k2 h2

/-- **Only the second new edge turns negatively.** -/
theorem cls_cone_right (hL : NoFlat L) (h : IsDelta L L' a b x) (hF : Frame a b x)
    (hs : Sees L a b x c) (h0 : turn a b < 0) (h1 : 0 < turn a x) (h2 : turn x b < 0)
    (k1 : 0 < turn a c) (k2 : 0 < turn x c) (k3 : 0 < turn c b) : Cls L L' := by
  have nL' := noFlat_delta h hL h1.ne' h2.ne
  obtain ⟨L₁, t₁⟩ := hs.throw h h0 k1 k3
  have ha : a ∉ segment ℝ x b := fun h' => by
    obtain ⟨y, -, -, e⟩ := pt_of_seg h'
    exact hF.rot.rot.swap.not_mem_line y e
  have hb : b ∉ segment ℝ a x := fun h' => by
    obtain ⟨y, -, -, e⟩ := pt_of_seg h'
    exact hF.swap.not_mem_line y e
  obtain ⟨L₂, t₂⟩ := Throw.exists_link (L := L') (a := x) (b := b) (l := [(c, b)]) h.cb h2
    ⟨h2, k2, k3, right_mem_segment ℝ _ _, by simp [fanSet], rfl⟩ (fun e he hne => by
      refine ⟨?_, trivial⟩
      rintro z ⟨hz, hz'⟩
      rcases h.cases he with ⟨he, he'⟩ | rfl | rfl
      · have h3 := hs.xb e he he' ⟨hz, hz'⟩
        rcases h.meet he he' (tri_xb h3) hz' with rfl | rfl
        · exact absurd h3 ha
        · exact Or.inr rfl
      · have h3 := mem_base pl_x pl_b hs.off hz (pl_hull (tri_ax hz'))
        left
        exact h.seg ⟨hz', h3⟩
      · exact absurd rfl hne)
  have nab : ∀ e ∈ L.dedges \ {(a, b)}, e ≠ (x, b) ∧ e ≠ (a, c) := fun e he => by
    refine ⟨?_, ?_⟩ <;> rintro rfl
    · exact (h.not_mem_ax _ he.1 he.2).2 rfl
    · exact (h.not_mem_ax _ he.1 he.2).1 rfl
  have hcb : c ≠ b := fun e => hs.c_not (e ▸ hull₂)
  have hca : c ≠ a := fun e => hs.c_not (e ▸ hull₁)
  have eq₁ : L₁.dedges = (L.dedges \ {(a, b)}) ∪ {(a, c), (c, b)} := by
    rw [t₁.eq]; simp [fanEdges]
  have hδ : IsDelta L₁ L₂ a c x := by
    refine ⟨by rw [eq₁]; simp, fun e he => ?_, ?_⟩
    · rw [eq₁] at he
      rw [rot_hull a c x, rot_hull c x a, swap_hull x a c]
      rintro z ⟨hz, hz'⟩
      rcases he with he | rfl | rfl
      · have h3 := hs.ax e he.1 he.2 ⟨hz, hz'⟩
        rcases h.meet he.1 he.2 (tri_ax h3) hz' with rfl | rfl
        · exact left_mem_segment ℝ _ _
        · exact absurd h3 hb
      · exact hz'
      · rw [segment_symm] at hz'
        rw [mem_edge hF.rot.swap pl_b pl_a pl_x hs.off hz hz']
        exact right_mem_segment ℝ _ _
    · rw [t₂.eq, h.eq, eq₁]
      ext e
      simp only [fanEdges, mem_union, mem_diff, mem_insert_iff, mem_singleton_iff,
        mem_empty_iff_false, or_false]
      constructor
      · rintro (⟨h3 | rfl | rfl, h4⟩ | rfl | rfl)
        · exact Or.inl ⟨Or.inl h3, (nab e h3).2⟩
        · exact Or.inr (Or.inl rfl)
        · exact absurd rfl h4
        · exact Or.inr (Or.inr rfl)
        · exact Or.inl ⟨Or.inr (Or.inr rfl), fun e => hca (congrArg Prod.fst e)⟩
      · rintro (⟨h3 | rfl | rfl, h4⟩ | rfl | rfl)
        · exact Or.inl ⟨Or.inl h3, (nab e h3).1⟩
        · exact absurd rfl h4
        · exact Or.inr (Or.inr rfl)
        · exact Or.inl ⟨Or.inr (Or.inl rfl), fun e => h.ca (congrArg Prod.fst e).symm⟩
        · exact Or.inr (Or.inl rfl)
  have n₁ := t₁.noFlat hL
  exact ((t₁.cls hL).trans (cls_all_good n₁ hδ k1 h1 k2)).trans (t₂.cls nL').symm

/-! ## The apex -/

/-- The signed double area of the projection of the triangle along the axis. -/
def area (a b x : Fin 3 → ℝ) : ℝ := turn a b + turn b x + turn x a

lemma pl_axisPt (d : ℝ) : pl a b x (axisPt d) = pl a b x (axisPt 0) + d * area a b x := by
  simp only [pl, area, turn, det₃, axisPt, Pi.sub_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
  ring

lemma pl_beyond (hm : pl a b x m = 0) :
    pl a b x (beyond d m η) = (1 + η) * pl a b x (axisPt d) := by
  have := pl_tri (a := a) (b := b) (x := x) (α := 1 + η) (β := -η) (γ := 0) (by ring)
    (axisPt d) m m
  rw [show (1 + η) • axisPt d + (-η) • m + (0 : ℝ) • m = beyond d m η by unfold beyond; module,
    hm] at this
  linarith

/-- An obstacle away from `[p, axis point]` is avoided by all nearby triangles. -/
theorem cone_disjoint (hO : IsClosed O) (h : Disjoint (segment ℝ p (axisPt d)) O) :
    ∃ ε > 0, ∀ u v m η, dist u p < ε → dist v p < ε → dist m p < ε → 0 < η → η < ε →
      Disjoint (convexHull ℝ {u, v, beyond d m η}) O := by
  have h1 : Disjoint (convexHull ℝ {p, p, axisPt d}) O := by
    rw [show ({p, p, axisPt d} : Set (Fin 3 → ℝ)) = {p, axisPt d} by simp, convexHull_pair]
    exact h
  have h2 := eventually_disjoint_tri hO h1
  have hc : Continuous fun q : (Fin 3 → ℝ) × (Fin 3 → ℝ) × (Fin 3 → ℝ) × ℝ =>
      (q.1, q.2.1, beyond d q.2.2.1 q.2.2.2) := by unfold beyond; fun_prop
  have h3 : Tendsto (fun q : (Fin 3 → ℝ) × (Fin 3 → ℝ) × (Fin 3 → ℝ) × ℝ =>
      (q.1, q.2.1, beyond d q.2.2.1 q.2.2.2)) (𝓝 (p, p, p, 0)) (𝓝 (p, p, axisPt d)) := by
    have := hc.tendsto (p, p, p, 0)
    simpa [beyond] using this
  obtain ⟨ε, hε, h4⟩ := Metric.eventually_nhds_iff.1 (h3.eventually h2)
  refine ⟨ε, hε, fun u v m η hu hv hm h5 h6 => ?_⟩
  exact h4 (y := (u, v, m, η)) (by
    simp only [Prod.dist_eq, max_lt_iff, Real.dist_eq, sub_zero]
    exact ⟨hu, hv, hm, by rwa [abs_of_pos h5]⟩)

/-- The heights where the plane function has a given sign. -/
lemma sign_heights (P : ℝ) {Q σ : ℝ} (hQ : Q ≠ 0) (hσ : σ ≠ 0) :
    ∃ u v : ℝ, u < v ∧ ∀ d ∈ Ioo u v, σ * (P + d * Q) < 0 := by
  rcases lt_or_gt_of_ne (mul_ne_zero hσ hQ) with h | h
  · refine ⟨-(σ * P) / (σ * Q), -(σ * P) / (σ * Q) + 1, by linarith, fun d hd => ?_⟩
    have := hd.1
    rw [div_lt_iff_of_neg h] at this
    linarith
  · refine ⟨-(σ * P) / (σ * Q) - 1, -(σ * P) / (σ * Q), by linarith, fun d hd => ?_⟩
    have := hd.2
    rw [lt_div_iff₀ h] at this
    linarith

/-- **Near each point of the triangle one height serves all small triangles.** -/
theorem exists_cone (hL : NoFlat L) (h : IsDelta L L' a₀ b₀ x₀) (hA : area a₀ b₀ x₀ ≠ 0)
    (hp : p ∈ convexHull ℝ {a₀, b₀, x₀}) : ∃ d, pl a₀ b₀ x₀ (axisPt d) ≠ 0 ∧ ∃ ε > 0,
    ∀ u ∈ convexHull ℝ {a₀, b₀, x₀}, ∀ v ∈ convexHull ℝ {a₀, b₀, x₀},
      ∀ m ∈ convexHull ℝ {a₀, b₀, x₀}, dist u p < ε → dist v p < ε → dist m p < ε →
      ∀ η, 0 < η → η < ε → ∀ e ∈ L.dedges \ {(a₀, b₀)},
        convexHull ℝ {u, v, beyond d m η} ∩ segment ℝ e.1 e.2 ⊆ segment ℝ u v := by
  set T := convexHull ℝ {a₀, b₀, x₀} with hT
  -- an edge that touches the triangle in `p`
  have touch : ∀ {d w}, pl a₀ b₀ x₀ (axisPt d) ≠ 0 →
      (pl a₀ b₀ x₀ w = 0 ∨ pl a₀ b₀ x₀ w * pl a₀ b₀ x₀ (axisPt d) < 0) →
      ∀ u ∈ T, ∀ v ∈ T, ∀ m ∈ T, ∀ η, 0 < η →
        convexHull ℝ {u, v, beyond d m η} ∩ segment ℝ p w ⊆ segment ℝ u v := by
    intro d w hd hw u hu v hv m hm η hη
    rintro z ⟨hz, hz'⟩
    have hc := pl_beyond (d := d) (η := η) (pl_hull hm)
    refine mem_base (pl_hull hu) (pl_hull hv) (by rw [hc]; exact mul_ne_zero (by linarith) hd) hz ?_
    obtain ⟨α, β, γ, h1, h2, h3, h4, rfl⟩ := mem_tri.1 hz
    obtain ⟨α', β', g1, g2, g3, g4⟩ := hz'
    have e1 := pl_tri (a := a₀) (b := b₀) (x := x₀) h4 u v (beyond d m η)
    have e2 := pl_tri (a := a₀) (b := b₀) (x := x₀) (α := α') (β := 0) (γ := β') (by linarith)
      p p w
    rw [show α' • p + (0 : ℝ) • p + β' • w = α' • p + β' • w by module, g4] at e2
    rw [pl_hull hu, pl_hull hv, hc] at e1
    rw [pl_hull hp] at e2
    rcases hw with hw | hw
    · rw [e2, hw]; ring
    · have e3 : γ * (1 + η) * pl a₀ b₀ x₀ (axisPt d) = β' * pl a₀ b₀ x₀ w := by linarith
      have e4 : γ * (1 + η) * (pl a₀ b₀ x₀ (axisPt d)) ^ 2 =
          β' * (pl a₀ b₀ x₀ w * pl a₀ b₀ x₀ (axisPt d)) := by
        linear_combination (pl a₀ b₀ x₀ (axisPt d)) * e3
      have e5 : 0 ≤ γ * (1 + η) * (pl a₀ b₀ x₀ (axisPt d)) ^ 2 := by positivity
      have e6 : β' * (pl a₀ b₀ x₀ w * pl a₀ b₀ x₀ (axisPt d)) ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos g2 hw.le
      have e7 : β' = 0 := (mul_eq_zero.1 (by linarith :
        β' * (pl a₀ b₀ x₀ w * pl a₀ b₀ x₀ (axisPt d)) = 0)).resolve_right hw.ne
      rw [e2, e7]; ring
  -- an interval of heights that serves the touching edge
  obtain ⟨s, t, hst, hside⟩ : ∃ s t : ℝ, s < t ∧ ∀ d ∈ Ioo s t, ∀ e ∈ L.dedges \ {(a₀, b₀)},
      p ∈ segment ℝ e.1 e.2 → ∃ w, segment ℝ e.1 e.2 = segment ℝ p w ∧
        (pl a₀ b₀ x₀ w = 0 ∨ pl a₀ b₀ x₀ w * pl a₀ b₀ x₀ (axisPt d) < 0) := by
    by_cases hex : ∃ f ∈ L.dedges \ {(a₀, b₀)}, p ∈ segment ℝ f.1 f.2
    · obtain ⟨f, hf, hpf⟩ := hex
      -- it is the only one
      have huniq : ∀ e ∈ L.dedges \ {(a₀, b₀)}, p ∈ segment ℝ e.1 e.2 → e = f := by
        intro e he hpe
        by_contra hne
        have hpab : p ∈ segment ℝ a₀ b₀ := h.tri f hf.1 ⟨hp, hpf⟩
        have hab := h.ab
        rcases dedges_meet he.1 h.mem he.2 hpe hpab with h1 | h1 <;>
          rcases dedges_meet hf.1 h.mem hf.2 hpf hpab with h2 | h2
        · refine hne (Prod.ext ?_ (h1.1.symm.trans h2.1))
          have e1 : (e.1, p) ∈ L.dedges := by rw [h1.1]; exact he.1
          have e2 : (f.1, p) ∈ L.dedges := by rw [h2.1]; exact hf.1
          exact dedges_snd_unique e1 e2
        · exact hab (h1.2.symm.trans h2.2)
        · exact hab (h2.2.symm.trans h1.2)
        · refine hne (Prod.ext (h1.1.symm.trans h2.1) ?_)
          have e1 : (p, e.2) ∈ L.dedges := by rw [h1.1]; exact he.1
          have e2 : (p, f.2) ∈ L.dedges := by rw [h2.1]; exact hf.1
          exact dedges_fst_unique e1 e2
      obtain ⟨w, hw⟩ : ∃ w, segment ℝ f.1 f.2 = segment ℝ p w := by
        rcases dedges_meet hf.1 h.mem hf.2 hpf (h.tri f hf.1 ⟨hp, hpf⟩) with h1 | h1
        · exact ⟨f.1, by rw [h1.1, segment_symm]⟩
        · exact ⟨f.2, by rw [h1.1]⟩
      by_cases h0 : pl a₀ b₀ x₀ w = 0
      · exact ⟨0, 1, one_pos, fun d _ e he hpe => ⟨w, by rw [huniq e he hpe, hw], Or.inl h0⟩⟩
      · obtain ⟨s, t, hst, h1⟩ := sign_heights (pl a₀ b₀ x₀ (axisPt 0)) hA h0
        exact ⟨s, t, hst, fun d hd e he hpe => ⟨w, by rw [huniq e he hpe, hw],
          Or.inr (by rw [pl_axisPt]; exact h1 d hd)⟩⟩
    · exact ⟨0, 1, one_pos, fun d _ e he hpe => absurd ⟨e, he, hpe⟩ hex⟩
  -- finitely many heights are blocked by the other edges
  have key : ∀ D : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ)), D.Finite → D ⊆ L.dedges \ {(a₀, b₀)} →
      ∃ X : Set ℝ, X.Finite ∧ ∀ d ∈ Ioo s t, d ∉ X → pl a₀ b₀ x₀ (axisPt d) ≠ 0 → ∃ ε > 0,
        ∀ u ∈ T, ∀ v ∈ T, ∀ m ∈ T, dist u p < ε → dist v p < ε → dist m p < ε →
        ∀ η, 0 < η → η < ε → ∀ e ∈ D,
          convexHull ℝ {u, v, beyond d m η} ∩ segment ℝ e.1 e.2 ⊆ segment ℝ u v := by
    intro D hD
    induction D, hD using Set.Finite.induction_on with
    | empty => exact fun _ => ⟨∅, finite_empty, fun d _ _ _ => ⟨1, one_pos, by simp⟩⟩
    | @insert e D _ _ ih =>
      intro hs
      obtain ⟨X, hX, h1⟩ := ih ((subset_insert _ _).trans hs)
      have he := hs (mem_insert _ _)
      by_cases hpe : p ∈ segment ℝ e.1 e.2
      · refine ⟨X, hX, fun d hd hdX h0 => ?_⟩
        obtain ⟨ε, hε, h2⟩ := h1 d hd hdX h0
        obtain ⟨w, hw, h3⟩ := hside d hd e he hpe
        refine ⟨ε, hε, fun u hu v hv m hm g1 g2 g3 η g4 g5 f hf => ?_⟩
        rcases hf with rfl | hf
        · rw [hw]; exact touch h0 h3 u hu v hv m hm η g4
        · exact h2 u hu v hv m hm g1 g2 g3 η g4 g5 f hf
      · obtain ⟨d₀, h3⟩ := segment_free (hL e he.1) hpe
        refine ⟨insert d₀ X, hX.insert _, fun d hd hdX h0 => ?_⟩
        rw [mem_insert_iff, not_or] at hdX
        obtain ⟨ε, hε, h2⟩ := h1 d hd hdX.2 h0
        obtain ⟨ε', hε', h4⟩ := cone_disjoint (O := segment ℝ e.1 e.2) (by
          rw [← convexHull_pair]
          exact (Set.Finite.isCompact_convexHull (by simp)).isClosed) (h3 d hdX.1)
        refine ⟨min ε ε', lt_min hε hε', fun u hu v hv m hm g1 g2 g3 η g4 g5 f hf => ?_⟩
        rw [lt_min_iff] at g1 g2 g3 g5
        rcases hf with rfl | hf
        · exact fun z hz => absurd hz.2
            (Set.disjoint_left.1 (h4 u v m η g1.2 g2.2 g3.2 g4 g5.2) hz.1)
        · exact h2 u hu v hv m hm g1.1 g2.1 g3.1 η g4 g5.1 f hf
  obtain ⟨X, hX, h1⟩ := key _ (L.dedges_finite.subset diff_subset) subset_rfl
  have hfin : {d | pl a₀ b₀ x₀ (axisPt d) = 0}.Finite := by
    refine Set.Subsingleton.finite fun d hd d' hd' => ?_
    rw [mem_setOf_eq, pl_axisPt] at hd hd'
    exact mul_right_cancel₀ hA (by linarith)
  obtain ⟨d, hd, hd'⟩ := ((Ioo_infinite hst).diff (hX.union hfin)).nonempty
  rw [mem_union, not_or] at hd'
  exact ⟨d, hd'.2, h1 d hd hd'.1 hd'.2⟩

/-! ## Inserting a point on a negatively turning edge -/

/-- **A point inserted on a negatively turning edge** does not change the closed braid: throw the edge
by a fan that is cut in this point. -/
theorem cls_flat_bad (hL : NoFlat L) (h : IsDelta L L' a b x) (hx : x ∈ openSegment ℝ a b)
    (h0 : turn a b < 0) : Cls L L' := by
  obtain ⟨l, L₁, hl, hg⟩ := exists_throw (O := ∅) (W := {x}) (Y := ∅) (Z := ∅) (X := ∅) hL h.mem h0
    leaves_empty (finite_singleton x) finite_empty finite_empty (by simp) finite_empty
  obtain ⟨κ, k0, k1, rfl⟩ := pt_of_seg (openSegment_subset_segment ℝ _ _ hx)
  have k0' : 0 < κ := lt_of_le_of_ne k0 (by rintro rfl; exact h.ca pt_zero)
  have k1' : κ < 1 := lt_of_le_of_ne k1 (by rintro rfl; exact h.cb_ne pt_one)
  have hax : turn a (pt a b κ) < 0 := by
    have := turn_pt a b 0 κ
    rw [pt_zero] at this; rw [this]; nlinarith
  have hxb : turn (pt a b κ) b < 0 := by
    have := turn_pt a b κ 1
    rw [pt_one] at this; rw [this]; nlinarith
  have hok := hl.ok
  obtain ⟨l₁, l₂, rfl, o₁, o₂⟩ := FanOK.split (a := a) (κ := 0) (μ := κ) zero_le_one
    (by rw [pt_zero]; exact hok) (hg.cut κ k0' k1' rfl) h0
  rw [pt_zero] at o₁
  have dd := (o₁.of_append hok).2
  have offs : ∀ e ∈ L.dedges, e ≠ (a, b) → FanOff (segment ℝ e.1 e.2) a l₁ ∧
      FanOff (segment ℝ e.1 e.2) (pt a b κ) l₂ := fun e he hne => (hl.off e he hne).of_append o₁
  have nL' := noFlat_delta h hL hax.ne hxb.ne
  obtain ⟨M, t₁⟩ := Throw.exists_link h.ac hax o₁ (fun e he hne => by
    rcases h.cases he with he | rfl | rfl
    · exact (offs e he.1 he.2).1
    · exact absurd rfl hne
    · have := FanOK.off_of_ends (a := a) (b := pt a b κ) (S := segment ℝ (pt a b κ) b) hax
        (l := l₁) le_rfl zero_le_one (by rw [pt_zero]; exact o₁) (by
          rw [pt_zero]
          rintro z ⟨hz, hz'⟩
          obtain ⟨y, y0, y1, rfl⟩ : ∃ y, κ ≤ y ∧ y ≤ 1 ∧ z = pt a b y := exists_pt hz' k1
          have := (fan_line' (a := a) (b := b) (κ := 0) (κ' := κ) h0 k0
            (by rw [pt_zero]; exact o₁) y (by rw [pt_zero]; exact hz)).2
          right; rw [mem_singleton_iff, le_antisymm this y0])
      rwa [pt_zero] at this)
  have nxb : ((pt a b κ, b) : (Fin 3 → ℝ) × (Fin 3 → ℝ)) ≠ (a, pt a b κ) := fun e =>
    h.ca (congrArg Prod.fst e)
  obtain ⟨B, t₂⟩ := Throw.exists_link (L := M) (a := pt a b κ) (b := b)
    (by rw [t₁.eq]; exact Or.inl ⟨h.cb, nxb⟩) hxb o₂ (fun e he hne => by
      rw [t₁.eq] at he
      rcases he with ⟨he, he'⟩ | he
      · rcases h.cases he with he | rfl | rfl
        · exact (offs e he.1 he.2).2
        · exact absurd rfl he'
        · exact absurd rfl hne
      · exact o₂.off_of_start fun z hz => dd ⟨fanEdges_sub e he hz.2, hz.1⟩)
  refine ((hl.cls hL).trans (cls_same ?_)).trans
    ((t₁.cls nL').trans (t₂.cls (t₁.noFlat nL'))).symm
  have n1 : ∀ e ∈ L.dedges \ {(a, b)}, e ≠ (a, pt a b κ) ∧ e ≠ (pt a b κ, b) := fun e he => by
    have := h.not_mem_ax e he.1 he.2
    constructor <;> rintro rfl
    · exact this.1 rfl
    · exact this.2 rfl
  have n2 : ((pt a b κ, b) : (Fin 3 → ℝ) × (Fin 3 → ℝ)) ∉ fanEdges a l₁ := fun h' => by
    have := o₁.edge_pos _ h'; simp only at this; linarith
  rw [t₂.eq, t₁.eq, h.eq, hl.eq, fanEdges_append o₁]
  ext e
  simp only [mem_union, mem_diff, mem_insert_iff, mem_singleton_iff]
  constructor
  · rintro (h3 | h3 | h3)
    · exact Or.inl ⟨Or.inl ⟨Or.inl h3, (n1 e h3).1⟩, (n1 e h3).2⟩
    · exact Or.inl ⟨Or.inr h3, fun h' => n2 (h' ▸ h3)⟩
    · exact Or.inr h3
  · rintro (⟨⟨h3 | rfl | rfl, h4⟩ | h3, h5⟩ | h3)
    · exact Or.inl h3
    · exact absurd rfl h4
    · exact absurd rfl h5
    · exact Or.inr (Or.inl h3)
    · exact Or.inr (Or.inr h3)

/-- **A point inserted on an edge** does not change the closed braid. -/
theorem cls_flat (hL : NoFlat L) (h : IsDelta L L' a b x) (hx : x ∈ openSegment ℝ a b) :
    Cls L L' := by
  rcases lt_or_gt_of_ne (hL _ h.mem) with h0 | h0
  · exact cls_flat_bad hL h hx h0
  · simp only at h0
    obtain ⟨κ, k0, k1, rfl⟩ := pt_of_seg (openSegment_subset_segment ℝ _ _ hx)
    have k0' : 0 < κ := lt_of_le_of_ne k0 (by rintro rfl; exact h.ca pt_zero)
    have k1' : κ < 1 := lt_of_le_of_ne k1 (by rintro rfl; exact h.cb_ne pt_one)
    refine cls_all_good hL h h0 ?_ ?_
    · have := turn_pt a b 0 κ
      rw [pt_zero] at this; rw [this]; nlinarith
    · have := turn_pt a b κ 1
      rw [pt_one] at this; rw [this]; nlinarith

/-! ## All cases -/

/-- A weighted mean of two numbers, the first negative, is negative for small weights. -/
lemma exists_weight {A C A' C' : ℝ} (hA : A < 0) (hA' : A' < 0) : ∃ δ : ℝ, 0 < δ ∧ δ < 1 / 2 ∧
    (1 - 2 * δ) * A + δ * C < 0 ∧ (1 - 2 * δ) * A' + δ * C' < 0 := by
  have h1 : ∀ A C : ℝ, A < 0 → ∀ᶠ δ in 𝓝[>] (0 : ℝ), (1 - 2 * δ) * A + δ * C < 0 := by
    intro A C hA
    have hc : Continuous fun δ : ℝ => (1 - 2 * δ) * A + δ * C := by fun_prop
    exact nhdsWithin_le_nhds (hc.continuousAt.eventually_lt continuousAt_const (by simpa using hA))
  obtain ⟨δ, ⟨h2, h3⟩, h4⟩ := (((h1 A C hA).and (h1 A' C' hA')).and
    (Ioo_mem_nhdsGT (show (0 : ℝ) < 1 / 2 by norm_num))).exists
  exact ⟨δ, h4.1, h4.2, h2, h3⟩

lemma ball_hull {ε : ℝ} (ha : dist a p < ε) (hb : dist b p < ε) (hx : dist x p < ε)
    (hm : m ∈ convexHull ℝ {a, b, x}) : dist m p < ε := by
  have : convexHull ℝ {a, b, x} ⊆ Metric.ball p ε := by
    refine convexHull_min ?_ (convex_ball p ε)
    rintro z (rfl | rfl | rfl) <;> assumption
  exact this hm

/-- **Two links related by a Δ-move have the same closed braid**, when no edge has turn `0` and the
triangle is not parallel to the axis. -/
theorem cls_delta (hL : NoFlat L) (hL' : NoFlat L') (h : IsDelta L L' a₀ b₀ x₀)
    (hF₀ : Frame a₀ b₀ x₀) (hA : area a₀ b₀ x₀ ≠ 0) : Cls L L' := by
  set T := convexHull ℝ {a₀, b₀, x₀} with hT
  have hTc : Convex ℝ T := convex_convexHull ℝ _
  have flat_of : ∀ {M}, Inside (L.dedges \ {(a₀, b₀)}) T M → NoFlat M := fun h e he => (h e he).1
  have old : ∀ {e : (Fin 3 → ℝ) × (Fin 3 → ℝ)}, e ∈ L.dedges \ {(a₀, b₀)} → e ∈ L.dedges :=
    fun h => h.1
  refine h.induction_small (N := L.dedges \ {(a₀, b₀)}) (T := T) cls_equivalence hTc
    (Set.Finite.isCompact_convexHull (by simp)) ?_ ?_ ?_ ?_ hull₁ hull₂ hull₃ hF₀
  · exact fun M M' a b x hM _ _ _ hx hd => cls_flat (flat_of hM) hd hx
  · intro p hp
    obtain ⟨d, hd, ε, hε, hcone⟩ := exists_cone hL h hA hp
    refine ⟨Metric.ball p ε, Metric.ball_mem_nhds p hε, ?_⟩
    intro M M' a b x hM hM' ha hb hx ha' hb' hx' hF hδ
    have nM := flat_of hM
    have nM' := flat_of hM'
    have t0 : turn a b ≠ 0 := nM _ hδ.mem
    have t1 : turn a x ≠ 0 := nM' _ hδ.ac
    have t2 : turn x b ≠ 0 := nM' _ hδ.cb
    have sub : convexHull ℝ {a, b, x} ⊆ T := hull_sub ha hb hx
    -- every point of the triangle gives an apex that sees it
    have sees : ∀ m ∈ convexHull ℝ {a, b, x}, Sees M a b x (beyond d m (ε / 2)) := by
      intro m hm
      have hmT := sub hm
      have hmε := ball_hull ha' hb' hx' hm
      have hc : pl a₀ b₀ x₀ (beyond d m (ε / 2)) ≠ 0 := by
        rw [pl_beyond (pl_hull hmT)]; exact mul_ne_zero (by linarith) hd
      have gen : ∀ u v, u ∈ T → v ∈ T → dist u p < ε → dist v p < ε → ∀ e ∈ M.dedges,
          convexHull ℝ {u, v, beyond d m (ε / 2)} ∩ segment ℝ e.1 e.2 ⊆ segment ℝ u v := by
        intro u v hu hv hu' hv' e he
        rcases (hM e he).2 with h1 | ⟨h1, h2⟩
        · exact hcone u hu v hv m hmT hu' hv' hmε _ (half_pos hε) (half_lt_self hε) e h1
        · exact fun z hz => mem_base (pl_hull hu) (pl_hull hv) hc hz.1
            (pl_hull (hTc.segment_subset h1 h2 hz.2))
      refine ⟨fun h0 => ?_, fun e he _ => gen a b ha hb ha' hb' e he,
        fun e he _ => gen a x ha hx ha' hx' e he, fun e he _ => gen x b hx hb hx' hb' e he⟩
      have hba : b - a ≠ 0 := fun h => by
        have := (hF 1 0 (by rw [h]; module)).1; exact one_ne_zero this
      rcases det_zero hba h0 with ⟨κ, e⟩ | ⟨κ, μ, e⟩
      · have := (hF κ (-1) (by rw [e]; module)).2
        norm_num at this
      · refine hc ?_
        have e' : beyond d m (ε / 2) = (1 - κ - μ) • a + κ • b + μ • x := by
          rw [sub_eq_iff_eq_add.1 e]; module
        rw [e', pl_tri (by ring), pl_hull ha, pl_hull hb, pl_hull hx]; ring
    have hη : 0 < ε / 2 := half_pos hε
    rcases lt_or_gt_of_ne t0 with t0 | t0
    · rcases lt_or_gt_of_ne t1 with t1 | t1
      · -- the first new edge turns negatively: `m` near `a`
        obtain ⟨δ, δ0, δ1, w1, w2⟩ := exists_weight (C := turn b x) (C' := turn x b) t1 t0
        set m := (1 - 2 * δ) • a + δ • b + δ • x with hm
        have hmT : m ∈ convexHull ℝ {a, b, x} :=
          mem_tri.2 ⟨1 - 2 * δ, δ, δ, by linarith, δ0.le, δ0.le, by ring, rfl⟩
        refine cls_cone_left nM hδ hF (sees m hmT) t0 t1 t2 ?_ ?_ ?_
        · rw [turn_beyond]
          have : turn a m = δ * (turn a b + turn a x) := by
            simp only [hm, turn, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
          rw [this]
          have : δ * (turn a b + turn a x) < 0 := mul_neg_of_pos_of_neg δ0 (by linarith)
          nlinarith
        · rw [beyond_turn]
          have : turn m x = (1 - 2 * δ) * turn a x + δ * turn b x := by
            simp only [hm, turn, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
          rw [this]; nlinarith
        · rw [beyond_turn]
          have : turn m b = (1 - 2 * δ) * turn a b + δ * turn x b := by
            simp only [hm, turn, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
          rw [this]; nlinarith
      · rcases lt_or_gt_of_ne t2 with t2 | t2
        · -- only the second one does: `m` near `b`
          obtain ⟨δ, δ0, δ1, w1, w2⟩ := exists_weight (C := turn a x) (C' := turn x a) t0 t2
          set m := δ • a + (1 - 2 * δ) • b + δ • x with hm
          have hmT : m ∈ convexHull ℝ {a, b, x} :=
            mem_tri.2 ⟨δ, 1 - 2 * δ, δ, δ0.le, by linarith, δ0.le, by ring, rfl⟩
          refine cls_cone_right nM hδ hF (sees m hmT) t0 t1 t2 ?_ ?_ ?_
          · rw [turn_beyond]
            have : turn a m = (1 - 2 * δ) * turn a b + δ * turn a x := by
              simp only [hm, turn, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
            rw [this]; nlinarith
          · rw [turn_beyond]
            have : turn x m = (1 - 2 * δ) * turn x b + δ * turn x a := by
              simp only [hm, turn, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
            rw [this]; nlinarith
          · rw [beyond_turn]
            have : turn m b = δ * (turn a b + turn x b) := by
              simp only [hm, turn, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
            rw [this]
            have : δ * (turn a b + turn x b) < 0 := mul_neg_of_pos_of_neg δ0 (by linarith)
            nlinarith
        · exact cls_throw nM hδ t0 t1 t2
    · rcases lt_or_gt_of_ne t1 with t1 | t1 <;> rcases lt_or_gt_of_ne t2 with t2 | t2
      · exact cls_over nM hδ t0 t1 t2
      · exact cls_left nM hδ t0 t1 t2
      · exact cls_right nM hδ t0 t1 t2
      · exact cls_all_good nM hδ t0 t1 t2
  · intro e he
    refine ⟨hL e he, ?_⟩
    by_cases h' : e = (a₀, b₀)
    · right; rw [h']; exact ⟨hull₁, hull₂⟩
    · exact Or.inl ⟨he, h'⟩
  · intro e he
    refine ⟨hL' e he, ?_⟩
    rcases h.cases he with he | rfl | rfl
    · exact Or.inl he
    · exact Or.inr ⟨hull₁, hull₃⟩
    · exact Or.inr ⟨hull₃, hull₂⟩

end QOU.MathlibExt.PL
