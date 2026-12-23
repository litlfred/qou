/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.IsSimpleOfLinear
import BraidKnotOctonion.PLSubdivide

/-!
# Fine inscribed polygons of a closed curve

Over an ordered commutative ring `𝕜`, let `γ : 𝕜 → E` have period `1`. `FineData γ δ h` says:

* near every time `a`, a linear functional increases strictly along `γ` on `[a, a + δ]`;
* `8h ≤ δ`;
* arcs of length `h` starting between `δ/4` and `1 - δ/4` apart have disjoint convex hulls.

A *fine sample* (`IsFineSample σ h`) is a strictly increasing list of times within one period whose
gaps, the closing one included, are at most `h`. Under `FineData`:

* `FineData.isSimple_inscribed`: the polygon inscribed at a fine sample is simple;
* `FineData.convexHull_inter_carrier` and `FineData.move_snoc`: adding a time in the closing gap is
  a Δ-move;
* `FineData.exists_deltaEquiv_add`: over a densely ordered ring, a fine sample extends to every
  larger size by Δ-moves;
* `convex_setOf_isFineSample`: the fine samples of one size form a convex set.

`IsKnotTypeOf γ K` says that every sufficiently fine inscribed polygon of `γ` has link type `K`.

The proofs sort pairs of edges by how far apart their start times are. Far apart, the edges lie
in the convex hulls of far arcs. Close together, the functional at the earlier time separates
them.

Ring arithmetic and the order only. No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

open Set

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {E : Type*} [AddCommGroup E] [Module 𝕜 E]

/-- **A fine sample** of times: strictly increasing, within one period, with every gap (the
closing gap from the last time to the first time plus one included) at most `h`. -/
structure IsFineSample {n : ℕ} (σ : Fin (n + 1) → 𝕜) (h : 𝕜) : Prop where
  mono : StrictMono σ
  gap : ∀ i : Fin (n + 1), i ≠ Fin.last n → σ (i + 1) - σ i ≤ h
  wrap_lt : σ (Fin.last n) < σ 0 + 1
  wrap : σ 0 + 1 - σ (Fin.last n) ≤ h

/-- **Data on a closed curve** that make its fine inscribed polygons simple. -/
structure FineData (γ : 𝕜 → E) (δ h : 𝕜) : Prop where
  periodic : ∀ t, γ (t + 1) = γ t
  delta_pos : 0 < δ
  h_le : 8 * h ≤ δ
  mono : ∀ a, ∃ f : E →ₗ[𝕜] 𝕜, StrictMonoOn (fun s => f (γ s)) (Icc a (a + δ))
  far : ∀ s t, δ ≤ 4 * (t - s) → 4 * (t - s) ≤ 4 - δ →
    Disjoint (convexHull 𝕜 (γ '' Icc s (s + h))) (convexHull 𝕜 (γ '' Icc t (t + h)))

/-- The polygon inscribed in `γ` at the times `σ`. -/
def inscribed (γ : 𝕜 → E) {n : ℕ} (hn : 2 ≤ n) (σ : Fin (n + 1) → 𝕜) : Polygon 𝕜 E :=
  ⟨n, hn, fun i => γ (σ i)⟩

/-- The time of the end of edge `i`, lifted past the start time. -/
def endTime {n : ℕ} (σ : Fin (n + 1) → 𝕜) (i : Fin (n + 1)) : 𝕜 :=
  σ (i + 1) + if i = Fin.last n then 1 else 0

/-- A one-component link. -/
def knotOf (P : Polygon 𝕜 E) (hP : P.IsSimple) : PolygonalLink 𝕜 E :=
  ⟨1, fun _ => P, fun _ => hP, fun i j h => absurd (Subsingleton.elim i j) h⟩

lemma knotOf_carrier (P : Polygon 𝕜 E) (hP : P.IsSimple) : (knotOf P hP).carrier = P.carrier := by
  simp [knotOf, PolygonalLink.carrier, iUnion_const]

