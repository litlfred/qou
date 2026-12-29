/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Topology.MetricSpace.Thickening
import BraidKnotOctonion.Topology.PL.LinkDiagram.Shadow
import QOU.Core.PL.PlaneCollinear

set_option autoImplicit false

/-!
# Points beside the edges of a plane graph

`t g`, `h g` are the ends of finitely many edges in the plane, and `Ab` is a set of these edges. A segment is **free** if it meets no edge in
`Ab`. A point `p` of a convex set `U` lies **beside** the edge `f`, on the side given by the sign of `σ`, if it can be joined in `U` to
an inner point of `f` by a segment that meets no other edge (`Beside`).

* `eq_of_beside`: a function on `U` that is constant along free segments has one value at the points beside `f` on one side.
* `exists_beside_corner`: near a common end of two edges, where one arrives and the other one leaves, there are two points
  that lie beside both edges, one on each side.
* `beside_cross`: the four points in the corners at a crossing.
* `exists_extension`: a function that is constant near all points off the edges, except finitely many, extends to all points off the
  edges and is constant along free segments.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set MathlibExt.LinkDiagram

variable {Φ : Type*} [Finite Φ] (t h : Φ → ℝ × ℝ) (Ab : Set Φ) (U : Set (ℝ × ℝ))

/-- The segment `p q` meets no edge in `Ab`. -/
def Free (p q : ℝ × ℝ) : Prop := ∀ g ∈ Ab, Disjoint (segment ℝ p q) (segment ℝ (t g) (h g))

/-- **`p` lies beside `f`** on the side of the sign of `σ`. -/
def Beside (σ : ℝ) (f : Φ) (p : ℝ × ℝ) : Prop := p ∈ U ∧ 0 < σ * side (t f) (h f) p ∧
  ∃ z ∈ openSegment ℝ (t f) (h f), z ∈ U ∧ ∀ g ∈ Ab, g ≠ f → Disjoint (segment ℝ z p) (segment ℝ (t g) (h g))

variable {t h Ab U}

/-- `O` contains a disc about `x`. -/
abbrev Around (x : ℝ × ℝ) (O : Set (ℝ × ℝ)) : Prop := ∃ r > (0 : ℝ), Metric.ball x r ⊆ O

section Around

