/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.StarDisc
import BraidKnotOctonion.Topology.PL.Schoenflies.Cone
import BraidKnotOctonion.Topology.PL.Schoenflies.Drum
import BraidKnotOctonion.Topology.PL.Schoenflies.Layers
import BraidKnotOctonion.Topology.PL.Schoenflies.PrismSphere

set_option autoImplicit false

/-!
# A sphere in a small convex body around a vertex

Let `v` be a vertex of a triangulated sphere and let `g` be the gauge of a convex polyhedral body.
* `exists_gauge_small` : the bodies `g (x - v) ≤ ε` are small when `ε` is small.
* `Triangles.TriSphere.exists_star_disc` : for small `ε` the part of the sphere in this body is a triangulated disc, its boundary
  is the part with `g (x - v) = ε`, and it is the cone over this boundary.
-/

namespace QOU.MathlibExt.PL

open Finset Shelling Topology

section gauge

variable {ι : Type} [Fintype ι] {θ : ι → (Fin 3 → ℝ) →ₗ[ℝ] ℝ}

/-- The gauge of the body `θ i ≤ 1`. -/
noncomputable def gauge₁ (θ : ι → (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (y : Fin 3 → ℝ) : ℝ := polyGauge θ (fun _ => 1) y

lemma gauge₁_zero : gauge₁ θ 0 = 0 := polyGauge_zero

lemma gauge₁_smul {t : ℝ} (ht : 0 ≤ t) (y : Fin 3 → ℝ) : gauge₁ θ (t • y) = t * gauge₁ θ y := polyGauge_smul ht y

lemma gauge₁_pos (hb : BoundedBody θ) {y : Fin 3 → ℝ} (hy : y ≠ 0) : 0 < gauge₁ θ y := polyGauge_pos (fun _ => one_pos) hb hy

lemma gauge₁_nonneg (y : Fin 3 → ℝ) : 0 ≤ gauge₁ θ y := polyGauge_nonneg y

lemma le_gauge₁ (i : ι) (y : Fin 3 → ℝ) : θ i y ≤ gauge₁ θ y := by simpa [gauge₁] using le_polyGauge (φ := θ) (r := fun _ => 1) i y

lemma exists_eq_gauge₁ {y : Fin 3 → ℝ} (h : 0 < gauge₁ θ y) : ∃ i, θ i y = gauge₁ θ y := by
  obtain ⟨i, hi⟩ := exists_eq_polyGauge h
  exact ⟨i, by simpa [gauge₁] using hi⟩

lemma gauge₁_le {y : Fin 3 → ℝ} {t : ℝ} (ht : 0 ≤ t) (h : ∀ i, θ i y ≤ t) : gauge₁ θ y ≤ t := by
  rcases (gauge₁_nonneg (θ := θ) y).eq_or_lt with h0 | h0
  · rw [← h0]; exact ht
  · obtain ⟨i, hi⟩ := exists_eq_gauge₁ h0
    rw [← hi]; exact h i

lemma mem_gaugeSphere_const {ε : ℝ} (hε : 0 < ε) (y : Fin 3 → ℝ) : y ∈ gaugeSphere θ (fun _ => ε) ↔ gauge₁ θ y = ε := by
  have : polyGauge θ (fun _ => ε) y = ε⁻¹ * gauge₁ θ y := by
    rw [gauge₁, ← polyGauge_smul (inv_nonneg.2 hε.le)]
    unfold polyGauge
    congr 1; funext i; rw [map_smul, smul_eq_mul]; ring
  change polyGauge θ (fun _ => ε) y = 1 ↔ _
  rw [this, inv_mul_eq_iff_eq_mul₀ hε.ne', mul_one]

lemma gauge₁_continuousAt (x : Fin 3 → ℝ) : ContinuousAt (gauge₁ θ) x := by
  have h : ∀ i, ContinuousAt (fun y => θ i y / 1) x := fun i => by
    have := (θ i).continuous_of_finiteDimensional.continuousAt (x := x)
    simpa using this
  have key : ∀ s : Finset ι, ContinuousAt (fun y => s.fold max 0 fun i => θ i y / 1) x := fun s => by
    letI := (Fintype.equivFin ι).decidableEq
    induction s using Finset.induction_on with
    | empty => simpa using continuousAt_const
    | insert a s ha ih =>
      simp only [Finset.fold_insert ha]
      exact (h a).max ih
  exact key univ

/-- **Small bodies.** -/
lemma exists_gauge_small (hb : BoundedBody θ) {v : Fin 3 → ℝ} {p : (Fin 3 → ℝ) → Prop} (hp : ∀ᶠ x in 𝓝 v, p x) :
    ∃ ε₀ > 0, ∀ x, gauge₁ θ (x - v) ≤ ε₀ → p x := by
  obtain ⟨r, hr, h⟩ := Metric.eventually_nhds_iff.1 hp
  obtain ⟨z, hz, hmin⟩ := (isCompact_sphere (0 : Fin 3 → ℝ) 1).exists_isMinOn
    (NormedSpace.sphere_nonempty.2 zero_le_one) (fun x _ => (gauge₁_continuousAt (θ := θ) x).continuousWithinAt)
  have hz0 : z ≠ 0 := by rintro rfl; simp at hz
  have hm := gauge₁_pos hb hz0
  refine ⟨gauge₁ θ z * (r / 2), by positivity, fun x hx => h ?_⟩
  by_cases hxv : x - v = 0
  · rw [sub_eq_zero.1 hxv, dist_self]; exact hr
  · rw [dist_eq_norm]
    have hn : 0 < ‖x - v‖ := norm_pos_iff.2 hxv
    have h1 := hmin (a := ‖x - v‖⁻¹ • (x - v)) (by simp [norm_smul, hn.ne'])
    simp only [Set.mem_setOf_eq] at h1
    rw [gauge₁_smul (inv_nonneg.2 hn.le)] at h1
    have h2 : ‖x - v‖ * gauge₁ θ z ≤ gauge₁ θ (x - v) := by
      have := mul_le_mul_of_nonneg_left h1 hn.le
      rwa [mul_inv_cancel_left₀ hn.ne'] at this
    nlinarith

end gauge

/-- **Moving the vertices of a cone along the rays.** -/
theorem Triangles.exists_radial {T : Type} [Fintype T] [DecidableEq T] (Q : Triangles T) {v : Fin 3 → ℝ} (hv : ∀ t, ∃ k, Q.P t k = v)
    {s : (Fin 3 → ℝ) → ℝ} (hs : ∀ x, 0 < s x) :
    ∃ Δ : Triangles T, Δ.P = (fun t k => v + s (Q.P t k) • (Q.P t k - v)) ∧
      ∀ t k u l, Δ.P t k = Δ.P u l → Q.P t k = Q.P u l := by
  have hm : ∀ t u, MeetsProperly (fun x : {x // x ∈ Q.vts} => v + s x.1 • (x.1 - v)) (univ.image (Q.tri t)) (univ.image (Q.tri u)) := by
    intro t u w w' hw hw' h
    obtain ⟨v', hv', hvt, hvu⟩ : ∃ v' : {x // x ∈ Q.vts}, v'.1 = v ∧ v' ∈ univ.image (Q.tri t) ∧ v' ∈ univ.image (Q.tri u) := by
      obtain ⟨k, hk⟩ := hv t
      obtain ⟨l, hl⟩ := hv u
      exact ⟨Q.tri t k, hk, mem_image_of_mem _ (mem_univ _), mem_image.2 ⟨l, mem_univ _, Subtype.ext (hl.trans hk.symm)⟩⟩
    have hbdd : ∃ δ > 0, δ * ∑ x : {x // x ∈ Q.vts}, w x * s x ≤ 1 ∧ δ * ∑ x : {x // x ∈ Q.vts}, w' x * s x ≤ 1 := by
      set A := ∑ x : {x // x ∈ Q.vts}, w x * s x
      set B := ∑ x : {x // x ∈ Q.vts}, w' x * s x
      have hpos : 0 < |A| + |B| + 1 := by positivity
      refine ⟨(|A| + |B| + 1)⁻¹, by positivity, ?_, ?_⟩ <;>
        rw [inv_mul_le_iff₀ hpos] <;> linarith [le_abs_self A, le_abs_self B, abs_nonneg A, abs_nonneg B]
    obtain ⟨δ, h0, hA, hB⟩ := hbdd
    -- the weights in the given triangles
    have key : ∀ {t} {w : {x // x ∈ Q.vts} → ℝ}, IsBaryOn (univ.image (Q.tri t)) w → v' ∈ univ.image (Q.tri t) →
        δ * ∑ x : {x // x ∈ Q.vts}, w x * s x ≤ 1 →
        IsBaryOn (univ.image (Q.tri t)) (fun x => δ * (w x * s x) + if x = v' then 1 - δ * ∑ x : {x // x ∈ Q.vts}, w x * s x else 0) ∧
          realize Subtype.val (fun x => δ * (w x * s x) + if x = v' then 1 - δ * ∑ x : {x // x ∈ Q.vts}, w x * s x else 0) =
            v + δ • (realize (fun x : {x // x ∈ Q.vts} => v + s x.1 • (x.1 - v)) w - v) := by
      intro t w hw hvt hle
      refine ⟨⟨fun x => ?_, ?_, fun x hx => ?_⟩, ?_⟩
      · have := mul_nonneg h0.le (mul_nonneg (hw.1 x) (hs x).le)
        dsimp only
        split_ifs
        · linarith
        · linarith
      · rw [sum_add_distrib, ← mul_sum, sum_ite_eq']; simp
      · dsimp only
        rw [hw.2.2 x hx, if_neg (by rintro rfl; exact hx hvt)]; ring
      · have e1 : ∑ x : {x // x ∈ Q.vts}, w x = 1 := hw.2.1
        unfold realize
        simp only [add_smul, sum_add_distrib, ite_smul, zero_smul, sum_ite_eq', mem_univ, if_true, hv', smul_add, smul_sub,
          sum_sub_distrib, ← sum_smul, e1, mul_smul, ← smul_sum, one_smul, sub_smul]
        simp only [sum_smul, smul_sum, mul_smul]
        module
    obtain ⟨a1, a2⟩ := key hw hvt hA
    obtain ⟨b1, b2⟩ := key hw' hvu hB
    have h' : realize (fun x : {x // x ∈ Q.vts} => v + s x.1 • (x.1 - v)) w = realize (fun x : {x // x ∈ Q.vts} => v + s x.1 • (x.1 - v)) w' := h
    have h3 := congrFun (Q.meets t u _ _ a1 b1 (by rw [a2, b2, h']))
    have h4 : ∀ x, x ≠ v' → w x = w' x := fun x hx => by
      have := h3 x
      simp only [if_neg hx, add_zero] at this
      exact mul_right_cancel₀ (hs x).ne' (mul_left_cancel₀ h0.ne' this)
    funext x
    by_cases hx : x = v'
    · subst hx
      have e1 : ∑ x, w x = 1 := hw.2.1
      have e2 : ∑ x, w' x = 1 := hw'.2.1
      rw [← add_sum_erase _ _ (mem_univ x)] at e1 e2
      have : ∑ y ∈ univ.erase x, w y = ∑ y ∈ univ.erase x, w' y := sum_congr rfl fun y hy => h4 y (ne_of_mem_erase hy)
      linarith
    · exact h4 x hx
  obtain ⟨Δ, h1, h2⟩ := exists_triangles (f := fun x : {x // x ∈ Q.vts} => v + s x.1 • (x.1 - v)) (tri := Q.tri)
    (fun t k l h => Q.injective t (congrArg Subtype.val h))
    (fun x y h => Q.coh (by
      obtain ⟨h1, h2⟩ := Prod.ext_iff.1 h
      exact Prod.ext (congrArg Subtype.val h1) (congrArg Subtype.val h2))) hm
  refine ⟨Δ, h1, fun t k u l h => congrArg Subtype.val (h2 t k u l ?_)⟩
  rw [h1] at h; exact h

lemma exists_of_hull_three {v a b x : Fin 3 → ℝ} (h : x ∈ convexHull ℝ {v, a, b}) :
    ∃ β γ : ℝ, 0 ≤ β ∧ 0 ≤ γ ∧ β + γ ≤ 1 ∧ x = v + β • (a - v) + γ • (b - v) := by
  rw [convexHull_insert (by simp), convexHull_pair] at h
  simp only [convexJoin_singleton_left, Set.mem_iUnion, exists_prop] at h
  obtain ⟨y, hy, hx⟩ := h
  rw [segment_eq_image'] at hx hy
  obtain ⟨r, ⟨r0, r1⟩, rfl⟩ := hy
  obtain ⟨s, ⟨s0, s1⟩, rfl⟩ := hx
  exact ⟨s * (1 - r), s * r, mul_nonneg s0 (by linarith), mul_nonneg s0 r0, by nlinarith, by module⟩

lemma mem_hull_three' {v a b : Fin 3 → ℝ} {β γ : ℝ} (hβ : 0 ≤ β) (hγ : 0 ≤ γ) (h : β + γ ≤ 1) :
    v + β • (a - v) + γ • (b - v) ∈ convexHull ℝ {v, a, b} := by
  have := mem_hull_three (a := v) (b := a) (c := b) (i := 1 - β - γ) (j := β) (k := γ) (by linarith) hβ hγ (by ring)
  convert this using 1; module

lemma Triangles.frame_of_is {T : Type} (Q : Triangles T) {t : T} {a b c : Fin 3 → ℝ} (h : Is Q.P t a b c) : Frame ℝ a b c := by
  have rot : ∀ {p q r : Fin 3 → ℝ}, Frame ℝ p q r → Frame ℝ q r p := fun {p q r} h u w e => by
    obtain ⟨h1, h2⟩ := h (-u - w) u (by rw [← e]; module)
    exact ⟨h2, by linarith⟩
  obtain ⟨k, rfl, rfl, rfl⟩ := h
  fin_cases k
  exacts [Q.frame t, rot (Q.frame t), rot (rot (Q.frame t))]

/-- A vertex that is in a triangle is a vertex of this triangle. -/
lemma Triangles.mem_starAt_of_hull {T : Type} [Fintype T] (Q : Triangles T) {t u : T} {v : Fin 3 → ℝ} (h : t ∈ Q.starAt v)
    (hu : v ∈ convexHull ℝ (Set.range (Q.P u))) : u ∈ Q.starAt v := by
  obtain ⟨a, b, hab⟩ := Triangles.exists_is_star h
  by_contra hn
  have h1 := Q.meet t u v (subset_convexHull ℝ _ (by rw [hab.range_eq]; exact Or.inl rfl)) hu
  have h2 : Set.range (Q.P t) ∩ Set.range (Q.P u) ⊆ {a, b} := by
    rintro x ⟨hx, k, hk⟩
    rw [hab.range_eq] at hx
    refine hx.resolve_left ?_
    rintro rfl; exact hn (Triangles.mem_starAt.2 ⟨k, hk⟩)
  have h3 := convexHull_mono (𝕜 := ℝ) h2 h1
  rw [convexHull_pair, segment_eq_image'] at h3
  obtain ⟨r, -, hr⟩ := h3
  obtain ⟨h4, h5⟩ := Q.frame_of_is hab (1 - r) r (by dsimp only at hr; rw [← hr]; module)
  linarith

lemma eq_of_sided {f w : Fin 3 → ℝ} {c : ℝ} (h : (∀ k, f k ≤ c) ∨ ∀ k, c ≤ f k) (hw : ∀ k, 0 ≤ w k) (h1 : ∑ k, w k = 1)
    (h2 : ∑ k, w k * f k = c) {k : Fin 3} (hk : 0 < w k) : f k = c := by
  have h3 : ∑ k, w k * (f k - c) = 0 := by
    simp only [mul_sub, sum_sub_distrib, ← sum_mul, h1, h2]; ring
  rcases h with h | h
  · have h4 : ∑ k, w k * (c - f k) = 0 := by
      rw [← neg_eq_zero, ← h3, ← sum_neg_distrib]; exact sum_congr rfl fun k _ => by ring
    have := (sum_eq_zero_iff_of_nonneg fun k _ => mul_nonneg (hw k) (sub_nonneg.2 (h k))).1 h4 k (mem_univ _)
    linarith [(mul_eq_zero.1 this).resolve_left hk.ne']
  · have := (sum_eq_zero_iff_of_nonneg fun k _ => mul_nonneg (hw k) (sub_nonneg.2 (h k))).1 h3 k (mem_univ _)
    linarith [(mul_eq_zero.1 this).resolve_left hk.ne']

set_option maxHeartbeats 1000000 in
/-- **The sphere in a small convex body around a vertex.** -/
theorem Triangles.TriSphere.exists_star_disc {ι : Type} [Fintype ι] [Nonempty ι] {θ : ι → (Fin 3 → ℝ) →ₗ[ℝ] ℝ} (hb : BoundedBody θ)
    {S : Type} [Fintype S] [DecidableEq S] {Q : Triangles S} (hQ : Q.TriSphere) {v : Fin 3 → ℝ} (hv : v ∈ area ℝ Q.P univ) :
    ∃ ε₀ > 0, ∀ ε : ℝ, 0 < ε → ε ≤ ε₀ → ∃ (T : Type) (_ : Fintype T) (_ : DecidableEq T) (Δ : Triangles T), Δ.TriDisc ∧
      area ℝ Δ.P univ = {x ∈ area ℝ Q.P univ | gauge₁ θ (x - v) ≤ ε} ∧
        edgeUnion ℝ (bd Δ.P univ) = {x ∈ area ℝ Q.P univ | gauge₁ θ (x - v) = ε} ∧
          area ℝ Δ.P univ = coneOver v (edgeUnion ℝ (bd Δ.P univ)) := by
  obtain ⟨S', _, _, Q', h1, h2, h3⟩ := hQ.exists_sided
    ((univ : Finset (ι × ι)).toList.map fun p => (θ p.1 - θ p.2, (θ p.1 - θ p.2) v))
  rw [← h2] at hv ⊢
  have side : ∀ i j t, (∀ k, (θ i - θ j) (Q'.P t k) ≤ (θ i - θ j) v) ∨ ∀ k, (θ i - θ j) v ≤ (θ i - θ j) (Q'.P t k) := fun i j t =>
    h3 _ (List.mem_map.2 ⟨(i, j), mem_toList.2 (mem_univ _), rfl⟩) t
  -- the point is a vertex
  have hvt : ∃ t k, Q'.P t k = v := by
    obtain ⟨t, -, ht⟩ := Set.mem_iUnion₂.1 hv
    obtain ⟨w, w0, w1, w2⟩ := mem_hull_range.1 ht
    obtain ⟨k, hk⟩ : ∃ k, 0 < w k := by
      by_contra hn
      push_neg at hn
      linarith [sum_nonpos fun k (_ : k ∈ univ) => hn k]
    have h4 : ∀ i j, (θ i - θ j) (Q'.P t k) = (θ i - θ j) v := fun i j =>
      eq_of_sided (side i j t) w0 w1 (by rw [← w2, map_sum]; exact sum_congr rfl fun k _ => by rw [map_smul, smul_eq_mul]) hk
    refine ⟨t, k, sub_eq_zero.1 ?_⟩
    obtain ⟨i₀⟩ := ‹Nonempty ι›
    have h5 : ∀ i, θ i (Q'.P t k - v) = θ i₀ (Q'.P t k - v) := fun i => by
      have := h4 i i₀
      simp only [LinearMap.sub_apply] at this
      rw [map_sub, map_sub]; linarith
    rcases le_total (θ i₀ (Q'.P t k - v)) 0 with h | h
    · exact hb _ fun i => (h5 i).trans_le h
    · exact neg_eq_zero.1 (hb _ fun i => by rw [map_neg, h5 i]; linarith)
  obtain ⟨hc, hbn, he, hf, -⟩ := h1.star hvt
  set X := Q'.starAt v with hX
  obtain ⟨d1, d2, d3⟩ := Triangles.TriDisc.part hc hbn he hf
  have hXt : ∀ t : {s // s ∈ X}, ∃ k, (Q'.part X).P t k = v := fun t => (Triangles.mem_starAt (Q := Q') (t := t.1)).1 t.2
  -- the gauge is linear on each triangle at the vertex
  obtain ⟨j₀⟩ := ‹Nonempty ι›
  have hlin : ∀ t, ∃ i, ∀ k, gauge₁ θ (Q'.P t k - v) = θ i (Q'.P t k - v) ∨ t ∉ X := fun t => by
    by_cases ht : t ∈ X
    swap
    · exact ⟨j₀, fun _ => Or.inr ht⟩
    obtain ⟨i, -, hi⟩ := exists_max_image univ (fun i => ∑ k, θ i (Q'.P t k - v)) ⟨j₀, mem_univ _⟩
    have h4 : ∀ j k, θ j (Q'.P t k - v) ≤ θ i (Q'.P t k - v) := by
      intro j
      by_contra hn
      push_neg at hn
      obtain ⟨k, hk⟩ := hn
      rcases side i j t with h | h
      · have : ∑ k, θ i (Q'.P t k - v) < ∑ k, θ j (Q'.P t k - v) := sum_lt_sum (fun k _ => by
          have := h k
          simp only [LinearMap.sub_apply, map_sub] at this ⊢; linarith) ⟨k, mem_univ _, hk⟩
        exact absurd (hi j (mem_univ _)) (not_le.2 this)
      · have := h k
        simp only [LinearMap.sub_apply, map_sub] at this hk; linarith
    refine ⟨i, fun k => Or.inl (le_antisymm ?_ (le_gauge₁ _ _))⟩
    by_cases h0 : Q'.P t k - v = 0
    · rw [h0, gauge₁_zero, map_zero]
    · obtain ⟨j, hj⟩ := exists_eq_gauge₁ (gauge₁_pos hb h0)
      rw [← hj]; exact h4 j k
  choose I hI using hlin
  -- small bodies
  obtain ⟨ε₀, h0, hε₀⟩ := exists_gauge_small hb (v := v) (p := fun x => x ∉ area ℝ Q'.P (univ \ X) ∧ ∀ y ∈ verts Q'.P univ, y ≠ v → x ≠ y) (by
    refine Filter.Eventually.and ?_ ((Finset.eventually_all _).2 fun y _ => ?_)
    · refine (isClosed_area Q' _).isOpen_compl.eventually_mem fun h => ?_
      obtain ⟨u, hu, h⟩ := Set.mem_iUnion₂.1 h
      obtain ⟨t, ht⟩ := hvt
      exact (mem_sdiff.1 hu).2 (Q'.mem_starAt_of_hull (Triangles.mem_starAt.2 ht) h)
    · by_cases hy : y = v
      · exact Filter.Eventually.of_forall fun _ h => absurd hy h
      · filter_upwards [isOpen_ne.eventually_mem (Ne.symm hy)] with x hx _ using hx)
  refine ⟨ε₀, h0, fun ε hε hεε => ?_⟩
  have big : ∀ t k, Q'.P t k ≠ v → ε < gauge₁ θ (Q'.P t k - v) := fun t k h => by
    by_contra hn
    exact (hε₀ (Q'.P t k) (by linarith)).2 _ (mem_verts.2 ⟨t, mem_univ _, k, rfl⟩) h rfl
  let s : (Fin 3 → ℝ) → ℝ := fun x => if x = v then 1 else ε / gauge₁ θ (x - v)
  have hs : ∀ x, 0 < s x := fun x => by
    dsimp only [s]
    split_ifs with h
    · exact one_pos
    · exact div_pos hε (gauge₁_pos hb (sub_ne_zero.2 h))
  let f : (Fin 3 → ℝ) → Fin 3 → ℝ := fun x => v + s x • (x - v)
  obtain ⟨Δ, e1, e2⟩ := (Q'.part X).exists_radial hXt hs
  have hfin : ∀ x ∈ verts (Q'.part X).P univ, ∀ y ∈ verts (Q'.part X).P univ, f x = f y → x = y := by
    intro x hx y hy h
    obtain ⟨t, -, k, rfl⟩ := mem_verts.1 hx
    obtain ⟨u, -, l, rfl⟩ := mem_verts.1 hy
    exact e2 t k u l (by rw [e1]; exact h)
  have hPf : Δ.P = fun t k => f ((Q'.part X).P t k) := e1
  have hdisc : Δ.TriDisc := by
    refine ⟨by rw [hPf]; exact conn_map d1.conn, by rw [hPf, bd_map hfin]; exact d1.bdne.image _, by rw [hPf, eul_map hfin]; exact d1.euler,
      by rw [hPf]; exact fanOn_map hfin d1.fan⟩
  -- the shape of one triangle
  have shape : ∀ t a b, Is Q'.P t v a b → ∃ A B : ℝ, ε < A ∧ ε < B ∧ f a = v + (ε / A) • (a - v) ∧ f b = v + (ε / B) • (b - v) ∧
      ∀ β γ : ℝ, 0 ≤ β → 0 ≤ γ → gauge₁ θ (β • (a - v) + γ • (b - v)) = β * A + γ * B := by
    intro t a b h
    obtain ⟨n1, -, n3⟩ := Triangles.ne_of_is h
    have ht : t ∈ X := by obtain ⟨k, hk, -⟩ := h; exact Triangles.mem_starAt.2 ⟨k, hk⟩
    obtain ⟨k, -, rfl, rfl⟩ := h
    have a1 := (hI t (k + 1)).resolve_right (not_not.2 ht)
    have a2 := (hI t (k + 2)).resolve_right (not_not.2 ht)
    refine ⟨_, _, big _ _ (Ne.symm n1), big _ _ n3, by simp only [f, s, if_neg (Ne.symm n1)], by simp only [f, s, if_neg n3],
      fun β γ h4 h5 => le_antisymm (gauge₁_le (by nlinarith [gauge₁_nonneg (θ := θ) (Q'.P t (k + 1) - v), gauge₁_nonneg (θ := θ) (Q'.P t (k + 2) - v)])
        fun j => ?_) ?_⟩
    · rw [map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul]
      exact add_le_add (mul_le_mul_of_nonneg_left (le_gauge₁ _ _) h4) (mul_le_mul_of_nonneg_left (le_gauge₁ _ _) h5)
    · rw [a1, a2]
      refine le_trans (le_of_eq ?_) (le_gauge₁ (I t) _)
      rw [map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul]
  -- the triangles of the disc and of its boundary
  have hr : ∀ t : {s // s ∈ X}, ∃ a b, Is Q'.P t v a b ∧ Set.range (Δ.P t) = {v, f a, f b} := fun t => by
    obtain ⟨a, b, h⟩ := Triangles.exists_is_star t.2
    refine ⟨a, b, h, ?_⟩
    have : Is Δ.P t (f v) (f a) (f b) := by
      obtain ⟨k, h4, h5, h6⟩ := h
      rw [hPf]
      exact ⟨k, congrArg f h4, congrArg f h5, congrArg f h6⟩
    rw [this.range_eq]; simp [f]
  have hbd : edgeUnion ℝ (bd Δ.P univ) = ⋃ e ∈ bd Q'.P X, segment ℝ (f e.1) (f e.2) := by
    rw [hPf, bd_map hfin, d3]
    unfold edgeUnion
    rw [Finset.set_biUnion_finset_image]; rfl
  have near : ∀ x ∈ area ℝ Q'.P univ, gauge₁ θ (x - v) ≤ ε → ∃ t a b, t ∈ X ∧ Is Q'.P t v a b ∧ x ∈ convexHull ℝ {v, a, b} := by
    intro x hx hxε
    obtain ⟨t, -, ht⟩ := Set.mem_iUnion₂.1 hx
    have htX : t ∈ X := by
      by_contra hn
      exact (hε₀ x (hxε.trans hεε)).1 (Set.mem_iUnion₂.2 ⟨t, mem_sdiff.2 ⟨mem_univ _, hn⟩, ht⟩)
    obtain ⟨a, b, h⟩ := Triangles.exists_is_star htX
    exact ⟨t, a, b, htX, h, by rwa [← h.range_eq]⟩
  have harea : area ℝ Δ.P univ = {x ∈ area ℝ Q'.P univ | gauge₁ θ (x - v) ≤ ε} := by
    ext x
    constructor
    · intro hx
      obtain ⟨t, -, ht⟩ := Set.mem_iUnion₂.1 hx
      obtain ⟨a, b, h, h4⟩ := hr t
      obtain ⟨A, B, hA, hB, fa, fb, hg⟩ := shape _ a b h
      rw [h4] at ht
      obtain ⟨β, γ, g1, g2, g3, rfl⟩ := exists_of_hull_three ht
      have hA0 : 0 < A := hε.trans hA
      have hB0 : 0 < B := hε.trans hB
      have q1 : 0 ≤ ε / A := by positivity
      have q2 : 0 ≤ ε / B := by positivity
      have e3 : v + β • (f a - v) + γ • (f b - v) = v + (β * (ε / A)) • (a - v) + (γ * (ε / B)) • (b - v) := by
        rw [fa, fb]; module
      rw [e3]
      constructor
      · refine Set.mem_iUnion₂.2 ⟨t, mem_univ _, ?_⟩
        rw [h.range_eq]
        refine mem_hull_three' (by positivity) (by positivity) ?_
        have := (div_le_one hA0).2 hA.le
        have := (div_le_one hB0).2 hB.le
        nlinarith
      · rw [show v + (β * (ε / A)) • (a - v) + (γ * (ε / B)) • (b - v) - v = (β * (ε / A)) • (a - v) + (γ * (ε / B)) • (b - v) by module,
          hg _ _ (by positivity) (by positivity), mul_assoc, mul_assoc, div_mul_cancel₀ _ hA0.ne', div_mul_cancel₀ _ hB0.ne']
        nlinarith
    · rintro ⟨hx, hxε⟩
      obtain ⟨t, a, b, ht, h, h5⟩ := near x hx hxε
      obtain ⟨a', b', h', h4⟩ := hr ⟨t, ht⟩
      obtain ⟨rfl, rfl⟩ : a = a' ∧ b = b' := by
        obtain ⟨k, i1, i2, i3⟩ := h
        obtain ⟨l, j1, j2, j3⟩ := h'
        obtain rfl := Q'.injective t (i1.trans j1.symm)
        exact ⟨i2.symm.trans j2, i3.symm.trans j3⟩
      obtain ⟨A, B, hA, hB, fa, fb, hg⟩ := shape _ a b h
      obtain ⟨β, γ, g1, g2, g3, rfl⟩ := exists_of_hull_three h5
      have hA0 : 0 < A := hε.trans hA
      have hB0 : 0 < B := hε.trans hB
      rw [add_assoc, add_sub_cancel_left, hg _ _ g1 g2] at hxε
      refine Set.mem_iUnion₂.2 ⟨⟨t, ht⟩, mem_univ _, ?_⟩
      rw [h4]
      have e3 : v + β • (a - v) + γ • (b - v) = v + (β * A / ε) • (f a - v) + (γ * B / ε) • (f b - v) := by
        rw [fa, fb, add_sub_cancel_left, add_sub_cancel_left, smul_smul, smul_smul, show β * A / ε * (ε / A) = β by
          rw [div_mul_div_cancel₀ hε.ne', mul_div_cancel_right₀ _ hA0.ne'] , show γ * B / ε * (ε / B) = γ by
          rw [div_mul_div_cancel₀ hε.ne', mul_div_cancel_right₀ _ hB0.ne']]
      rw [e3]
      exact mem_hull_three' (by positivity) (by positivity) (by rw [← add_div]; exact (div_le_one hε).2 hxε)
  have hedge : ∀ {a b : Fin 3 → ℝ}, (a, b) ∈ bd Q'.P X → ∃ t, t ∈ X ∧ Is Q'.P t v a b := fun h => by
    obtain ⟨t, h⟩ := h1.mem_bd_star.1 h
    exact ⟨t, by obtain ⟨k, hk, -⟩ := h; exact Triangles.mem_starAt.2 ⟨k, hk⟩, h⟩
  have hJ : edgeUnion ℝ (bd Δ.P univ) = {x ∈ area ℝ Q'.P univ | gauge₁ θ (x - v) = ε} := by
    ext x
    rw [hbd]
    constructor
    · intro hx
      have hxΔ : x ∈ area ℝ Δ.P univ := by
        rw [← hbd] at hx
        exact Δ.edgeUnion_subset (fun e he => (mem_bd.1 he).1) hx
      rw [harea] at hxΔ
      refine ⟨hxΔ.1, ?_⟩
      obtain ⟨⟨a, b⟩, he, hx⟩ := Set.mem_iUnion₂.1 hx
      obtain ⟨t, -, h⟩ := hedge he
      obtain ⟨A, B, hA, hB, fa, fb, hg⟩ := shape _ a b h
      have hA0 : 0 < A := hε.trans hA
      have hB0 : 0 < B := hε.trans hB
      rw [segment_eq_image'] at hx
      obtain ⟨r, ⟨r0, r1⟩, rfl⟩ := hx
      have r2 : 0 ≤ 1 - r := by linarith
      dsimp only
      rw [show f a + r • (f b - f a) - v = ((1 - r) * (ε / A)) • (a - v) + (r * (ε / B)) • (b - v) by rw [fa, fb]; module,
          hg _ _ (by positivity) (by positivity), mul_assoc, mul_assoc, div_mul_cancel₀ _ hA0.ne', div_mul_cancel₀ _ hB0.ne']
      ring
    · rintro ⟨hx, hxε⟩
      obtain ⟨t, a, b, ht, h, h5⟩ := near x hx hxε.le
      obtain ⟨A, B, hA, hB, fa, fb, hg⟩ := shape _ a b h
      obtain ⟨β, γ, g1, g2, g3, rfl⟩ := exists_of_hull_three h5
      have hA0 : 0 < A := hε.trans hA
      have hB0 : 0 < B := hε.trans hB
      rw [add_assoc, add_sub_cancel_left, hg _ _ g1 g2] at hxε
      refine Set.mem_iUnion₂.2 ⟨(a, b), h1.mem_bd_star.2 ⟨t, h⟩, ?_⟩
      rw [segment_eq_image']
      have e4 : 1 - γ * B / ε = β * A / ε := by rw [eq_div_iff hε.ne', sub_mul, div_mul_cancel₀ _ hε.ne']; linarith
      refine ⟨γ * B / ε, ⟨by positivity, by have : 0 ≤ β * A / ε := by positivity
                                            linarith⟩, ?_⟩
      dsimp only
      rw [show f a + (γ * B / ε) • (f b - f a) = v + (1 - γ * B / ε) • (f a - v) + (γ * B / ε) • (f b - v) by module, e4, fa, fb,
        add_sub_cancel_left, add_sub_cancel_left, smul_smul, smul_smul, show β * A / ε * (ε / A) = β by
          rw [div_mul_div_cancel₀ hε.ne', mul_div_cancel_right₀ _ hA0.ne'] , show γ * B / ε * (ε / B) = γ by
          rw [div_mul_div_cancel₀ hε.ne', mul_div_cancel_right₀ _ hB0.ne']]
  refine ⟨_, inferInstance, inferInstance, Δ, hdisc, harea, hJ, ?_⟩
  ext x
  constructor
  · intro hx
    obtain ⟨t, -, ht⟩ := Set.mem_iUnion₂.1 hx
    obtain ⟨a, b, h, h4⟩ := hr t
    rw [h4] at ht
    obtain ⟨β, γ, g1, g2, g3, rfl⟩ := exists_of_hull_three ht
    have hab : ∀ r : ℝ, 0 ≤ r → r ≤ 1 → f a + r • (f b - f a) ∈ edgeUnion ℝ (bd Δ.P univ) := fun r r0 r1 => by
      rw [hbd]
      refine Set.mem_iUnion₂.2 ⟨(a, b), h1.mem_bd_star.2 ⟨t, h⟩, ?_⟩
      rw [segment_eq_image']
      exact ⟨r, ⟨r0, r1⟩, rfl⟩
    rcases (add_nonneg g1 g2).eq_or_lt with h0 | h0
    · obtain rfl : β = 0 := by linarith
      obtain rfl : γ = 0 := by linarith
      exact ⟨_, hab 0 le_rfl zero_le_one, 0, le_rfl, zero_le_one, by simp⟩
    · refine ⟨_, hab (γ / (β + γ)) (by positivity) ((div_le_one h0).2 (by linarith)), β + γ, h0.le, g3, ?_⟩
      rw [AffineMap.lineMap_apply_module']
      have e5 : (β + γ) * (γ / (β + γ)) = γ := mul_div_cancel₀ _ h0.ne'
      rw [show (β + γ) • (f a + (γ / (β + γ)) • (f b - f a) - v) + v = v + (β + γ - (β + γ) * (γ / (β + γ))) • (f a - v) +
        ((β + γ) * (γ / (β + γ))) • (f b - v) by module, e5, add_sub_cancel_right]
  · rintro ⟨y, hy, r, r0, r1, rfl⟩
    rw [hbd] at hy
    obtain ⟨⟨a, b⟩, he, hy⟩ := Set.mem_iUnion₂.1 hy
    obtain ⟨t, ht, h⟩ := hedge he
    obtain ⟨a', b', h', h4⟩ := hr ⟨t, ht⟩
    obtain ⟨rfl, rfl⟩ : a = a' ∧ b = b' := by
      obtain ⟨k, i1, i2, i3⟩ := h
      obtain ⟨l, j1, j2, j3⟩ := h'
      obtain rfl := Q'.injective t (i1.trans j1.symm)
      exact ⟨i2.symm.trans j2, i3.symm.trans j3⟩
    refine Set.mem_iUnion₂.2 ⟨⟨t, ht⟩, mem_univ _, ?_⟩
    rw [h4]
    have c1 := (convex_convexHull ℝ ({v, f a, f b} : Set (Fin 3 → ℝ))).segment_subset (subset_convexHull ℝ _ (Or.inr (Or.inl rfl)))
      (subset_convexHull ℝ _ (Or.inr (Or.inr rfl))) hy
    refine (convex_convexHull ℝ ({v, f a, f b} : Set (Fin 3 → ℝ))).segment_subset (subset_convexHull ℝ _ (Or.inl rfl)) c1 ?_
    rw [segment_eq_image_lineMap]
    exact ⟨r, ⟨r0, r1⟩, rfl⟩

end QOU.MathlibExt.PL