/-- `K` is **the knot type of the closed curve `γ`**: every sufficiently fine inscribed polygon of
`γ` is a knot of type `K`. -/
def IsKnotTypeOf (γ : 𝕜 → E) (K : Quotient (deltaSetoid (𝕜 := 𝕜) (E := E))) : Prop :=
  ∃ h > 0, ∀ (m : ℕ) (hm : 2 ≤ m) (σ : Fin (m + 1) → 𝕜), IsFineSample σ h →
    ∀ hP : (inscribed γ hm σ).IsSimple, Quotient.mk _ (knotOf _ hP) = K

namespace IsFineSample

variable {n : ℕ} {σ : Fin (n + 1) → 𝕜} {h : 𝕜}

omit [IsStrictOrderedRing 𝕜] in
/-- A sample fine for `h` is fine for every `h' ≥ h`. -/
lemma of_le (hS : IsFineSample σ h) {h' : 𝕜} (hle : h ≤ h') : IsFineSample σ h' :=
  ⟨hS.mono, fun i hi => (hS.gap i hi).trans hle, hS.wrap_lt, hS.wrap.trans hle⟩

omit [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜] in
lemma snoc_apply [Zero 𝕜] (τ : 𝕜) (i : Fin (n + 2)) :
    (Fin.snoc σ τ : Fin (n + 2) → 𝕜) i = if hi : i.1 < n + 1 then σ ⟨i.1, hi⟩ else τ := rfl

