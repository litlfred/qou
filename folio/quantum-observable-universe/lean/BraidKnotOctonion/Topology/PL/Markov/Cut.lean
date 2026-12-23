/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.ConnectedSum.Reverse
import BraidKnotOctonion.Topology.PL.ConnectedSum.Triangle

set_option autoImplicit false

/-!
# Cutting a Δ-move into two

A Δ-move replaces the edge `(a, b)` by `(a, x), (x, b)` across the triangle `a, b, x`. Cut the
triangle from one of its corners to a point `y` of the opposite side. Then the Δ-move is a
composite of Δ-moves across the two halves, up to inserting `y` on an edge.

## What is a DEFINITION here

* `Frame a b x` : `b - a` and `x - a` are linearly independent, so the triangle is not flat.

## What is a THEOREM here

* `Frame.bary_unique` : barycentric coordinates in the triangle are unique.
* `IsDelta.cut_a`, `IsDelta.cut_b`, `IsDelta.cut_x` : **the three cuts**, from `a`, `b` and `x`.
* `IsDelta.cut_x'` : the cut from `x` with its new side in the other direction.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

variable {E : Type*} [AddCommGroup E] [Module ℝ E] {a b x y z : E}

/-- The triangle `a, b, x` is not flat. -/
def Frame (a b x : E) : Prop := ∀ u v : ℝ, u • (b - a) + v • (x - a) = 0 → u = 0 ∧ v = 0

namespace Frame