variable {x : ℝ × ℝ} {O O' : Set (ℝ × ℝ)}

omit [Finite Φ]

lemma Around.univ : Around x Set.univ := ⟨1, one_pos, subset_univ _⟩

lemma Around.ball (x : ℝ × ℝ) {r : ℝ} (hr : 0 < r) : Around x (Metric.ball x r) := ⟨r, hr, subset_rfl⟩

lemma Around.mem (h : Around x O) : x ∈ O := let ⟨_, hr, h⟩ := h; h (Metric.mem_ball_self hr)

lemma Around.mono (h : Around x O) (h' : ∀ y ∈ O, y ∈ O') : Around x O' := let ⟨r, hr, h⟩ := h; ⟨r, hr, fun y hy => h' y (h hy)⟩

lemma Around.inter (h : Around x O) (h' : Around x O') : Around x (O ∩ O') := by
  obtain ⟨r, hr, h⟩ := h
  obtain ⟨r', hr', h'⟩ := h'
  exact ⟨min r r', lt_min hr hr', fun y hy =>
    ⟨h (Metric.ball_subset_ball (min_le_left _ _) hy), h' (Metric.ball_subset_ball (min_le_right _ _) hy)⟩⟩

lemma Around.all {τ : Type*} [Finite τ] {O : τ → Set (ℝ × ℝ)} (h : ∀ T, Around x (O T)) : Around x {y | ∀ T, y ∈ O T} :=
  Metric.mem_nhds_iff.1 (Filter.eventually_all.2 fun T => Metric.mem_nhds_iff.2 (h T))

/-- Small steps in one direction stay in the set. -/
lemma Around.exists_smul (h : Around x O) (v : ℝ × ℝ) : ∃ r > (0 : ℝ), ∀ s : ℝ, |s| < r → x + s • v ∈ O := by
  obtain ⟨r, hr, h⟩ := h
  have hv : 0 < ‖v‖ + 1 := by positivity
  refine ⟨r / (‖v‖ + 1), div_pos hr hv, fun s hs => h ?_⟩
  rw [Metric.mem_ball, dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_eq_abs]
  have h1 := (lt_div_iff₀ hv).1 hs
  nlinarith [abs_nonneg s]

lemma around_of_isOpen (h : IsOpen O) (hx : x ∈ O) : Around x O := Metric.isOpen_iff.1 h x hx

/-- Each disc about a point of the closure meets the set. -/
lemma Around.meets {s : Set (ℝ × ℝ)} (hx : x ∈ closure s) (h : Around x O) : (O ∩ s).Nonempty :=
  mem_closure_iff_nhds.1 hx _ (Metric.mem_nhds_iff.2 h)

end Around

omit [Finite Φ] in
lemma Beside.mono {σ : ℝ} {f : Φ} {p : ℝ × ℝ} (H : Beside t h Ab U σ f p) {Ab' : Set Φ} {U' : Set (ℝ × ℝ)} (hU : U ⊆ U') (hA : Ab' ⊆ Ab) :
    Beside t h Ab' U' σ f p := by
  obtain ⟨h1, h2, z, h3, h4, h5⟩ := H
  exact ⟨hU h1, h2, z, h3, hU h4, fun g hg => h5 g (hA hg)⟩

lemma side_smul_add (a b x v : ℝ × ℝ) (r : ℝ) :
    side a b (x + r • v) = side a b x + r * (side a b (x + v) - side a b x) := by
  simp only [side, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring

lemma isClosed_seg₂ (a b : ℝ × ℝ) : IsClosed (segment ℝ a b) := by
  rw [segment_eq_image]; exact (isCompact_Icc.image (by fun_prop)).isClosed

/-- A segment away from the other edges has a margin. -/
lemma exists_margin (Ab' : Set Φ) (a b : ℝ × ℝ) (hd : ∀ g ∈ Ab', Disjoint (segment ℝ a b) (segment ℝ (t g) (h g))) :
    ∃ δ > 0, ∀ x ∈ segment ℝ a b, ∀ y, dist y x < δ → ∀ g ∈ Ab', y ∉ segment ℝ (t g) (h g) := by
  have hcl : IsClosed (⋃ g ∈ Ab', segment ℝ (t g) (h g)) := (toFinite Ab').isClosed_biUnion fun g _ => isClosed_seg₂ _ _
  have hdis : Disjoint (segment ℝ a b) (⋃ g ∈ Ab', segment ℝ (t g) (h g)) := by
    rw [disjoint_iUnion₂_right]; exact hd
  obtain ⟨δ, hδ, hth⟩ := hdis.exists_thickenings (by rw [segment_eq_image]; exact isCompact_Icc.image (by fun_prop)) hcl
  refine ⟨δ, hδ, fun x hx y hy g hg hmem => ?_⟩
  exact Set.disjoint_left.1 hth (Metric.mem_thickening_iff.2 ⟨x, hx, hy⟩)
    (Metric.self_subset_thickening hδ _ (mem_iUnion₂.2 ⟨g, hg, hmem⟩))

/-- A point away from the other edges has a margin. -/
lemma exists_margin_point (Ab' : Set Φ) {x : ℝ × ℝ} (hd : ∀ g ∈ Ab', x ∉ segment ℝ (t g) (h g)) :
    ∃ δ > 0, ∀ y, dist y x < δ → ∀ g ∈ Ab', y ∉ segment ℝ (t g) (h g) := by
  obtain ⟨δ, h1, h2⟩ := exists_margin (t := t) (h := h) Ab' x x fun g hg => by
    rw [segment_same]; exact Set.disjoint_singleton_left.2 (hd g hg)
  exact ⟨δ, h1, h2 x (left_mem_segment ℝ _ _)⟩

lemma side_pos_of_segment {σ : ℝ} {a b x y z : ℝ × ℝ} (hx : 0 < σ * side a b x) (hy : 0 < σ * side a b y)
    (h : z ∈ segment ℝ x y) : 0 < σ * side a b z := by
  obtain ⟨r, s, hr, hs, h, rfl⟩ := h
  rw [side_add_smul _ _ _ _ h, mul_add, mul_left_comm, mul_left_comm σ]
  rcases hr.eq_or_lt with rfl | hr
  · obtain rfl : s = 1 := by linarith
    linarith
  · exact add_pos_of_pos_of_nonneg (mul_pos hr hx) (mul_nonneg hs hy.le)

lemma side_openSegment {a b z : ℝ × ℝ} (h : z ∈ openSegment ℝ a b) : side a b z = 0 :=
  side_of_mem (openSegment_subset_segment ℝ _ _ h)

/-- **One value at all points beside an edge.** -/
theorem eq_of_beside {M : Type*} (Q : ℝ × ℝ → M) (hU : Convex ℝ U)
    (hQ : ∀ p ∈ U, ∀ q ∈ U, Free t h Ab p q → Q p = Q q) {f : Φ}
    (hf : ∀ g ∈ Ab, g ≠ f → Disjoint (openSegment ℝ (t f) (h f)) (segment ℝ (t g) (h g))) {σ : ℝ} {p p' : ℝ × ℝ}
    (hp : Beside t h Ab U σ f p) (hp' : Beside t h Ab U σ f p') : Q p = Q p' := by
  obtain ⟨hpU, hps, z, hz, hzU, hzp⟩ := hp
  obtain ⟨hpU', hps', z', hz', hzU', hzp'⟩ := hp'
  have hsub : segment ℝ z z' ⊆ openSegment ℝ (t f) (h f) := (convex_openSegment _ _).segment_subset hz hz'
  obtain ⟨δ, hδ, hmar⟩ := exists_margin (t := t) (h := h) (Ab ∩ {g | g ≠ f}) z z'
    fun g hg => (hf g hg.1 hg.2).mono_left hsub
  set B := ‖p - z‖ + ‖p' - z'‖ + 1 with hB
  have hB0 : 0 < B := by positivity
  set e := min 1 (δ / (2 * B)) with he
  have he0 : 0 < e := lt_min one_pos (by positivity)
  have he1 : e ≤ 1 := min_le_left _ _
  have heB : e * B < δ := by
    have : e * B ≤ δ / (2 * B) * B := mul_le_mul_of_nonneg_right (min_le_right _ _) hB0.le
    have h2 : δ / (2 * B) * B = δ / 2 := by rw [div_mul_eq_mul_div, mul_div_mul_right _ _ hB0.ne']
    linarith
  set w := z + e • (p - z) with hw
  set w' := z' + e • (p' - z') with hw'
  have mem : ∀ {z p : ℝ × ℝ}, z + e • (p - z) ∈ segment ℝ z p := fun {z p} => by
    refine ⟨1 - e, e, by linarith, he0.le, by ring, ?_⟩; module
  have sides : ∀ {z p : ℝ × ℝ}, z ∈ openSegment ℝ (t f) (h f) → 0 < σ * side (t f) (h f) p →
      0 < σ * side (t f) (h f) (z + e • (p - z)) := fun {z p} hz hp => by
    rw [side_smul_add, side_openSegment hz, add_sub_cancel, sub_zero, zero_add, mul_left_comm]
    exact mul_pos he0 hp
  have first : ∀ {z p : ℝ × ℝ}, z ∈ openSegment ℝ (t f) (h f) → z ∈ U → p ∈ U → 0 < σ * side (t f) (h f) p →
      (∀ g ∈ Ab, g ≠ f → Disjoint (segment ℝ z p) (segment ℝ (t g) (h g))) → Q p = Q (z + e • (p - z)) := by
    intro z p hz hzU hpU hs hd
    refine hQ _ hpU _ (hU.segment_subset hzU hpU mem) fun g hg => ?_
    by_cases hgf : g = f
    · subst hgf
      refine Set.disjoint_left.2 fun x hx hx' => ?_
      have := side_pos_of_segment hs (sides hz hs) hx
      rw [side_of_mem hx', mul_zero] at this; exact lt_irrefl _ this
    · exact (hd g hg hgf).mono_left ((convex_segment _ _).segment_subset (right_mem_segment ℝ _ _) mem)
  rw [first hz hzU hpU hps hzp, first hz' hzU' hpU' hps' hzp']
  refine hQ _ (hU.segment_subset hzU hpU mem) _ (hU.segment_subset hzU' hpU' mem) fun g hg => ?_
  refine Set.disjoint_left.2 fun x hx hx' => ?_
  by_cases hgf : g = f
  · subst hgf
    have := side_pos_of_segment (sides hz hps) (sides hz' hps') hx
    rw [side_of_mem hx', mul_zero] at this; exact lt_irrefl _ this
  · obtain ⟨r, s, hr, hs, hrs, rfl⟩ := hx
    refine hmar (r • z + s • z') ⟨r, s, hr, hs, hrs, rfl⟩ _ ?_ g ⟨hg, hgf⟩ hx'
    rw [dist_eq_norm]
    have : r • (z + e • (p - z)) + s • (z' + e • (p' - z')) - (r • z + s • z') = e • (r • (p - z) + s • (p' - z')) := by module
    rw [this, norm_smul, Real.norm_eq_abs, abs_of_pos he0]
    refine lt_of_le_of_lt (mul_le_mul_of_nonneg_left ?_ he0.le) heB
    calc ‖r • (p - z) + s • (p' - z')‖ ≤ ‖r • (p - z)‖ + ‖s • (p' - z')‖ := norm_add_le _ _
      _ = r * ‖p - z‖ + s * ‖p' - z'‖ := by
        rw [norm_smul, norm_smul, Real.norm_eq_abs, Real.norm_eq_abs, abs_of_nonneg hr, abs_of_nonneg hs]
      _ ≤ B := by
        have h1 := norm_nonneg (p - z)
        have h2 := norm_nonneg (p' - z')
        have h3 : r ≤ 1 := by linarith
        have h4 : s ≤ 1 := by linarith
        nlinarith

/-- **The point `c + e • α + e • β`** lies beside an edge from which the direction `α` runs, for all small `e`. -/
lemma beside_of_small {f : Φ} {c α β : ℝ × ℝ} {σ : ℝ} (hU : Around c U) (hσ : 0 < σ * (side (t f) (h f) (c + β) - side (t f) (h f) c))
    (hα : ∃ e₀ > (0 : ℝ), ∀ e : ℝ, 0 < e → e < e₀ → c + e • α ∈ openSegment ℝ (t f) (h f))
    (hg : ∀ g ∈ Ab, g ≠ f → c ∉ segment ℝ (t g) (h g) ∨
      ∀ e > (0 : ℝ), ∀ s ∈ Icc (0 : ℝ) 1, c + e • α + (s * e) • β ∉ segment ℝ (t g) (h g)) :
    ∃ e₀ > (0 : ℝ), ∀ e : ℝ, 0 < e → e < e₀ → Beside t h Ab U σ f (c + e • α + e • β) := by
  obtain ⟨e₁, h1, hin⟩ := hα
  obtain ⟨r, hr, hball⟩ := hU
  obtain ⟨δ, hδ, hmar⟩ := exists_margin_point (t := t) (h := h) (Ab ∩ {g | c ∉ segment ℝ (t g) (h g)})
    fun g hg => hg.2
  set B := ‖α‖ + ‖β‖ + 1 with hB
  have hB0 : 0 < B := by positivity
  refine ⟨min e₁ (min r δ / B), lt_min h1 (div_pos (lt_min hr hδ) hB0), fun e he0 he => ?_⟩
  have heB : e * B < min r δ := (lt_div_iff₀ hB0).1 (he.trans_le (min_le_right _ _))
  have near : ∀ s ∈ Icc (0 : ℝ) 1, dist (c + e • α + (s * e) • β) c < min r δ := by
    intro s hs
    rw [dist_eq_norm, show c + e • α + (s * e) • β - c = e • (α + s • β) by module, norm_smul, Real.norm_eq_abs, abs_of_pos he0]
    refine lt_of_le_of_lt (mul_le_mul_of_nonneg_left ?_ he0.le) heB
    have h3 : ‖s • β‖ ≤ ‖β‖ := by
      rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg hs.1]; exact mul_le_of_le_one_left (norm_nonneg _) hs.2
    linarith [norm_add_le α (s • β)]
  have hz := hin e he0 (he.trans_le (min_le_left _ _))
  have e0 : c + e • α + ((0 : ℝ) * e) • β = c + e • α := by module
  have e1 : c + e • α + ((1 : ℝ) * e) • β = c + e • α + e • β := by module
  have n0 := near 0 ⟨le_rfl, zero_le_one⟩
  have n1 := near 1 ⟨zero_le_one, le_rfl⟩
  rw [e0] at n0; rw [e1] at n1
  refine ⟨hball (n1.trans_le (min_le_left _ _)), ?_, c + e • α, hz, hball (n0.trans_le (min_le_left _ _)), fun g hg' hgf => ?_⟩
  · have hs0 := side_openSegment hz
    rw [side_smul_add, hs0, zero_add]
    have : side (t f) (h f) (c + e • α + β) - 0 = side (t f) (h f) (c + β) - side (t f) (h f) c := by
      rw [← hs0]; simp only [side, Prod.fst_add, Prod.snd_add]; ring
    rw [this, mul_left_comm]; exact mul_pos he0 hσ
  · refine Set.disjoint_left.2 fun x hx hx' => ?_
    obtain ⟨u, s, hu, hs, hus, rfl⟩ := hx
    have ex : u • (c + e • α) + s • (c + e • α + e • β) = c + e • α + (s * e) • β := by
      obtain rfl : u = 1 - s := by linarith
      module
    have hsI : s ∈ Icc (0 : ℝ) 1 := ⟨hs, by linarith⟩
    rw [ex] at hx'
    by_cases hc : c ∈ segment ℝ (t g) (h g)
    · exact ((hg g hg' hgf).resolve_left (not_not.2 hc)) e he0 s hsI hx'
    · exact hmar _ ((near s hsI).trans_le (min_le_right _ _)) g ⟨hg', hc⟩ hx'

/-! ## Corners and crossings -/

/-- The edge `f` runs from `c` in the direction `α`, or arrives at `c` from there. `s` is `1` in the first case, `-1` in the second. -/
def Ray (t h : Φ → ℝ × ℝ) (f : Φ) (c α : ℝ × ℝ) (s : ℝ) : Prop :=
  ∃ r > (0 : ℝ), (s = 1 ∧ t f = c ∧ h f = c + r • α) ∨ (s = -1 ∧ h f = c ∧ t f = c + r • α)

omit [Finite Φ] in
lemma Ray.side_eq {f : Φ} {c α : ℝ × ℝ} {s : ℝ} (H : Ray t h f c α s) :
    ∃ r > (0 : ℝ), ∀ β, side (t f) (h f) (c + β) - side (t f) (h f) c = r * (s * det2 α β) := by
  obtain ⟨r, hr, ⟨rfl, e1, e2⟩ | ⟨rfl, e1, e2⟩⟩ := H <;> refine ⟨r, hr, fun β => ?_⟩ <;> rw [e1, e2] <;>
    simp only [side, det2, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] <;> ring

omit [Finite Φ] in
lemma Ray.openSegment {f : Φ} {c α : ℝ × ℝ} {s : ℝ} (H : Ray t h f c α s) :
    ∃ e₀ > (0 : ℝ), ∀ e : ℝ, 0 < e → e < e₀ → c + e • α ∈ openSegment ℝ (t f) (h f) := by
  obtain ⟨r, hr, H⟩ := H
  refine ⟨r, hr, fun e he her => ?_⟩
  have h1 : 0 < e / r := div_pos he hr
  have h2 : e / r < 1 := (div_lt_one hr).2 her
  have h3 : e / r * r = e := div_mul_cancel₀ _ hr.ne'
  have h4 : (1 - e / r) • c + (e / r) • (c + r • α) = c + e • α := by
    rw [smul_add, smul_smul, h3]; module
  rcases H with ⟨-, e1, e2⟩ | ⟨-, e1, e2⟩ <;> rw [e1, e2]
  · exact ⟨1 - e / r, e / r, by linarith, h1, by ring, h4⟩
  · exact ⟨e / r, 1 - e / r, h1, by linarith, by ring, by rw [add_comm, h4]⟩

omit [Finite Φ] in
lemma Ray.exists_smul {f : Φ} {c α x : ℝ × ℝ} {s : ℝ} (H : Ray t h f c α s) (hx : c + x ∈ segment ℝ (t f) (h f)) :
    ∃ l : ℝ, 0 ≤ l ∧ x = l • α := by
  obtain ⟨r, hr, H⟩ := H
  obtain ⟨a, b, ha, hb, hab, e⟩ := hx
  rcases H with ⟨-, e1, e2⟩ | ⟨-, e1, e2⟩ <;> rw [e1, e2] at e
  · refine ⟨b * r, by positivity, ?_⟩
    obtain rfl : a = 1 - b := by linarith
    have : c + x = c + (b * r) • α := by rw [← e]; module
    exact add_left_cancel this
  · refine ⟨a * r, by positivity, ?_⟩
    obtain rfl : b = 1 - a := by linarith
    have : c + x = c + (a * r) • α := by rw [← e]; module
    exact add_left_cancel this

private lemma det2_add_smul (u v w : ℝ × ℝ) (a b : ℝ) : det2 (a • u + b • v) w = a * det2 u w + b * det2 v w := by
  simp only [det2, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring

private lemma det2_smul (u w : ℝ × ℝ) (a : ℝ) : det2 (a • u) w = a * det2 u w := by
  simp only [det2, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring

private lemma det2_self (u : ℝ × ℝ) : det2 u u = 0 := by unfold det2; ring

private lemma det2_swap (u v : ℝ × ℝ) : det2 u v = -det2 v u := by unfold det2; ring

/-- One of the two halves of the statement about corners. -/
lemma beside_corner_half {f g : Φ} {c α γ n : ℝ × ℝ} {s s' σ : ℝ} (hf : Ray t h f c α s) (hg : Ray t h g c γ s') (hU : Around c U)
    (h1 : 0 < σ * (s * det2 α n)) (h2 : 0 < σ * (-s * det2 γ n))
    (ho : ∀ k ∈ Ab, k ≠ f → k ≠ g → c ∉ segment ℝ (t k) (h k)) :
    ∃ e₀ > (0 : ℝ), ∀ e : ℝ, 0 < e → e < e₀ → Beside t h Ab U σ f (c + e • n) := by
  have key := beside_of_small (t := t) (h := h) (Ab := Ab) (f := f) (c := c) (α := α) (β := n - α) (σ := σ) hU ?_ hf.openSegment ?_
  · obtain ⟨e₀, k1, k2⟩ := key
    refine ⟨e₀, k1, fun e k3 k4 => ?_⟩
    have := k2 e k3 k4
    rwa [show c + e • α + e • (n - α) = c + e • n by module] at this
  · obtain ⟨r, hr, e⟩ := hf.side_eq
    rw [e, show det2 α (n - α) = det2 α n by simp only [det2, Prod.fst_sub, Prod.snd_sub]; ring, mul_left_comm]
    exact mul_pos hr h1
  · intro k hk hkf
    by_cases hkg : k = g
    · subst hkg
      refine Or.inr fun e he x hx hmem => ?_
      rw [show c + e • α + (x * e) • (n - α) = c + ((e * (1 - x)) • α + (e * x) • n) by module] at hmem
      obtain ⟨l, hl, e'⟩ := hg.exists_smul hmem
      have h3 := congrArg (fun z => det2 z n) e'
      simp only [det2_add_smul, det2_smul, det2_self, mul_zero, add_zero] at h3
      -- the signs
      have k1 : 0 ≤ e * (1 - x) * (σ * (s * det2 α n)) := mul_nonneg (mul_nonneg he.le (by linarith [hx.2])) h1.le
      have k2 : 0 ≤ l * (σ * (-s * det2 γ n)) := mul_nonneg hl h2.le
      have k3 : e * (1 - x) * (σ * (s * det2 α n)) + l * (σ * (-s * det2 γ n)) = 0 := by linear_combination (σ * s) * h3
      have k4 : e * (1 - x) = 0 := (mul_eq_zero.1 (by linarith : e * (1 - x) * (σ * (s * det2 α n)) = 0)).resolve_right h1.ne'
      have k5 : l = 0 := (mul_eq_zero.1 (by linarith : l * (σ * (-s * det2 γ n)) = 0)).resolve_right h2.ne'
      have k6 : x = 1 := by have := (mul_eq_zero.1 k4).resolve_left he.ne'; linarith
      rw [k4, k5, k6, zero_smul, zero_smul, zero_add, mul_one] at e'
      have : n = 0 := (eq_zero_or_eq_zero_of_smul_eq_zero e').resolve_left he.ne'
      rw [this] at h1; simp [det2] at h1
    · exact Or.inl (ho k hk hkf hkg)

/-- **Two points beside both edges at a corner**, where `f` arrives and `g` leaves. -/
theorem exists_beside_corner {f g : Φ} {c α γ : ℝ × ℝ} (hf : Ray t h f c α (-1)) (hg : Ray t h g c γ 1) (hU : Around c U)
    (hne : α ≠ 0) (hαγ : ∀ l : ℝ, 0 ≤ l → γ ≠ l • α)
    (ho : ∀ k ∈ Ab, k ≠ f → k ≠ g → c ∉ segment ℝ (t k) (h k)) :
    ∃ p q, Beside t h Ab U 1 f p ∧ Beside t h Ab U 1 g p ∧ Beside t h Ab U (-1) f q ∧ Beside t h Ab U (-1) g q := by
  obtain ⟨n, h1, h2⟩ : ∃ n, det2 α n < 0 ∧ 0 < det2 γ n := by
    rcases lt_trichotomy (det2 α γ) 0 with h | h | h
    · refine ⟨γ + α, ?_, ?_⟩
      · have : det2 α (γ + α) = det2 α γ := by simp only [det2, Prod.fst_add, Prod.snd_add]; ring
        rwa [this]
      · have : det2 γ (γ + α) = -det2 α γ := by simp only [det2, Prod.fst_add, Prod.snd_add]; ring
        linarith
    · -- the edges go on straight
      have hα : 0 < α.1 ^ 2 + α.2 ^ 2 := by
        by_contra hc
        have h1 : α.1 = 0 := by nlinarith [sq_nonneg α.1, sq_nonneg α.2]
        have h2 : α.2 = 0 := by nlinarith [sq_nonneg α.1, sq_nonneg α.2]
        exact hne (Prod.ext h1 h2)
      set d := γ.1 * α.1 + γ.2 * α.2 with hd
      have e : γ = (d / (α.1 ^ 2 + α.2 ^ 2)) • α := by
        unfold det2 at h
        ext <;> simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul] <;> rw [div_mul_eq_mul_div, eq_div_iff hα.ne', hd]
        · linear_combination (-α.2) * h
        · linear_combination α.1 * h
      have hdn : d < 0 := by
        by_contra hc
        exact hαγ _ (div_nonneg (not_lt.1 hc) hα.le) e
      refine ⟨(α.2, -α.1), ?_, ?_⟩ <;> simp only [det2]
      · linarith
      · linarith
    · refine ⟨-(γ + α), ?_, ?_⟩
      · have : det2 α (-(γ + α)) = -det2 α γ := by simp only [det2, Prod.fst_neg, Prod.snd_neg, Prod.fst_add, Prod.snd_add]; ring
        linarith
      · have : det2 γ (-(γ + α)) = det2 α γ := by simp only [det2, Prod.fst_neg, Prod.snd_neg, Prod.fst_add, Prod.snd_add]; ring
        rwa [this]
  have hn : ∀ x, det2 x (-n) = -det2 x n := fun x => by simp only [det2, Prod.fst_neg, Prod.snd_neg]; ring
  have ho' : ∀ k ∈ Ab, k ≠ g → k ≠ f → c ∉ segment ℝ (t k) (h k) := fun k h1 h2 h3 => ho k h1 h3 h2
  obtain ⟨a, a0, A⟩ := beside_corner_half (σ := 1) (n := n) hf hg hU (by linarith) (by linarith) ho
  obtain ⟨b, b0, B⟩ := beside_corner_half (σ := 1) (n := n) hg hf hU (by linarith) (by linarith) ho'
  obtain ⟨a', a0', A'⟩ := beside_corner_half (σ := -1) (n := -n) hf hg hU (by rw [hn]; linarith) (by rw [hn]; linarith) ho
  obtain ⟨b', b0', B'⟩ := beside_corner_half (σ := -1) (n := -n) hg hf hU (by rw [hn]; linarith) (by rw [hn]; linarith) ho'
  set e := min (min a b) (min a' b') / 2 with he
  have hm : 0 < min (min a b) (min a' b') := lt_min (lt_min a0 b0) (lt_min a0' b0')
  have he0 : 0 < e := by positivity
  have hlt : e < min (min a b) (min a' b') := by linarith
  have h3 := hlt.trans_le (min_le_left _ _)
  have h4 := hlt.trans_le (min_le_right _ _)
  exact ⟨c + e • n, c + e • -n, A e he0 (h3.trans_le (min_le_left _ _)), B e he0 (h3.trans_le (min_le_right _ _)),
    A' e he0 (h4.trans_le (min_le_left _ _)), B' e he0 (h4.trans_le (min_le_right _ _))⟩

/-- **The corner between two rays at a crossing** lies beside both. -/
theorem beside_cross {f : Φ} {c α γ : ℝ × ℝ} {s : ℝ} (hf : Ray t h f c α s) (hU : Around c U)
    (hαγ : det2 α γ ≠ 0) (hs : s = 1 ∨ s = -1) {σ : ℝ} (hσ : σ = s * det2 α γ)
    (ho : ∀ k ∈ Ab, k ≠ f → c ∈ segment ℝ (t k) (h k) → ∃ s₁, Ray t h k c (-α) s₁ ∨ Ray t h k c γ s₁ ∨ Ray t h k c (-γ) s₁) :
    ∃ e₀ > (0 : ℝ), ∀ e : ℝ, 0 < e → e < e₀ → Beside t h Ab U σ f (c + e • (α + γ)) := by
  have hs2 : s * s = 1 := by rcases hs with rfl | rfl <;> norm_num
  obtain ⟨e₀, k1, k2⟩ := beside_of_small (t := t) (h := h) (Ab := Ab) (f := f) (c := c) (α := α) (β := γ) (σ := σ) hU
    (by
      obtain ⟨r, hr, e⟩ := hf.side_eq
      rw [e, hσ, show s * det2 α γ * (r * (s * det2 α γ)) = r * (s * s) * (det2 α γ) ^ 2 by ring, hs2]
      have : 0 < (det2 α γ) ^ 2 := by positivity
      positivity) hf.openSegment (by
    intro k hk hkf
    by_cases hc : c ∈ segment ℝ (t k) (h k)
    · refine Or.inr fun e he x hx hmem => ?_
      rw [show c + e • α + (x * e) • γ = c + (e • α + (x * e) • γ) by module] at hmem
      obtain ⟨s₁, H | H | H⟩ := ho k hk hkf hc
      · obtain ⟨l, hl, e'⟩ := H.exists_smul hmem
        have h3 := congrArg (fun z => det2 z γ) e'
        simp only [det2_add_smul, det2_smul, det2_self, mul_zero, add_zero] at h3
        have h4 : det2 (-α) γ = -det2 α γ := by simp only [det2, Prod.fst_neg, Prod.snd_neg]; ring
        rw [h4] at h3
        have : (e + l) * det2 α γ = 0 := by linear_combination h3
        rcases mul_eq_zero.1 this with h | h
        · linarith
        · exact hαγ h
      · obtain ⟨l, hl, e'⟩ := H.exists_smul hmem
        have h3 := congrArg (fun z => det2 z γ) e'
        simp only [det2_add_smul, det2_smul, det2_self, mul_zero, add_zero] at h3
        exact (mul_ne_zero he.ne' hαγ) h3
      · obtain ⟨l, hl, e'⟩ := H.exists_smul hmem
        have h3 := congrArg (fun z => det2 z γ) e'
        have h4 : det2 (-γ) γ = 0 := by simp only [det2, Prod.fst_neg, Prod.snd_neg]; ring
        simp only [det2_add_smul, det2_smul, det2_self, mul_zero, add_zero, h4] at h3
        exact (mul_ne_zero he.ne' hαγ) h3
    · exact Or.inl hc)
  exact ⟨e₀, k1, fun e h1 h2 => by have := k2 e h1 h2; rwa [show c + e • α + e • γ = c + e • (α + γ) by module] at this⟩

/-! ## Functions that are constant near almost every point -/

/-- `Q` has the value `m` at the points of `W` near `x`. -/
def NearValue {M : Type*} (Q : ℝ × ℝ → M) (W : Set (ℝ × ℝ)) (x : ℝ × ℝ) (m : M) : Prop := Around x {y | y ∈ W → Q y = m}

/-- `W` contains the complement of finitely many lines. -/
def OffLines (W : Set (ℝ × ℝ)) : Prop :=
  ∃ s : Set ((ℝ × ℝ) × (ℝ × ℝ)), s.Finite ∧ (∀ l ∈ s, l.1 ≠ l.2) ∧ ∀ p, (∀ l ∈ s, side l.1 l.2 p ≠ 0) → p ∈ W

lemma exists_side_ne {a b : ℝ × ℝ} (h : a ≠ b) (x : ℝ × ℝ) : ∃ v, side a b (x + v) - side a b x ≠ 0 := by
  by_cases h1 : b.1 - a.1 = 0
  · refine ⟨(1, 0), fun h2 => h (Prod.ext (by linarith) ?_)⟩
    simp only [side, Prod.fst_add, Prod.snd_add] at h2; linarith
  · refine ⟨(0, 1), fun h2 => h1 ?_⟩
    simp only [side, Prod.fst_add, Prod.snd_add] at h2; linarith

lemma isOpen_side_ne (a b : ℝ × ℝ) : IsOpen {p | side a b p ≠ 0} := by
  unfold side; exact isOpen_ne_fun (by fun_prop) (by fun_prop)

lemma exists_off {s : Set ((ℝ × ℝ) × (ℝ × ℝ))} (hs : s.Finite) (h : ∀ l ∈ s, l.1 ≠ l.2) {O : Set (ℝ × ℝ)} (hO : IsOpen O)
    (hne : O.Nonempty) : ∃ p ∈ O, ∀ l ∈ s, side l.1 l.2 p ≠ 0 := by
  induction s, hs using Set.Finite.induction_on generalizing O with
  | empty => exact ⟨hne.some, hne.some_mem, fun l hl => hl.elim⟩
  | @insert l s _ _ ih =>
    obtain ⟨x, hx⟩ := hne
    have key : (O ∩ {p | side l.1 l.2 p ≠ 0}).Nonempty := by
      by_cases h0 : side l.1 l.2 x = 0
      · obtain ⟨v, hv⟩ := exists_side_ne (h l (Or.inl rfl)) x
        obtain ⟨r, hr, hb⟩ := Metric.isOpen_iff.1 hO x hx
        have hv1 : 0 < ‖v‖ + 1 := by positivity
        refine ⟨x + (r / (‖v‖ + 1)) • v, hb ?_, ?_⟩
        · rw [Metric.mem_ball, dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_eq_abs, abs_of_pos (by positivity),
            div_mul_eq_mul_div, div_lt_iff₀ hv1]
          nlinarith
        · rw [mem_setOf_eq, side_smul_add, h0, zero_add]
          exact mul_ne_zero (div_pos hr hv1).ne' (by rwa [h0] at hv)
      · exact ⟨x, hx, h0⟩
    obtain ⟨p, hp, hp'⟩ := ih (fun l hl => h l (Or.inr hl)) (hO.inter (isOpen_side_ne _ _)) key
    exact ⟨p, hp.1, by rintro l (rfl | hl); exacts [hp.2, hp' l hl]⟩

section Near

variable {M : Type*} {Q : ℝ × ℝ → M} {W : Set (ℝ × ℝ)}

lemma OffLines.exists_mem (hW : OffLines W) {s : Set ((ℝ × ℝ) × (ℝ × ℝ))} (hs : s.Finite) (h : ∀ l ∈ s, l.1 ≠ l.2)
    {x : ℝ × ℝ} {O : Set (ℝ × ℝ)} (hO : Around x O) : ∃ p ∈ O, p ∈ W ∧ ∀ l ∈ s, side l.1 l.2 p ≠ 0 := by
  obtain ⟨s', h1, h2, h3⟩ := hW
  obtain ⟨O', k1, k2, k3⟩ := mem_nhds_iff.1 (Metric.mem_nhds_iff.2 hO)
  obtain ⟨p, hp, hp'⟩ := exists_off (hs.union h1) (by rintro l (hl | hl); exacts [h l hl, h2 l hl]) k2 ⟨x, k3⟩
  exact ⟨p, k1 hp, h3 p fun l hl => hp' l (Or.inr hl), fun l hl => hp' l (Or.inl hl)⟩

lemma OffLines.exists_near (hW : OffLines W) {x : ℝ × ℝ} {O : Set (ℝ × ℝ)} (hO : Around x O) : ∃ p ∈ O, p ∈ W := by
  obtain ⟨p, h1, h2, -⟩ := hW.exists_mem finite_empty (fun l hl => hl.elim) hO
  exact ⟨p, h1, h2⟩

lemma isOpen_nearValue (n : M) : IsOpen {z | NearValue Q W z n} := by
  have e : {z | NearValue Q W z n} = interior {y | y ∈ W → Q y = n} := by
    ext z; exact Metric.mem_nhds_iff.symm.trans mem_interior_iff_mem_nhds.symm
  rw [e]; exact isOpen_interior

lemma NearValue.self {x : ℝ × ℝ} {m : M} (h : NearValue Q W x m) (hx : x ∈ W) : Q x = m := by
  obtain ⟨r, hr, h⟩ := h
  exact h (Metric.mem_ball_self hr) hx

lemma NearValue.unique (hW : OffLines W) {x : ℝ × ℝ} {m m' : M} (h : NearValue Q W x m) (h' : NearValue Q W x m') : m = m' := by
  obtain ⟨p, h1, h2⟩ := hW.exists_near (h.inter h')
  exact (h1.1 h2).symm.trans (h1.2 h2)

/-- On a connected set there is only one value. -/
lemma NearValue.eq_of_isPreconnected (hW : OffLines W) {s : Set (ℝ × ℝ)} (hs : IsPreconnected s) (h : ∀ x ∈ s, ∃ m, NearValue Q W x m)
    {x y : ℝ × ℝ} (hx : x ∈ s) (hy : y ∈ s) {m m' : M} (h1 : NearValue Q W x m) (h2 : NearValue Q W y m') : m = m' := by
  by_contra hne
  have o1 : ∀ n, IsOpen {z | NearValue Q W z n} := isOpen_nearValue
  have o2 : IsOpen {z | ∃ n, n ≠ m ∧ NearValue Q W z n} := by
    have : {z | ∃ n, n ≠ m ∧ NearValue Q W z n} = ⋃ n, ⋃ _ : n ≠ m, {z | NearValue Q W z n} := by ext z; simp
    rw [this]; exact isOpen_iUnion fun n => isOpen_iUnion fun _ => o1 n
  obtain ⟨z, -, hz, n, hn, hz'⟩ := hs _ _ (o1 m) o2 (fun z hz => by
    obtain ⟨n, hn⟩ := h z hz
    by_cases e : n = m
    · exact Or.inl (e ▸ hn)
    · exact Or.inr ⟨n, e, hn⟩) ⟨x, hx, h1⟩ ⟨y, hy, m', Ne.symm hne, h2⟩
  exact hn (hz'.unique hW hz)

lemma mem_line {p q z : ℝ × ℝ} (h : z ∈ segment ℝ p q) : side q z p = 0 := by
  obtain ⟨s, t, _, _, h, rfl⟩ := h
  obtain rfl : t = 1 - s := by linarith
  simp only [side, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring

/-- **A function that is constant near all points except finitely many** is constant on a convex open set. -/
theorem near_const (hW : OffLines W) {Z : Set (ℝ × ℝ)} (hZ : Z.Finite) (hZW : ∀ z ∈ Z, z ∉ W) {U : Set (ℝ × ℝ)} (hU : Convex ℝ U)
    (h : ∀ x ∈ U, x ∉ Z → ∃ m, NearValue Q W x m) (hO : IsOpen U) {p q : ℝ × ℝ} (hp : p ∈ U) (hq : q ∈ U) (hpW : p ∈ W) (hqW : q ∈ W) :
    Q p = Q q := by
  obtain ⟨m, hm⟩ := h p hp fun hz => hZW p hz hpW
  obtain ⟨m', hm'⟩ := h q hq fun hz => hZW q hz hqW
  have e1 : Q p = m := hm.self hpW
  have e2 : Q q = m' := hm'.self hqW
  have o1 : IsOpen {z | NearValue Q W z m} := isOpen_nearValue m
  obtain ⟨p', ⟨k1, k2⟩, -, k4⟩ := hW.exists_mem (hZ.image fun z => (q, z))
    (by rintro _ ⟨z, hz, rfl⟩ (e : q = z); exact hZW z hz (e ▸ hqW)) (Metric.isOpen_iff.1 (o1.inter hO) p ⟨hm, hp⟩)
  rw [e1, e2]
  refine NearValue.eq_of_isPreconnected hW (convex_segment p' q).isPreconnected (fun x hx => h x (hU.segment_subset k2 hq hx) fun hz =>
    k4 _ ⟨x, hz, rfl⟩ (mem_line hx)) (left_mem_segment ℝ _ _) (right_mem_segment ℝ _ _) k1 hm'

/-- **Extension to all points off the edges**, constant along free segments. -/
theorem exists_extension [Nonempty M] (hW : OffLines W) {Z : Set (ℝ × ℝ)} (hZ : Z.Finite) (hZW : ∀ z ∈ Z, z ∉ W)
    (hU : Convex ℝ U) (hO : IsOpen U) (H : ∀ x ∈ U, x ∉ Z → (∀ g ∈ Ab, x ∉ segment ℝ (t g) (h g)) → ∃ m, NearValue Q W x m) :
    ∃ R : ℝ × ℝ → M, (∀ p ∈ U, p ∈ W → (∀ g ∈ Ab, p ∉ segment ℝ (t g) (h g)) → R p = Q p) ∧
      (∀ p ∈ U, (∀ g ∈ Ab, p ∉ segment ℝ (t g) (h g)) → NearValue Q W p (R p)) ∧
      ∀ p ∈ U, ∀ q ∈ U, Free t h Ab p q → R p = R q := by
  have hcl : IsClosed (⋃ g ∈ Ab, segment ℝ (t g) (h g)) := (toFinite Ab).isClosed_biUnion fun g _ => isClosed_seg₂ _ _
  have key : ∀ p, p ∈ U → (∀ g ∈ Ab, p ∉ segment ℝ (t g) (h g)) → ∃ m, NearValue Q W p m := by
    intro p hp hg
    obtain ⟨r, hr, hb⟩ := Metric.isOpen_iff.1 (hO.sdiff hcl) p ⟨hp, by simpa using hg⟩
    obtain ⟨p', h1, h2⟩ := hW.exists_near ⟨r, hr, subset_rfl⟩
    refine ⟨Q p', r, hr, fun y hy hyW => ?_⟩
    refine near_const hW hZ hZW (convex_ball p r) (fun x hx hxZ => H x (hb hx).1 hxZ fun g hg hgx => (hb hx).2 ?_)
      Metric.isOpen_ball hy h1 hyW h2
    exact mem_iUnion₂.2 ⟨g, hg, hgx⟩
  choose! R hR using key
  refine ⟨R, fun p hp hpW hg => ((hR p hp hg).self hpW).symm, hR, fun p hp q hq hf => ?_⟩
  have hx : ∀ x ∈ segment ℝ p q, NearValue Q W x (R x) := fun x hx =>
    hR x (hU.segment_subset hp hq hx) fun g hg => Set.disjoint_left.1 (hf g hg) hx
  exact NearValue.eq_of_isPreconnected hW (convex_segment p q).isPreconnected (fun x h' => ⟨_, hx x h'⟩) (left_mem_segment ℝ _ _)
    (right_mem_segment ℝ _ _) (hx p (left_mem_segment ℝ _ _)) (hx q (right_mem_segment ℝ _ _))

end Near

end QOU.MathlibExt.PL