/-- **Adding a time in the closing gap keeps the sample fine.** -/
theorem snoc (hS : IsFineSample σ h) {τ : 𝕜} (h1 : σ (Fin.last n) < τ) (h2 : τ < σ 0 + 1) :
    IsFineSample (Fin.snoc σ τ : Fin (n + 2) → 𝕜) h := by
  have hl : ∀ i : Fin (n + 1), σ i ≤ σ (Fin.last n) := fun i => hS.mono.monotone (Fin.le_last i)
  have h0 : (Fin.snoc σ τ : Fin (n + 2) → 𝕜) 0 = σ 0 := by
    rw [snoc_apply, dif_pos (by simp)]; rfl
  have hL : (Fin.snoc σ τ : Fin (n + 2) → 𝕜) (Fin.last (n + 1)) = τ := by
    rw [snoc_apply, dif_neg (by simp)]
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro i j hij
    rw [snoc_apply, snoc_apply]
    have hij' : i.1 < j.1 := hij
    split_ifs with hi hj hj
    · exact hS.mono (show (⟨i.1, hi⟩ : Fin (n + 1)) < ⟨j.1, hj⟩ from hij')
    · exact (hl _).trans_lt h1
    · omega
    · omega
  · intro i hi
    have hi' : i.1 < n + 1 := by
      have := i.2; have : i.1 ≠ n + 1 := fun e => hi (Fin.ext e); omega
    have hv : (i + 1 : Fin (n + 2)).1 = i.1 + 1 :=
      Fin.val_add_one_of_lt (lt_of_le_of_ne (Fin.le_last i) hi)
    rw [snoc_apply, snoc_apply, dif_pos hi', hv]
    split_ifs with hj
    · have : (⟨i.1, hi'⟩ : Fin (n + 1)) ≠ Fin.last n := by
        intro e; have := congrArg Fin.val e; simp at this; omega
      have e2 := hS.gap _ this
      have hv' : ((⟨i.1, hi'⟩ : Fin (n + 1)) + 1).1 = i.1 + 1 :=
        Fin.val_add_one_of_lt (lt_of_le_of_ne (Fin.le_last _) this)
      have : ((⟨i.1, hi'⟩ : Fin (n + 1)) + 1) = ⟨i.1 + 1, hj⟩ := Fin.ext hv'
      rwa [this] at e2
    · have : (⟨i.1, hi'⟩ : Fin (n + 1)) = Fin.last n := Fin.ext (by simp; omega)
      rw [this]; linarith [hS.wrap]
  · rw [h0, hL]; exact h2
  · rw [h0, hL]; linarith [hS.wrap]

variable (hS : IsFineSample σ h)
include hS

lemma sub_lt_one (i j : Fin (n + 1)) : σ j - σ i < 1 := by
  have := hS.mono.monotone (Fin.le_last j)
  have := hS.mono.monotone (Fin.zero_le i)
  linarith [hS.wrap_lt]

lemma lt_endTime (i : Fin (n + 1)) : σ i < endTime σ i := by
  unfold endTime
  split_ifs with hi
  · subst hi; rw [Fin.last_add_one]; linarith [hS.wrap_lt]
  · have : i < i + 1 := by
      rw [Fin.lt_def, Fin.val_add_one_of_lt (lt_of_le_of_ne (Fin.le_last i) hi)]; omega
    linarith [hS.mono this]

lemma endTime_le (i : Fin (n + 1)) : endTime σ i ≤ σ i + h := by
  unfold endTime
  split_ifs with hi
  · subst hi; rw [Fin.last_add_one]; linarith [hS.wrap]
  · linarith [hS.gap i hi]

omit [IsStrictOrderedRing 𝕜] in
/-- For `i < j`, edge `i` ends no later than edge `j` starts, and only when `j = i + 1`. -/
lemma endTime_le_of_lt {i j : Fin (n + 1)} (hij : i < j) :
    endTime σ i ≤ σ j ∧ (j ≠ i + 1 → endTime σ i < σ j) := by
  have hi : i ≠ Fin.last n := ne_of_lt (lt_of_lt_of_le hij (Fin.le_last j))
  have hv := Fin.val_add_one_of_lt (lt_of_le_of_ne (Fin.le_last i) hi)
  have hle : i + 1 ≤ j := by rw [Fin.le_def, hv]; exact hij
  unfold endTime
  rw [if_neg hi, add_zero]
  exact ⟨hS.mono.monotone hle, fun hne => hS.mono (lt_of_le_of_ne hle (Ne.symm hne))⟩

/-- For `i < j`, edge `j` ends no later than edge `i` starts, one period on, and only when
`i = j + 1`. -/
lemma endTime_le_add_one_of_lt {i j : Fin (n + 1)} (hij : i < j) :
    endTime σ j ≤ σ i + 1 ∧ (i ≠ j + 1 → endTime σ j < σ i + 1) := by
  unfold endTime
  split_ifs with hj
  · subst hj; rw [Fin.last_add_one]
    refine ⟨by linarith [hS.mono.monotone (Fin.zero_le i)], fun hne => ?_⟩
    have : (0 : Fin (n + 1)) < i := lt_of_le_of_ne (Fin.zero_le i) (Ne.symm hne)
    linarith [hS.mono this]
  · have := hS.mono.monotone (Fin.le_last (j + 1))
    have := hS.mono.monotone (Fin.zero_le i)
    have := hS.wrap_lt
    constructor <;> intros <;> linarith

end IsFineSample

/-- The fine samples of a given size form a convex set. -/
lemma convex_setOf_isFineSample (m : ℕ) (h : 𝕜) :
    Convex 𝕜 {σ : Fin (m + 1) → 𝕜 | IsFineSample σ h} := by
  intro σ hσ σ' hσ' a b ha hb hab
  have e : ∀ i, (a • σ + b • σ') i = a * σ i + b * σ' i := fun i => rfl
  have e0 := e 0
  have eL := e (Fin.last m)
  have eh : h = a * h + b * h := by rw [← add_mul, hab, one_mul]
  refine ⟨fun i j hij => ?_, fun i hi => ?_, ?_, ?_⟩
  · rw [e, e]
    have d1 := hσ.mono hij; have d2 := hσ'.mono hij
    rcases lt_or_eq_of_le ha with ha' | rfl
    · nlinarith [mul_lt_mul_of_pos_left d1 ha', mul_le_mul_of_nonneg_left d2.le hb]
    · simp only [zero_add] at hab; subst hab; simpa using d2
  · rw [e, e]
    nlinarith [eh, mul_le_mul_of_nonneg_left (hσ.gap i hi) ha,
      mul_le_mul_of_nonneg_left (hσ'.gap i hi) hb]
  · rw [eL, e0]
    rcases lt_or_eq_of_le ha with ha' | rfl
    · nlinarith [mul_lt_mul_of_pos_left hσ.wrap_lt ha', mul_le_mul_of_nonneg_left hσ'.wrap_lt.le hb]
    · simp only [zero_add] at hab; subst hab; simpa using hσ'.wrap_lt
  · rw [eL, e0]
    nlinarith [eh, mul_le_mul_of_nonneg_left hσ.wrap ha, mul_le_mul_of_nonneg_left hσ'.wrap hb]

/-- `{p} ∪ {y | f p < f y}` is convex. -/
lemma convex_singleton_union_lt (f : E →ₗ[𝕜] 𝕜) (p : E) :
    Convex 𝕜 ({p} ∪ {y | f p < f y}) := by
  intro x hx y hy a b ha hb hab
  have hfx : f p ≤ f x ∧ (f x = f p → x = p) := by
    rcases hx with rfl | hx
    · exact ⟨le_rfl, fun _ => rfl⟩
    · exact ⟨hx.le, fun e => absurd e (ne_of_gt hx)⟩
  have hfy : f p ≤ f y ∧ (f y = f p → y = p) := by
    rcases hy with rfl | hy
    · exact ⟨le_rfl, fun _ => rfl⟩
    · exact ⟨hy.le, fun e => absurd e (ne_of_gt hy)⟩
  have hz : f (a • x + b • y) = a * f x + b * f y := by simp
  have ep : f p = a * f p + b * f p := by rw [← add_mul, hab, one_mul]
  rcases lt_or_eq_of_le (show f p ≤ f (a • x + b • y) by
      rw [hz]; nlinarith [mul_le_mul_of_nonneg_left hfx.1 ha, mul_le_mul_of_nonneg_left hfy.1 hb])
    with hlt | heq
  · exact Or.inr hlt
  · left
    rw [hz] at heq
    have h1 : a * (f x - f p) = 0 := by
      nlinarith [mul_nonneg ha (sub_nonneg.mpr hfx.1), mul_nonneg hb (sub_nonneg.mpr hfy.1)]
    have h2 : b * (f y - f p) = 0 := by
      nlinarith [mul_nonneg ha (sub_nonneg.mpr hfx.1), mul_nonneg hb (sub_nonneg.mpr hfy.1)]
    have hx' : a • x = a • p := by
      rcases mul_eq_zero.mp h1 with h | h
      · rw [h, zero_smul, zero_smul]
      · rw [hfx.2 (sub_eq_zero.mp h)]
    have hy' : b • y = b • p := by
      rcases mul_eq_zero.mp h2 with h | h
      · rw [h, zero_smul, zero_smul]
      · rw [hfy.2 (sub_eq_zero.mp h)]
    rw [hx', hy', ← add_smul, hab, one_smul]
    rfl

namespace FineData

variable {γ : 𝕜 → E} {δ h : 𝕜} (hD : FineData γ δ h)
include hD

omit [IsStrictOrderedRing 𝕜] in
lemma apply_endTime {n : ℕ} (σ : Fin (n + 1) → 𝕜) (i : Fin (n + 1)) :
    γ (endTime σ i) = γ (σ (i + 1)) := by
  unfold endTime; split_ifs
  · exact hD.periodic _
  · rw [add_zero]

/-- A functional increasing along `γ` on a window gives strict inequalities there. -/
lemma lt_of_window (a : 𝕜) : ∃ f : E →ₗ[𝕜] 𝕜, ∀ s t, a ≤ s → s < t → t ≤ a + δ →
    f (γ s) < f (γ t) := by
  obtain ⟨f, hf⟩ := hD.mono a
  exact ⟨f, fun s t has hst hta => hf ⟨has, by linarith⟩ ⟨by linarith, hta⟩ hst⟩

omit hD in
/-- A short segment along `γ` lies in the convex hull of the arc. -/
lemma segment_subset_hull {s t : 𝕜} (hst : s ≤ t) (hth : t ≤ s + h) :
    segment 𝕜 (γ s) (γ t) ⊆ convexHull 𝕜 (γ '' Icc s (s + h)) :=
  segment_subset_convexHull (mem_image_of_mem γ ⟨le_rfl, by linarith⟩)
    (mem_image_of_mem γ ⟨hst, hth⟩)

/-- Data for a smaller mesh. -/
lemma mono_h {h' : 𝕜} (hh' : h' ≤ h) : FineData γ δ h' :=
  ⟨hD.periodic, hD.delta_pos, by linarith [hD.h_le], hD.mono, fun s t h1 h2 =>
    (hD.far s t h1 h2).mono (convexHull_mono (image_mono (Icc_subset_Icc le_rfl (by linarith))))
      (convexHull_mono (image_mono (Icc_subset_Icc le_rfl (by linarith))))⟩

variable {n : ℕ} (hn : 2 ≤ n) {σ : Fin (n + 1) → 𝕜}

omit hD in
lemma edge_eq' (i : Fin (n + 1)) :
    (inscribed γ hn σ).edge i = segment 𝕜 (γ (σ i)) (γ (σ (i + 1))) := by
  show segment 𝕜 (γ (σ i)) (γ (σ (finRotate _ i))) = _
  rw [finRotate_succ_apply]

lemma edge_eq (i : Fin (n + 1)) :
    (inscribed γ hn σ).edge i = segment 𝕜 (γ (σ i)) (γ (endTime σ i)) := by
  rw [hD.apply_endTime, edge_eq']

variable (hS : IsFineSample σ h)
include hS

lemma edge_subset_hull (i : Fin (n + 1)) :
    (inscribed γ hn σ).edge i ⊆ convexHull 𝕜 (γ '' Icc (σ i) (σ i + h)) := by
  rw [hD.edge_eq hn]
  exact segment_subset_hull (γ := γ) (hS.lt_endTime i).le (hS.endTime_le i)

/-- Two edges with `i < j` that share no vertex are disjoint. -/
lemma disjoint_edge_of_lt {i j : Fin (n + 1)} (hij : i < j) (h1 : j ≠ i + 1) (h2 : i ≠ j + 1) :
    Disjoint ((inscribed γ hn σ).edge i) ((inscribed γ hn σ).edge j) := by
  have hδ := hD.delta_pos; have h8 := hD.h_le
  have hsl := hS.sub_lt_one i j
  have hlt : σ i < σ j := hS.mono hij
  have ti := hS.lt_endTime i; have ti' := hS.endTime_le i
  have tj := hS.lt_endTime j; have tj' := hS.endTime_le j
  obtain ⟨-, hA⟩ := hS.endTime_le_of_lt hij
  obtain ⟨-, hC⟩ := hS.endTime_le_add_one_of_lt hij
  have hA := hA h1; have hC := hC h2
  by_cases hnear : 4 * (σ j - σ i) < δ
  · rw [hD.edge_eq hn, hD.edge_eq hn]
    obtain ⟨f, hf⟩ := hD.lt_of_window (σ i)
    have w : endTime σ j ≤ σ i + δ := by linarith
    exact disjoint_segment_of_lt f (hf _ _ le_rfl hlt (by linarith))
      (hf _ _ le_rfl (hlt.trans tj) w) (hf _ _ ti.le hA (by linarith))
      (hf _ _ ti.le (hA.trans tj) w)
  by_cases hfar : 4 * (σ j - σ i) ≤ 4 - δ
  · exact (hD.far _ _ (not_lt.mp hnear) hfar).mono (hD.edge_subset_hull hn hS i)
      (hD.edge_subset_hull hn hS j)
  · -- edge `i`, one period on, follows edge `j` in a window from `σ j`
    rw [hD.edge_eq hn, hD.edge_eq hn]
    obtain ⟨f, hf⟩ := hD.lt_of_window (σ j)
    have w : endTime σ i + 1 ≤ σ j + δ := by linarith
    rw [← hD.periodic (σ i), ← hD.periodic (endTime σ i)]
    refine Disjoint.symm (disjoint_segment_of_lt f (hf _ _ le_rfl (by linarith) (by linarith))
      (hf _ _ le_rfl (by linarith) w) (hf _ _ tj.le hC (by linarith))
      (hf _ _ tj.le (by linarith) w))

/-- **A fine inscribed polygon is simple.** -/
theorem isSimple_inscribed : (inscribed γ hn σ).IsSimple := by
  have hδ := hD.delta_pos; have h8 := hD.h_le
  refine Polygon.isSimple_of_linear _ ?_ ?_ ?_
  · -- distinct vertices
    have key : ∀ i j : Fin (n + 1), i < j → γ (σ i) ≠ γ (σ j) := fun i j hij => by
      have hsl := hS.sub_lt_one i j
      have hlt : σ i < σ j := hS.mono hij
      by_cases hnear : 4 * (σ j - σ i) < δ
      · obtain ⟨f, hf⟩ := hD.lt_of_window (σ i)
        exact fun e => (hf _ _ le_rfl hlt (by linarith)).ne (congrArg f e)
      by_cases hfar : 4 * (σ j - σ i) ≤ 4 - δ
      · intro e
        have hh : 0 ≤ h := by linarith [hS.lt_endTime i, hS.endTime_le i]
        exact Set.disjoint_left.mp (hD.far _ _ (not_lt.mp hnear) hfar)
          (subset_convexHull 𝕜 _ (mem_image_of_mem γ ⟨le_rfl, by linarith⟩))
          (e ▸ subset_convexHull 𝕜 _ (mem_image_of_mem γ ⟨le_rfl, by linarith⟩))
      · obtain ⟨f, hf⟩ := hD.lt_of_window (σ j)
        rw [← hD.periodic (σ i)]
        exact fun e => (hf _ _ le_rfl (by linarith) (by linarith)).ne (congrArg f e).symm
    intro i j e
    rcases lt_trichotomy i j with hij | rfl | hij
    · exact absurd e (key i j hij)
    · rfl
    · exact absurd e.symm (key j i hij)
  · -- consecutive edges
    intro (i : Fin (n + 1))
    obtain ⟨f, hf⟩ := hD.lt_of_window (σ i)
    refine ⟨f, ?_, ?_⟩
    · show f (γ (σ i)) < f (γ (σ (finRotate _ i)))
      rw [finRotate_succ_apply, ← hD.apply_endTime]
      exact hf _ _ le_rfl (hS.lt_endTime i) (by linarith [hS.endTime_le i])
    · show f (γ (σ (finRotate _ i))) < f (γ (σ (finRotate _ (finRotate _ i))))
      rw [finRotate_succ_apply, finRotate_succ_apply, ← hD.apply_endTime, ← hD.apply_endTime]
      have e : endTime σ i = σ (i + 1) + (if i = Fin.last n then 1 else 0) := rfl
      have t1 := hS.lt_endTime (i + 1); have t2 := hS.endTime_le (i + 1)
      have ti := hS.lt_endTime i; have ti' := hS.endTime_le i
      split_ifs at e with hi
      · rw [← hD.periodic (endTime σ (i + 1))]
        exact hf _ _ ti.le (by linarith) (by linarith)
      · rw [add_zero] at e
        exact hf _ _ ti.le (by linarith) (by linarith)
  · intro (i : Fin (n + 1)) (j : Fin (n + 1)) hij h1 h2
    have h1' : j ≠ i + 1 := by
      have : (inscribed γ hn σ).next i = finRotate (n + 1) i := rfl
      rwa [this, finRotate_succ_apply] at h1
    have h2' : i ≠ j + 1 := by
      have : (inscribed γ hn σ).next j = finRotate (n + 1) j := rfl
      rwa [this, finRotate_succ_apply] at h2
    rcases lt_or_gt_of_ne hij with hlt | hlt
    · exact hD.disjoint_edge_of_lt hn hS hlt h1' h2'
    · exact (hD.disjoint_edge_of_lt hn hS hlt h2' h1').symm

variable {τ : 𝕜} (h1 : σ (Fin.last n) < τ) (h2 : τ < σ 0 + 1)
include h1 h2

/-- **The triangle of the new sample time meets the polygon only in the closing edge.** -/
theorem convexHull_inter_carrier :
    convexHull 𝕜 {γ (σ (Fin.last n)), γ (σ 0), γ τ} ∩ (inscribed γ hn σ).carrier =
      segment 𝕜 (γ (σ (Fin.last n))) (γ (σ 0)) := by
  have hδ := hD.delta_pos; have h8 := hD.h_le
  set p := γ (σ (Fin.last n))
  set q := γ (σ 0)
  have hq : q = γ (σ 0 + 1) := (hD.periodic _).symm
  have hedge_last : (inscribed γ hn σ).edge (Fin.last n) = segment 𝕜 p q := by
    rw [edge_eq', Fin.last_add_one]
  have hw := hS.wrap
  have hT : convexHull 𝕜 {p, q, γ τ} ⊆ convexHull 𝕜 (γ '' Icc (σ (Fin.last n)) (σ (Fin.last n) + h)) := by
    refine convexHull_mono ?_
    rintro x (rfl | rfl | rfl)
    · exact mem_image_of_mem γ ⟨le_rfl, by linarith [hS.wrap_lt]⟩
    · rw [hq]; exact mem_image_of_mem γ ⟨hS.wrap_lt.le, by linarith⟩
    · exact mem_image_of_mem γ ⟨h1.le, by linarith⟩
  apply Subset.antisymm
  · rintro y ⟨hy, hyc⟩
    obtain ⟨(j : Fin (n + 1)), hj⟩ := mem_iUnion.mp hyc
    by_cases hjl : j = Fin.last n
    · subst hjl; rwa [hedge_last] at hj
    have hjl' : j < Fin.last n := lt_of_le_of_ne (Fin.le_last j) hjl
    have hsl := hS.sub_lt_one j (Fin.last n)
    have hlt : σ j < σ (Fin.last n) := hS.mono hjl'
    have tj := hS.lt_endTime j; have tj' := hS.endTime_le j
    obtain ⟨hA, hA'⟩ := hS.endTime_le_of_lt hjl'
    by_cases hnear : 4 * (σ (Fin.last n) - σ j) < δ
    · -- `j` ends at or before the apex, in a window from `σ j`
      obtain ⟨f, hf⟩ := hD.lt_of_window (σ j)
      have fq : f p < f q := by
        rw [hq]; exact hf _ _ hlt.le (by linarith [hS.wrap_lt]) (by linarith)
      have fc : f p < f (γ τ) := hf _ _ hlt.le h1 (by linarith)
      have hS1 : y ∈ ({p} ∪ {y | f p < f y} : Set E) :=
        convexHull_min (by
          rintro x (rfl | rfl | rfl)
          · exact Or.inl rfl
          · exact Or.inr fq
          · exact Or.inr fc) (convex_singleton_union_lt f p) hy
      rw [hD.edge_eq hn] at hj
      have fy2 := (le_max_of_mem_segment f hj).2
      have fj0 : f (γ (σ j)) < f p := hf _ _ le_rfl hlt (by linarith)
      have fj1 : f (γ (endTime σ j)) ≤ f p := by
        rcases eq_or_lt_of_le hA with e | e
        · rw [e]
        · exact (hf _ _ tj.le e (by linarith)).le
      rcases hS1 with hyp | hyp
      · rw [mem_singleton_iff.mp hyp]; exact left_mem_segment 𝕜 _ _
      · exact absurd (fy2.trans (max_le fj0.le fj1)) (not_le.mpr hyp)
    by_cases hfar : 4 * (σ (Fin.last n) - σ j) ≤ 4 - δ
    · exact absurd (hT hy) (Set.disjoint_left.mp (hD.far _ _ (not_lt.mp hnear) hfar)
        (hD.edge_subset_hull hn hS j hj))
    · -- `j`, one period on, starts at or after the first vertex, in a window from the apex
      obtain ⟨f, hf⟩ := hD.lt_of_window (σ (Fin.last n))
      obtain ⟨hC, -⟩ := hS.endTime_le_add_one_of_lt hjl'
      have h0j : σ 0 ≤ σ j := hS.mono.monotone (Fin.zero_le j)
      have fq : f p < f q := by
        rw [hq]; exact hf _ _ le_rfl (by linarith [hS.wrap_lt]) (by linarith)
      have fc : f (γ τ) < f q := by rw [hq]; exact hf _ _ h1.le h2 (by linarith)
      have hS2 : y ∈ ({q} ∪ {y | (-f) q < (-f) y} : Set E) :=
        convexHull_min (by
          rintro x (rfl | rfl | rfl)
          · exact Or.inr (by simpa using fq)
          · exact Or.inl rfl
          · exact Or.inr (by simpa using fc)) (convex_singleton_union_lt (-f) q) hy
      rw [hD.edge_eq hn] at hj
      have fy2 := (le_max_of_mem_segment f hj).1
      have fj1 : f q < f (γ (endTime σ j)) := by
        rw [hq, ← hD.periodic (endTime σ j)]
        exact hf _ _ (by linarith) (by linarith) (by linarith)
      have fj0 : f q ≤ f (γ (σ j)) := by
        rw [hq, ← hD.periodic (σ j)]
        rcases eq_or_lt_of_le h0j with e | e
        · rw [e]
        · exact (hf _ _ (by linarith) (by linarith) (by linarith)).le
      rcases hS2 with hyq | hyq
      · rw [mem_singleton_iff.mp hyq]; exact right_mem_segment 𝕜 _ _
      · simp only [mem_setOf_eq, LinearMap.neg_apply, neg_lt_neg_iff] at hyq
        exact absurd (le_min fj0 fj1.le) (not_le.mpr (lt_of_le_of_lt fy2 hyq))
  · exact subset_inter (segment_subset_convexHull (by simp) (by simp))
      (hedge_last ▸ (inscribed γ hn σ).edge_subset_carrier (Fin.last n))

/-- **Adding a time in the closing gap is a Δ-move.** -/
theorem move_snoc :
    Move (knotOf (inscribed γ hn σ) (hD.isSimple_inscribed hn hS))
      (knotOf (inscribed γ (hn.trans (Nat.le_succ n)) (Fin.snoc σ τ : Fin (n + 2) → 𝕜))
        (hD.isSimple_inscribed _ (hS.snoc h1 h2))) := by
  refine Move.delta _ _ (Equiv.refl _) (0 : Fin 1) (γ τ)
    (fun i hi => absurd (Subsingleton.elim (α := Fin 1) i 0) hi) ?_ ?_
  · show inscribed γ _ (Fin.snoc σ τ : Fin (n + 2) → 𝕜) = (inscribed γ hn σ).subdivideLast (γ τ)
    simp only [inscribed, Polygon.subdivideLast]
    congr 1
    exact Fin.comp_snoc γ σ τ
  · rw [knotOf_carrier]
    exact hD.convexHull_inter_carrier hn hS h1 h2

end FineData

/-- **A fine sample extends to every larger size**, by Δ-moves, over a densely ordered ring. -/
theorem FineData.exists_deltaEquiv_add [DenselyOrdered 𝕜] {γ : 𝕜 → E} {δ h : 𝕜}
    (hD : FineData γ δ h) {m : ℕ} (hm : 2 ≤ m) {σ : Fin (m + 1) → 𝕜}
    (hS : IsFineSample σ h) (k : ℕ) :
    ∃ (σ' : Fin (m + k + 1) → 𝕜) (hS' : IsFineSample σ' h),
      DeltaEquiv (knotOf (inscribed γ hm σ) (hD.isSimple_inscribed hm hS))
        (knotOf (inscribed γ (hm.trans (Nat.le_add_right m k)) σ')
          (hD.isSimple_inscribed _ hS')) := by
  induction k with
  | zero => exact ⟨σ, hS, Relation.EqvGen.refl _⟩
  | succ k ih =>
    obtain ⟨σ', hS', hΔ⟩ := ih
    obtain ⟨τ, h1, h2⟩ := exists_between hS'.wrap_lt
    exact ⟨_, hS'.snoc h1 h2, Relation.EqvGen.trans _ _ _ hΔ (Relation.EqvGen.rel _ _
      (hD.move_snoc (hm.trans (Nat.le_add_right m k)) hS' h1 h2))⟩

end QOU.MathlibExt.PL