/-- **Barycentric coordinates are unique.** -/
lemma bary_unique (h : Frame a b x) {α β γ α' β' γ' : ℝ} (h1 : α + β + γ = 1)
    (h2 : α' + β' + γ' = 1) (e : α • a + β • b + γ • x = α' • a + β' • b + γ' • x) :
    α = α' ∧ β = β' ∧ γ = γ' := by
  obtain ⟨h3, h4⟩ := h (β - β') (γ - γ') (by
    have h5 : α = 1 - β - γ := by linarith
    have h6 : α' = 1 - β' - γ' := by linarith
    rw [h5, h6] at e
    rw [← sub_eq_zero.2 e]; module)
  refine ⟨by linarith, by linarith, by linarith⟩

lemma swap (h : Frame a b x) : Frame a x b := fun u v e =>
  (h v u (by rw [add_comm]; exact e)).symm

lemma rot (h : Frame a b x) : Frame b x a := fun u v e => by
  have := h (-u - v) u (by rw [← e]; module)
  exact ⟨this.2, by linarith [this.1, this.2]⟩

lemma ne (h : Frame a b x) : a ≠ b := fun e => by
  have := (h 1 0 (by rw [e]; simp)).1; norm_num at this

/-- A half of the triangle, cut from `a` to a point of `[b, x]`, is not flat. -/
lemma cut (h : Frame a b x) {s : ℝ} (hs : s ≠ 0) : Frame a b ((1 - s) • b + s • x) := fun u v e => by
  have := h (u + v * (1 - s)) (v * s) (by rw [← e]; module)
  have hv : v = 0 := (mul_eq_zero.1 this.2).resolve_right hs
  refine ⟨?_, hv⟩
  have h1 := this.1; rw [hv] at h1; linarith

/-- The other half. -/
lemma cut' (h : Frame a b x) {s : ℝ} (hs : s ≠ 1) : Frame a ((1 - s) • b + s • x) x := by
  have := (h.swap.cut (s := 1 - s) (sub_ne_zero.2 hs.symm)).swap
  rwa [show (1 - (1 - s)) • x + (1 - s) • b = (1 - s) • b + s • x by module] at this

/-! The halves of the cuts from `b` and from `x`. -/

lemma cut_b₁ (h : Frame a b x) {s : ℝ} (hs : s ≠ 0) : Frame a b ((1 - s) • a + s • x) :=
  fun u v e => by
    have := h u (v * s) (by rw [← e]; module)
    exact ⟨this.1, (mul_eq_zero.1 this.2).resolve_right hs⟩

lemma cut_b₂ (h : Frame a b x) {s : ℝ} (hs : s ≠ 1) : Frame ((1 - s) • a + s • x) b x :=
  fun u v e => by
    have h2 := h u (v * (1 - s) - u * s) (by rw [← e]; module)
    refine ⟨h2.1, ?_⟩
    have h3 := h2.2
    rw [h2.1, zero_mul, sub_zero] at h3
    exact (mul_eq_zero.1 h3).resolve_right (sub_ne_zero.2 hs.symm)

lemma cut_x₁ (h : Frame a b x) {s : ℝ} (hs : s ≠ 0) : Frame a ((1 - s) • a + s • b) x :=
  fun u v e => by
    have := h (u * s) v (by rw [← e]; module)
    exact ⟨(mul_eq_zero.1 this.1).resolve_right hs, this.2⟩

lemma cut_x₂ (h : Frame a b x) {s : ℝ} (hs : s ≠ 1) : Frame x b ((1 - s) • a + s • b) :=
  fun u v e => by
    have h2 := h (u + v * s) (-u - v) (by rw [← e]; module)
    have h3 : v * (1 - s) = 0 := by linarith [h2.1, h2.2]
    have hv := (mul_eq_zero.1 h3).resolve_right (sub_ne_zero.2 hs.symm)
    exact ⟨by linarith [h2.2], hv⟩

lemma cut_x₃ (h : Frame a b x) {s : ℝ} (hs : s ≠ 1) : Frame ((1 - s) • a + s • b) b x :=
  fun u v e => by
    have h2 := h (u * (1 - s) - v * s) v (by rw [← e]; module)
    have h3 := h2.1
    rw [h2.2, zero_mul, sub_zero] at h3
    exact ⟨(mul_eq_zero.1 h3).resolve_right (sub_ne_zero.2 hs.symm), h2.2⟩

lemma cut_x₄ (h : Frame a b x) {s : ℝ} (hs : s ≠ 0) : Frame a x ((1 - s) • a + s • b) :=
  (h.cut_x₁ hs).swap

end Frame

lemma mem_openSegment_of {s : ℝ} (h0 : 0 < s) (h1 : s < 1) (a b : E) :
    (1 - s) • a + s • b ∈ openSegment ℝ a b := ⟨1 - s, s, by linarith, h0, by ring, rfl⟩

lemma mem_tri {a b c x : E} : x ∈ convexHull ℝ {a, b, c} ↔
    ∃ α β γ : ℝ, 0 ≤ α ∧ 0 ≤ β ∧ 0 ≤ γ ∧ α + β + γ = 1 ∧ α • a + β • b + γ • c = x := by
  rw [mem_triangle]
  constructor
  · rintro ⟨r, s, hr, hs, hrs, rfl⟩
    exact ⟨1 - r - s, r, s, by linarith, hr, hs, by ring, by module⟩
  · rintro ⟨α, β, γ, h1, h2, h3, h4, rfl⟩
    refine ⟨β, γ, h2, h3, by linarith, ?_⟩
    obtain rfl : α = 1 - β - γ := by linarith
    module

lemma mem_seg {a b x : E} : x ∈ segment ℝ a b ↔
    ∃ α β : ℝ, 0 ≤ α ∧ 0 ≤ β ∧ α + β = 1 ∧ α • a + β • b = x := Iff.rfl

namespace PolygonalLink

variable {L L' : PolygonalLink ℝ E}

/-- A Δ-move across a triangle that is not flat. -/
theorem exists_isDelta_of_frame (hab : (a, b) ∈ L.dedges) (h : Frame a b x)
    (hT : ∀ e ∈ L.dedges, convexHull ℝ {a, b, x} ∩ segment ℝ e.1 e.2 ⊆ segment ℝ a b) :
    ∃ L', IsDelta L L' a b x := by
  have hs : segment ℝ a x ∩ segment ℝ x b ⊆ {x} := by
    rintro z ⟨⟨α, γ, h1, h2, h3, h4⟩, ⟨γ', β, h1', h2', h3', h4'⟩⟩
    have := h.bary_unique (α := α) (β := 0) (γ := γ) (α' := 0) (β' := β) (γ' := γ')
      (by linarith) (by linarith) (by
        rw [zero_smul, zero_smul, add_zero, zero_add, add_comm (β • b), h4, h4'])
    have hγ : γ = 1 := by linarith [this.1]
    rw [mem_singleton_iff, ← h4, hγ, this.1]; module
  obtain ⟨L', -, h'⟩ := L.exists_isDelta hab h.swap.ne.symm h.rot.ne.symm hs hT
  exact ⟨L', h'⟩

/-- Inserting a point of an edge, as a Δ-replacement. -/
theorem exists_isDelta_flat (hab : (a, b) ∈ L.dedges) (hc : x ∈ openSegment ℝ a b) :
    ∃ L', IsDelta L L' a b x := by
  obtain ⟨hca, hcb, hseg⟩ := openSegment_facts (dedges_ne hab) hc
  obtain ⟨L', -, h'⟩ := L.exists_isDelta hab hca hcb hseg (fun _ _ => by
    rintro z ⟨hz, -⟩
    refine convexHull_min ?_ (convex_segment a b) hz
    rintro x (rfl | rfl | rfl)
    · exact left_mem_segment ℝ _ _
    · exact right_mem_segment ℝ _ _
    · exact openSegment_subset_segment ℝ _ _ hc)
  exact ⟨L', h'⟩

/-- The edges of `L'` : an edge of `L` other than `(a, b)`, or a new one. -/
lemma IsDelta.cases (h : IsDelta L L' a b x) {e : E × E} (he : e ∈ L'.dedges) :
    (e ∈ L.dedges ∧ e ≠ (a, b)) ∨ e = (a, x) ∨ e = (x, b) := by
  rw [h.eq] at he
  exact he

/-- An old edge meets the triangle only in an end of `[a, b]`. -/
lemma IsDelta.meet (h : IsDelta L L' a b x) {e : E × E} (he : e ∈ L.dedges) (hne : e ≠ (a, b))
    (hz : z ∈ convexHull ℝ {a, b, x}) (hz' : z ∈ segment ℝ e.1 e.2) : z = a ∨ z = b := by
  rcases dedges_meet he h.mem hne hz' (h.tri e he ⟨hz, hz'⟩) with h1 | h1
  · exact Or.inl h1.2
  · exact Or.inr h1.2

lemma IsDelta.not_mem_ax (h : IsDelta L L' a b x) (e : E × E) (he : e ∈ L.dedges)
    (hne : e ≠ (a, b)) : e.1 ≠ a ∧ e.2 ≠ b := by
  obtain ⟨u, v⟩ := e
  constructor
  · rintro rfl; exact hne (by rw [dedges_fst_unique he h.mem])
  · rintro rfl; exact hne (by rw [dedges_snd_unique he h.mem])

/-- **The cut from `a`** to a point `y` of `(b, x)`. -/
theorem IsDelta.cut_a (h : IsDelta L L' a b x) (hF : Frame a b x) {s : ℝ} (h0 : 0 < s)
    (h1 : s < 1) : ∃ M M', IsDelta L M a b ((1 - s) • b + s • x) ∧
      IsDelta M M' a ((1 - s) • b + s • x) x ∧ IsDelta L' M' x b ((1 - s) • b + s • x) := by
  set y := (1 - s) • b + s • x with hy
  have sub : convexHull ℝ {a, b, y} ⊆ convexHull ℝ {a, b, x} := by
    intro z hz
    obtain ⟨α, β, γ, a1, a2, a3, a4, rfl⟩ := mem_tri.1 hz
    exact mem_tri.2 ⟨α, β + γ * (1 - s), γ * s, a1, by nlinarith, by positivity, by linarith,
      by rw [hy]; module⟩
  have sub' : convexHull ℝ {a, y, x} ⊆ convexHull ℝ {a, b, x} := by
    intro z hz
    obtain ⟨α, β, γ, a1, a2, a3, a4, rfl⟩ := mem_tri.1 hz
    exact mem_tri.2 ⟨α, β * (1 - s), γ + β * s, a1, by nlinarith, by positivity, by linarith,
      by rw [hy]; module⟩
  obtain ⟨M, hM⟩ := exists_isDelta_of_frame h.mem (hF.cut h0.ne')
    (fun e he z hz => h.tri e he ⟨sub hz.1, hz.2⟩)
  have hF' : Frame a y x := hF.cut' h1.ne
  obtain ⟨M', hM'⟩ := exists_isDelta_of_frame hM.ac hF' (by
    rintro e he z ⟨hz, hz'⟩
    obtain ⟨α, β, γ, a1, a2, a3, a4, e1⟩ := mem_tri.1 hz
    rcases hM.cases he with ⟨he, hne⟩ | rfl | rfl
    · rcases h.meet he hne (sub' hz) hz' with h6 | h6
      · rw [h6]; exact left_mem_segment ℝ _ _
      · exfalso
        have := hF.bary_unique (α := α) (β := β * (1 - s)) (γ := γ + β * s) (α' := 0) (β' := 1)
          (γ' := 0) (by linarith) (by norm_num) (calc _ = z := by rw [← e1]; module
            _ = _ := by rw [h6]; module)
        nlinarith [this.2.1]
    · exact hz'
    · obtain ⟨μ, ν, b1, b2, b3, e2⟩ := hz'
      have := hF.bary_unique (α := α) (β := β * (1 - s)) (γ := γ + β * s) (α' := 0)
        (β' := μ * (1 - s) + ν) (γ' := μ * s) (by linarith) (by linarith)
        (by rw [← e1] at e2
            rw [show α • a + (β * (1 - s)) • b + (γ + β * s) • x =
              α • a + β • ((1 - s) • b + s • x) + γ • x by module, ← e2]; module)
      have hν : ν = 0 := by nlinarith [this.1, this.2.1, this.2.2]
      have hμ : μ = 1 := by linarith
      rw [← e2, hν, hμ]
      simp only [one_smul, zero_smul, add_zero]
      exact right_mem_segment ℝ _ _)
  have hyo : y ∈ openSegment ℝ x b := by
    rw [openSegment_symm]; exact mem_openSegment_of h0 h1 b x
  obtain ⟨M'', hM''⟩ := exists_isDelta_flat h.cb hyo
  refine ⟨M, M', hM, hM', hM''.mem, hM''.tri, ?_⟩
  have key : ∀ e ∈ L.dedges, e ≠ (a, b) → e ≠ (a, y) ∧ e ≠ (x, b) := fun e he hne =>
    ⟨fun h' => (h.not_mem_ax e he hne).1 (by rw [h']), fun h' => (h.not_mem_ax e he hne).2 (by rw [h'])⟩
  have n1 : ((y, b) : E × E) ≠ (a, y) := fun e => hM.ca (congrArg Prod.fst e)
  have n2 : ((a, x) : E × E) ≠ (x, b) := fun e => h.ca (congrArg Prod.fst e).symm
  rw [hM'.eq, hM.eq, h.eq]
  ext e
  have := key e
  simp only [mem_union, mem_diff, mem_insert_iff, mem_singleton_iff]
  constructor
  · rintro (⟨⟨h2, h3⟩ | rfl | rfl, h4⟩ | rfl | rfl)
    · exact Or.inl ⟨Or.inl ⟨h2, h3⟩, (this h2 h3).2⟩
    · exact absurd rfl h4
    · exact Or.inr (Or.inr rfl)
    · exact Or.inl ⟨Or.inr (Or.inl rfl), n2⟩
    · exact Or.inr (Or.inl rfl)
  · rintro (⟨⟨h2, h3⟩ | rfl | rfl, h4⟩ | rfl | rfl)
    · exact Or.inl ⟨Or.inl ⟨h2, h3⟩, (this h2 h3).1⟩
    · exact Or.inr (Or.inl rfl)
    · exact absurd rfl h4
    · exact Or.inr (Or.inr rfl)
    · exact Or.inl ⟨Or.inr (Or.inr rfl), n1⟩

/-- **The cut from `b`** to a point `y` of `(a, x)`. -/
theorem IsDelta.cut_b (h : IsDelta L L' a b x) (hF : Frame a b x) {s : ℝ} (h0 : 0 < s)
    (h1 : s < 1) : ∃ M M', IsDelta L M a b ((1 - s) • a + s • x) ∧
      IsDelta M M' ((1 - s) • a + s • x) b x ∧ IsDelta L' M' a x ((1 - s) • a + s • x) := by
  set y := (1 - s) • a + s • x with hy
  have sub : convexHull ℝ {a, b, y} ⊆ convexHull ℝ {a, b, x} := by
    intro z hz
    obtain ⟨α, β, γ, a1, a2, a3, a4, rfl⟩ := mem_tri.1 hz
    exact mem_tri.2 ⟨α + γ * (1 - s), β, γ * s, by nlinarith, a2, by positivity, by linarith,
      by rw [hy]; module⟩
  have sub' : convexHull ℝ {y, b, x} ⊆ convexHull ℝ {a, b, x} := by
    intro z hz
    obtain ⟨α, β, γ, a1, a2, a3, a4, rfl⟩ := mem_tri.1 hz
    exact mem_tri.2 ⟨α * (1 - s), β, γ + α * s, by nlinarith, a2, by positivity, by linarith,
      by rw [hy]; module⟩
  have hF1 : Frame a b y := hF.cut_b₁ h0.ne'
  obtain ⟨M, hM⟩ := exists_isDelta_of_frame h.mem hF1
    (fun e he z hz => h.tri e he ⟨sub hz.1, hz.2⟩)
  have hF' : Frame y b x := hF.cut_b₂ h1.ne
  obtain ⟨M', hM'⟩ := exists_isDelta_of_frame hM.cb hF' (by
    rintro e he z ⟨hz, hz'⟩
    obtain ⟨α, β, γ, a1, a2, a3, a4, e1⟩ := mem_tri.1 hz
    rcases hM.cases he with ⟨he, hne⟩ | rfl | rfl
    · rcases h.meet he hne (sub' hz) hz' with h6 | h6
      · exfalso
        have := hF.bary_unique (α := α * (1 - s)) (β := β) (γ := γ + α * s) (α' := 1) (β' := 0)
          (γ' := 0) (by linarith) (by norm_num) (calc _ = z := by rw [← e1, hy]; module
            _ = _ := by rw [h6]; module)
        nlinarith [this.1]
      · rw [h6]; exact right_mem_segment ℝ _ _
    · obtain ⟨μ, ν, b1, b2, b3, e2⟩ := hz'
      have := hF.bary_unique (α := α * (1 - s)) (β := β) (γ := γ + α * s)
        (α' := μ + ν * (1 - s)) (β' := 0) (γ' := ν * s) (by linarith) (by linarith)
        (by rw [← e1] at e2
            rw [show (α * (1 - s)) • a + β • b + (γ + α * s) • x =
              α • ((1 - s) • a + s • x) + β • b + γ • x by module, ← e2]; module)
      have hμ : μ = 0 := by nlinarith [this.1, this.2.1, this.2.2]
      have hν : ν = 1 := by linarith
      rw [← e2, hν, hμ]
      simp only [one_smul, zero_smul, zero_add]
      exact left_mem_segment ℝ _ _
    · exact hz')
  have hyo : y ∈ openSegment ℝ a x := mem_openSegment_of h0 h1 a x
  obtain ⟨M'', hM''⟩ := exists_isDelta_flat h.ac hyo
  refine ⟨M, M', hM, hM', hM''.mem, hM''.tri, ?_⟩
  have key : ∀ e ∈ L.dedges, e ≠ (a, b) → e ≠ (y, b) ∧ e ≠ (a, x) := fun e he hne =>
    ⟨fun h' => (h.not_mem_ax e he hne).2 (by rw [h']), fun h' => (h.not_mem_ax e he hne).1 (by rw [h'])⟩
  have n1 : ((a, y) : E × E) ≠ (y, b) := fun e => hM.ca (congrArg Prod.fst e).symm
  have n2 : ((x, b) : E × E) ≠ (a, x) := fun e => h.ca (congrArg Prod.fst e)
  rw [hM'.eq, hM.eq, h.eq]
  ext e
  have := key e
  simp only [mem_union, mem_diff, mem_insert_iff, mem_singleton_iff]
  constructor
  · rintro (⟨⟨h2, h3⟩ | rfl | rfl, h4⟩ | rfl | rfl)
    · exact Or.inl ⟨Or.inl ⟨h2, h3⟩, (this h2 h3).2⟩
    · exact Or.inr (Or.inl rfl)
    · exact absurd rfl h4
    · exact Or.inr (Or.inr rfl)
    · exact Or.inl ⟨Or.inr (Or.inr rfl), n2⟩
  · rintro (⟨⟨h2, h3⟩ | rfl | rfl, h4⟩ | rfl | rfl)
    · exact Or.inl ⟨Or.inl ⟨h2, h3⟩, (this h2 h3).1⟩
    · exact absurd rfl h4
    · exact Or.inr (Or.inr rfl)
    · exact Or.inl ⟨Or.inr (Or.inl rfl), n1⟩
    · exact Or.inr (Or.inl rfl)

/-- **The cut from `x`** to a point `y` of `(a, b)`. -/
theorem IsDelta.cut_x (h : IsDelta L L' a b x) (hF : Frame a b x) {s : ℝ} (h0 : 0 < s)
    (h1 : s < 1) : ∃ M M', IsDelta L M a b ((1 - s) • a + s • b) ∧
      IsDelta M M' a ((1 - s) • a + s • b) x ∧ IsDelta L' M' x b ((1 - s) • a + s • b) := by
  set y := (1 - s) • a + s • b with hy
  have hyo : y ∈ openSegment ℝ a b := mem_openSegment_of h0 h1 a b
  have hya : a ∈ convexHull ℝ {a, b, x} := subset_convexHull ℝ _ (by simp)
  have hyb : b ∈ convexHull ℝ {a, b, x} := subset_convexHull ℝ _ (by simp)
  have hyx : x ∈ convexHull ℝ {a, b, x} := subset_convexHull ℝ _ (by simp)
  have hyy : y ∈ convexHull ℝ {a, b, x} :=
    (convex_convexHull ℝ _).segment_subset hya hyb (openSegment_subset_segment ℝ _ _ hyo)
  have sub : convexHull ℝ {a, y, x} ⊆ convexHull ℝ {a, b, x} :=
    convexHull_min (by rintro z (rfl | rfl | rfl) <;> assumption) (convex_convexHull ℝ _)
  have sub' : convexHull ℝ {x, b, y} ⊆ convexHull ℝ {a, b, x} :=
    convexHull_min (by rintro z (rfl | rfl | rfl) <;> assumption) (convex_convexHull ℝ _)
  obtain ⟨M, hM⟩ := exists_isDelta_flat h.mem hyo
  have hF1 : Frame a y x := hF.cut_x₁ h0.ne'
  have hF2 : Frame x b y := hF.cut_x₂ h1.ne
  obtain ⟨M', hM'⟩ := exists_isDelta_of_frame hM.ac hF1 (by
    rintro e he z ⟨hz, hz'⟩
    obtain ⟨α, β, γ, a1, a2, a3, a4, e1⟩ := mem_tri.1 hz
    rcases hM.cases he with ⟨he, hne⟩ | rfl | rfl
    · rcases h.meet he hne (sub hz) hz' with h6 | h6
      · rw [h6]; exact left_mem_segment ℝ _ _
      · exfalso
        have := hF.bary_unique (α := α + β * (1 - s)) (β := β * s) (γ := γ) (α' := 0) (β' := 1)
          (γ' := 0) (by linarith) (by norm_num) (calc _ = z := by rw [← e1, hy]; module
            _ = _ := by rw [h6]; module)
        nlinarith [this.2.1]
    · exact hz'
    · obtain ⟨μ, ν, b1, b2, b3, e2⟩ := hz'
      have := hF.bary_unique (α := α + β * (1 - s)) (β := β * s) (γ := γ)
        (α' := μ * (1 - s)) (β' := μ * s + ν) (γ' := 0) (by linarith) (by linarith)
        (by rw [← e1] at e2
            rw [show (α + β * (1 - s)) • a + (β * s) • b + γ • x =
              α • a + β • ((1 - s) • a + s • b) + γ • x by module, ← e2]; module)
      have hν : ν = 0 := by nlinarith [this.1, this.2.1, this.2.2]
      have hμ : μ = 1 := by linarith
      rw [← e2, hν, hμ]
      simp only [one_smul, zero_smul, add_zero]
      exact right_mem_segment ℝ _ _)
  obtain ⟨M'', hM''⟩ := exists_isDelta_of_frame h.cb hF2 (by
    rintro e he z ⟨hz, hz'⟩
    obtain ⟨α, β, γ, a1, a2, a3, a4, e1⟩ := mem_tri.1 hz
    rcases h.cases he with ⟨he, hne⟩ | rfl | rfl
    · rcases h.meet he hne (sub' hz) hz' with h6 | h6
      · exfalso
        have := hF.bary_unique (α := γ * (1 - s)) (β := β + γ * s) (γ := α) (α' := 1) (β' := 0)
          (γ' := 0) (by linarith) (by norm_num) (calc _ = z := by rw [← e1, hy]; module
            _ = _ := by rw [h6]; module)
        nlinarith [this.1]
      · rw [h6]; exact right_mem_segment ℝ _ _
    · obtain ⟨μ, ν, b1, b2, b3, e2⟩ := hz'
      have := hF.bary_unique (α := γ * (1 - s)) (β := β + γ * s) (γ := α)
        (α' := μ) (β' := 0) (γ' := ν) (by linarith) (by linarith)
        (by rw [← e1] at e2
            rw [show (γ * (1 - s)) • a + (β + γ * s) • b + α • x =
              α • x + β • b + γ • ((1 - s) • a + s • b) by module, ← e2]; module)
      have hγ : γ = 0 := by nlinarith [this.2.1, mul_nonneg a3 h0.le]
      have hμ : μ = 0 := by rw [← this.1, hγ, zero_mul]
      have hν : ν = 1 := by linarith
      rw [← e2, hν, hμ]
      simp only [one_smul, zero_smul, zero_add]
      exact left_mem_segment ℝ _ _
    · exact hz')
  refine ⟨M, M', hM, hM', hM''.mem, hM''.tri, ?_⟩
  have key : ∀ e ∈ L.dedges, e ≠ (a, b) → e ≠ (a, y) ∧ e ≠ (x, b) := fun e he hne =>
    ⟨fun h' => (h.not_mem_ax e he hne).1 (by rw [h']), fun h' => (h.not_mem_ax e he hne).2 (by rw [h'])⟩
  have n1 : ((y, b) : E × E) ≠ (a, y) := fun e => hM.ca (congrArg Prod.fst e)
  have n2 : ((a, x) : E × E) ≠ (x, b) := fun e => h.ca (congrArg Prod.fst e).symm
  rw [hM'.eq, hM.eq, h.eq]
  ext e
  have := key e
  simp only [mem_union, mem_diff, mem_insert_iff, mem_singleton_iff]
  constructor
  · rintro (⟨⟨h2, h3⟩ | rfl | rfl, h4⟩ | rfl | rfl)
    · exact Or.inl ⟨Or.inl ⟨h2, h3⟩, (this h2 h3).2⟩
    · exact absurd rfl h4
    · exact Or.inr (Or.inr rfl)
    · exact Or.inl ⟨Or.inr (Or.inl rfl), n2⟩
    · exact Or.inr (Or.inl rfl)
  · rintro (⟨⟨h2, h3⟩ | rfl | rfl, h4⟩ | rfl | rfl)
    · exact Or.inl ⟨Or.inl ⟨h2, h3⟩, (this h2 h3).1⟩
    · exact Or.inr (Or.inl rfl)
    · exact absurd rfl h4
    · exact Or.inr (Or.inr rfl)
    · exact Or.inl ⟨Or.inr (Or.inr rfl), n1⟩

/-- **The cut from `x`**, with the new edge `[y, x]` walked from `y` to `x`. -/
theorem IsDelta.cut_x' (h : IsDelta L L' a b x) (hF : Frame a b x) {s : ℝ} (h0 : 0 < s)
    (h1 : s < 1) : ∃ M M', IsDelta L M a b ((1 - s) • a + s • b) ∧
      IsDelta M M' ((1 - s) • a + s • b) b x ∧ IsDelta L' M' a x ((1 - s) • a + s • b) := by
  set y := (1 - s) • a + s • b with hy
  have hyo : y ∈ openSegment ℝ a b := mem_openSegment_of h0 h1 a b
  have hya : a ∈ convexHull ℝ {a, b, x} := subset_convexHull ℝ _ (by simp)
  have hyb : b ∈ convexHull ℝ {a, b, x} := subset_convexHull ℝ _ (by simp)
  have hyx : x ∈ convexHull ℝ {a, b, x} := subset_convexHull ℝ _ (by simp)
  have hyy : y ∈ convexHull ℝ {a, b, x} :=
    (convex_convexHull ℝ _).segment_subset hya hyb (openSegment_subset_segment ℝ _ _ hyo)
  have sub : convexHull ℝ {y, b, x} ⊆ convexHull ℝ {a, b, x} :=
    convexHull_min (by rintro z (rfl | rfl | rfl) <;> assumption) (convex_convexHull ℝ _)
  have sub' : convexHull ℝ {a, x, y} ⊆ convexHull ℝ {a, b, x} :=
    convexHull_min (by rintro z (rfl | rfl | rfl) <;> assumption) (convex_convexHull ℝ _)
  obtain ⟨M, hM⟩ := exists_isDelta_flat h.mem hyo
  have hF1 : Frame y b x := hF.cut_x₃ h1.ne
  have hF2 : Frame a x y := hF.cut_x₄ h0.ne'
  obtain ⟨M', hM'⟩ := exists_isDelta_of_frame hM.cb hF1 (by
    rintro e he z ⟨hz, hz'⟩
    obtain ⟨α, β, γ, a1, a2, a3, a4, e1⟩ := mem_tri.1 hz
    rcases hM.cases he with ⟨he, hne⟩ | rfl | rfl
    · rcases h.meet he hne (sub hz) hz' with h6 | h6
      · exfalso
        have := hF.bary_unique (α := α * (1 - s)) (β := β + α * s) (γ := γ) (α' := 1) (β' := 0)
          (γ' := 0) (by linarith) (by norm_num) (calc _ = z := by rw [← e1, hy]; module
            _ = _ := by rw [h6]; module)
        nlinarith [this.1]
      · rw [h6]; exact right_mem_segment ℝ _ _
    · obtain ⟨μ, ν, b1, b2, b3, e2⟩ := hz'
      have := hF.bary_unique (α := α * (1 - s)) (β := β + α * s) (γ := γ)
        (α' := μ + ν * (1 - s)) (β' := ν * s) (γ' := 0) (by linarith) (by linarith)
        (by rw [← e1] at e2
            rw [show (α * (1 - s)) • a + (β + α * s) • b + γ • x =
              α • ((1 - s) • a + s • b) + β • b + γ • x by module, ← e2]; module)
      have hμ : μ = 0 := by nlinarith [this.1, this.2.1, this.2.2]
      have hν : ν = 1 := by linarith
      rw [← e2, hν, hμ]
      simp only [one_smul, zero_smul, zero_add]
      exact left_mem_segment ℝ _ _
    · exact hz')
  obtain ⟨M'', hM''⟩ := exists_isDelta_of_frame h.ac hF2 (by
    rintro e he z ⟨hz, hz'⟩
    obtain ⟨α, β, γ, a1, a2, a3, a4, e1⟩ := mem_tri.1 hz
    rcases h.cases he with ⟨he, hne⟩ | rfl | rfl
    · rcases h.meet he hne (sub' hz) hz' with h6 | h6
      · rw [h6]; exact left_mem_segment ℝ _ _
      · exfalso
        have := hF.bary_unique (α := α + γ * (1 - s)) (β := γ * s) (γ := β) (α' := 0) (β' := 1)
          (γ' := 0) (by linarith) (by norm_num) (calc _ = z := by rw [← e1, hy]; module
            _ = _ := by rw [h6]; module)
        nlinarith [this.2.1]
    · exact hz'
    · obtain ⟨μ, ν, b1, b2, b3, e2⟩ := hz'
      have := hF.bary_unique (α := α + γ * (1 - s)) (β := γ * s) (γ := β)
        (α' := 0) (β' := ν) (γ' := μ) (by linarith) (by linarith)
        (by rw [← e1] at e2
            rw [show (α + γ * (1 - s)) • a + (γ * s) • b + β • x =
              α • a + β • x + γ • ((1 - s) • a + s • b) by module, ← e2]; module)
      have hγ : γ = 0 := by nlinarith [this.1, mul_nonneg a3 (show 0 ≤ 1 - s by linarith)]
      have hν : ν = 0 := by rw [← this.2.1, hγ, zero_mul]
      have hμ : μ = 1 := by linarith
      rw [← e2, hν, hμ]
      simp only [one_smul, zero_smul, add_zero]
      exact right_mem_segment ℝ _ _)
  refine ⟨M, M', hM, hM', hM''.mem, hM''.tri, ?_⟩
  have key : ∀ e ∈ L.dedges, e ≠ (a, b) → e ≠ (y, b) ∧ e ≠ (a, x) := fun e he hne =>
    ⟨fun h' => (h.not_mem_ax e he hne).2 (by rw [h']), fun h' => (h.not_mem_ax e he hne).1 (by rw [h'])⟩
  have n1 : ((a, y) : E × E) ≠ (y, b) := fun e => hM.ca (congrArg Prod.fst e).symm
  have n2 : ((x, b) : E × E) ≠ (a, x) := fun e => h.ca (congrArg Prod.fst e)
  rw [hM'.eq, hM.eq, h.eq]
  ext e
  have := key e
  simp only [mem_union, mem_diff, mem_insert_iff, mem_singleton_iff]
  constructor
  · rintro (⟨⟨h2, h3⟩ | rfl | rfl, h4⟩ | rfl | rfl)
    · exact Or.inl ⟨Or.inl ⟨h2, h3⟩, (this h2 h3).2⟩
    · exact Or.inr (Or.inl rfl)
    · exact absurd rfl h4
    · exact Or.inr (Or.inr rfl)
    · exact Or.inl ⟨Or.inr (Or.inr rfl), n2⟩
  · rintro (⟨⟨h2, h3⟩ | rfl | rfl, h4⟩ | rfl | rfl)
    · exact Or.inl ⟨Or.inl ⟨h2, h3⟩, (this h2 h3).1⟩
    · exact absurd rfl h4
    · exact Or.inr (Or.inr rfl)
    · exact Or.inl ⟨Or.inr (Or.inl rfl), n1⟩
    · exact Or.inr (Or.inl rfl)

end PolygonalLink

end QOU.MathlibExt.PL
