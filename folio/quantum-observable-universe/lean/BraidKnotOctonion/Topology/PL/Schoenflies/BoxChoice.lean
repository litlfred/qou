/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.BoxGerm
import BraidKnotOctonion.Topology.PL.Schoenflies.CutSphere
import BraidKnotOctonion.Topology.PL.Schoenflies.FlatArea

set_option autoImplicit false

/-!
# The choice of the box

* `exists_generic_form` : a linear form that is not zero at finitely many given vectors.
* `Triangles.exists_box_params` : coordinates `X, Y` and a flatness `κ` such that the sides of the box meet the triangles at `v` well.
* `Triangles.TriSphere.exists_star_near` : near `v` the sphere consists of the triangles at `v` without the opposite edges.
* `level_iff_of_vertices` : at a level without vertices the curves just below and just above are the same.
-/

namespace QOU.MathlibExt.PL

open Finset Shelling Topology

/-- Finitely many linear equations that are not trivial have a common non-solution. -/
lemma exists_avoid {κ : Type} [Finite κ] (A B : κ → ℝ) (h : ∀ k, A k ≠ 0 ∨ B k ≠ 0) : ∃ r : ℝ, ∀ k, A k * r + B k ≠ 0 := by
  have hf : (⋃ k, {r : ℝ | A k * r + B k = 0}).Finite := Set.finite_iUnion fun k => by
    refine Set.Subsingleton.finite fun r hr s hs => ?_
    have hr : A k * r + B k = 0 := hr
    have hs : A k * s + B k = 0 := hs
    have hA : A k ≠ 0 := fun h0 => by
      rw [h0, zero_mul, zero_add] at hr
      exact (h k).elim (fun h => h h0) fun h => h hr
    exact mul_left_cancel₀ hA (by linarith)
  obtain ⟨r, hr⟩ := hf.infinite_compl.nonempty
  exact ⟨r, fun k h => hr (Set.mem_iUnion.2 ⟨k, h⟩)⟩

/-- **A generic linear form.** -/
theorem exists_generic_form (F : Finset (Fin 3 → ℝ)) (hF : ∀ w ∈ F, w ≠ 0) : ∃ φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ, ∀ w ∈ F, φ w ≠ 0 := by
  induction F using Finset.induction_on with
  | empty => exact ⟨0, by simp⟩
  | insert w F _ ih =>
    obtain ⟨φ, hφ⟩ := ih fun u hu => hF u (mem_insert_of_mem hu)
    obtain ⟨i, hi⟩ := Function.ne_iff.1 (hF w (mem_insert_self _ _))
    let π : (Fin 3 → ℝ) →ₗ[ℝ] ℝ := LinearMap.proj i
    obtain ⟨r, hr⟩ := exists_avoid (κ := {u // u ∈ insert w F}) (fun u => π u.1) (fun u => φ u.1) fun u => by
      rcases mem_insert.1 u.2 with h | h
      · exact Or.inl (by dsimp only; rw [h]; exact hi)
      · exact Or.inr (hφ _ h)
    refine ⟨φ + r • π, fun u hu => ?_⟩
    have := hr ⟨u, hu⟩
    rw [LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul, add_comm, mul_comm]; exact this

/-- Three independent forms are coordinates. -/
lemma exists_dualCoords {φ X Y : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} (h : ∀ z, φ z = 0 → X z = 0 → Y z = 0 → z = 0) :
    ∃ e f₁ f₂, DualCoords φ X Y e f₁ f₂ := by
  let F : (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ) := LinearMap.pi ![φ, X, Y]
  have h0 : ∀ z, F z 0 = φ z := fun z => rfl
  have h1 : ∀ z, F z 1 = X z := fun z => rfl
  have h2 : ∀ z, F z 2 = Y z := fun z => rfl
  have hinj : Function.Injective F := by
    rw [injective_iff_map_eq_zero]
    intro z hz
    exact h z (by rw [← h0, hz]; rfl) (by rw [← h1, hz]; rfl) (by rw [← h2, hz]; rfl)
  have hsurj : Function.Surjective F := LinearMap.injective_iff_surjective.1 hinj
  obtain ⟨e, he⟩ := hsurj ![1, 0, 0]
  obtain ⟨f₁, hf₁⟩ := hsurj ![0, 1, 0]
  obtain ⟨f₂, hf₂⟩ := hsurj ![0, 0, 1]
  have a1 : φ e = 1 := by rw [← h0, he]; rfl
  have a2 : X e = 0 := by rw [← h1, he]; rfl
  have a3 : Y e = 0 := by rw [← h2, he]; rfl
  have b1 : φ f₁ = 0 := by rw [← h0, hf₁]; rfl
  have b2 : X f₁ = 1 := by rw [← h1, hf₁]; rfl
  have b3 : Y f₁ = 0 := by rw [← h2, hf₁]; rfl
  have c1 : φ f₂ = 0 := by rw [← h0, hf₂]; rfl
  have c2 : X f₂ = 0 := by rw [← h1, hf₂]; rfl
  have c3 : Y f₂ = 1 := by rw [← h2, hf₂]; rfl
  refine ⟨e, f₁, f₂, a1, a2, a3, b1, b2, b3, c1, c2, c3, fun z => sub_eq_zero.1 (h _ ?_ ?_ ?_)⟩ <;>
    simp [a1, a2, a3, b1, b2, b3, c1, c2, c3]

/-- **Flat boxes in general position.** -/
theorem exists_box_params {κ : Type} [Finite κ] {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {e₀ : Fin 3 → ℝ} (he : φ e₀ = 1) (p q : κ → Fin 3 → ℝ)
    (hp : ∀ k, φ (p k) ≠ 0) (hq : ∀ k, φ (q k) ≠ 0) (hpq : ∀ k, (φ (p k))⁻¹ • p k - (φ (q k))⁻¹ • q k ≠ 0) :
    ∃ (X Y : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (e f₁ f₂ : Fin 3 → ℝ) (r C : ℝ), DualCoords φ X Y e f₁ f₂ ∧ 0 < r ∧ 0 < C ∧ 2 * C ≤ r ∧
      ∀ k, (∀ i, |sideForm X Y i (p k)| ≤ C * |φ (p k)|) ∧ (∀ i, |sideForm X Y i (q k)| ≤ C * |φ (q k)|) ∧
        ∀ i j, i ≠ j → 8 * C ^ 2 < r * |sideForm X Y i ((φ (p k))⁻¹ • p k - (φ (q k))⁻¹ • q k) -
          sideForm X Y j ((φ (p k))⁻¹ • p k - (φ (q k))⁻¹ • q k)| := by
  haveI := Fintype.ofFinite κ
  obtain ⟨X, Y₀, hXY⟩ := exists_flat_coords he
  set w : κ → Fin 3 → ℝ := fun k => (φ (p k))⁻¹ • p k - (φ (q k))⁻¹ • q k with hw
  have φw : ∀ k, φ (w k) = 0 := fun k => by
    simp only [hw, map_sub, map_smul, smul_eq_mul, inv_mul_cancel₀ (hp k), inv_mul_cancel₀ (hq k), sub_self]
  have hw0 : ∀ k, X (w k) = 0 → Y₀ (w k) ≠ 0 := fun k h1 h2 => hpq k (hXY _ (φw k) h1 h2)
  obtain ⟨l, hl⟩ := exists_avoid (κ := κ × Fin 3) (fun k => ![-X (w k.1), X (w k.1), 2 * X (w k.1)] k.2)
    (fun k => ![X (w k.1) - Y₀ (w k.1), 2 * X (w k.1) + Y₀ (w k.1), X (w k.1) + 2 * Y₀ (w k.1)] k.2) (by
      rintro ⟨k, i⟩
      by_cases h : X (w k) = 0
      · right
        have := hw0 k h
        fin_cases i <;> simp [h, this]
      · left; fin_cases i <;> simp [h])
  set Y := Y₀ + l • X with hY
  have hXY' : ∀ z, φ z = 0 → X z = 0 → Y z = 0 → z = 0 := fun z h1 h2 h3 => hXY z h1 h2 (by
    rw [hY, LinearMap.add_apply, LinearMap.smul_apply, h2, smul_zero, add_zero] at h3; exact h3)
  obtain ⟨e, f₁, f₂, H⟩ := exists_dualCoords hXY'
  have hne : ∀ k i j, i ≠ j → sideForm X Y i (w k) - sideForm X Y j (w k) ≠ 0 := by
    intro k i j hij
    have a0 : (-X (w k)) * l + (X (w k) - Y₀ (w k)) ≠ 0 := hl (k, 0)
    have a1 : X (w k) * l + (2 * X (w k) + Y₀ (w k)) ≠ 0 := hl (k, 1)
    have a2 : 2 * X (w k) * l + (X (w k) + 2 * Y₀ (w k)) ≠ 0 := hl (k, 2)
    have s0 : sideForm X Y 0 (w k) = X (w k) := rfl
    have s1 : sideForm X Y 1 (w k) = Y₀ (w k) + l * X (w k) := rfl
    have s2 : sideForm X Y 2 (w k) = -X (w k) - (Y₀ (w k) + l * X (w k)) := rfl
    have e01 : sideForm X Y 0 (w k) - sideForm X Y 1 (w k) ≠ 0 := by
      rw [s0, s1]; intro h; exact a0 (by linarith)
    have e02 : sideForm X Y 0 (w k) - sideForm X Y 2 (w k) ≠ 0 := by
      rw [s0, s2]; intro h; exact a1 (by linarith)
    have e12 : sideForm X Y 1 (w k) - sideForm X Y 2 (w k) ≠ 0 := by
      rw [s1, s2]; intro h; exact a2 (by linarith)
    fin_cases i <;> fin_cases j
    · exact absurd rfl hij
    · exact e01
    · exact e02
    · intro h; exact e01 (by rw [← neg_eq_zero, neg_sub]; exact h)
    · exact absurd rfl hij
    · exact e12
    · intro h; exact e02 (by rw [← neg_eq_zero, neg_sub]; exact h)
    · intro h; exact e12 (by rw [← neg_eq_zero, neg_sub]; exact h)
    · exact absurd rfl hij
  set c : κ × Fin 3 → ℝ := fun k => |sideForm X Y k.2 (p k.1)| / |φ (p k.1)| + |sideForm X Y k.2 (q k.1)| / |φ (q k.1)| with hc
  have hc0 : ∀ k, 0 ≤ c k := fun k => by positivity
  set C := 1 + ∑ k, c k with hC
  have hCc : ∀ k, c k ≤ C := fun k => by
    have := single_le_sum (fun k _ => hc0 k) (mem_univ k)
    linarith
  have hC0 : 0 < C := by have := sum_nonneg fun k (_ : k ∈ univ) => hc0 k; linarith
  set d : κ × Fin 3 × Fin 3 → ℝ := fun k => 8 * C ^ 2 / |sideForm X Y k.2.1 (w k.1) - sideForm X Y k.2.2 (w k.1)| with hd
  have hd0 : ∀ k, 0 ≤ d k := fun k => by positivity
  refine ⟨X, Y, e, f₁, f₂, 2 * C + 1 + ∑ k, d k, C, H, ?_, hC0, ?_, fun k => ⟨fun i => ?_, fun i => ?_, fun i j hij => ?_⟩⟩
  · have := sum_nonneg fun k (_ : k ∈ univ) => hd0 k; linarith
  · have := sum_nonneg fun k (_ : k ∈ univ) => hd0 k; linarith
  · rw [← div_le_iff₀ (abs_pos.2 (hp k))]
    refine le_trans ?_ (hCc (k, i))
    exact le_add_of_nonneg_right (by positivity)
  · rw [← div_le_iff₀ (abs_pos.2 (hq k))]
    refine le_trans ?_ (hCc (k, i))
    exact le_add_of_nonneg_left (by positivity)
  · have h1 := abs_pos.2 (hne k i j hij)
    have h2 : d (k, i, j) ≤ ∑ k, d k := single_le_sum (fun k _ => hd0 k) (mem_univ _)
    have h3 : d (k, i, j) * |sideForm X Y i (w k) - sideForm X Y j (w k)| = 8 * C ^ 2 := div_mul_cancel₀ _ h1.ne'
    change 8 * C ^ 2 < (2 * C + 1 + ∑ k, d k) * |sideForm X Y i (w k) - sideForm X Y j (w k)|
    rw [← h3]
    exact mul_lt_mul_of_pos_right (by linarith) h1

variable {S : Type} [Fintype S] [DecidableEq S] {Q : Triangles S} {v : Fin 3 → ℝ}

/-- **The sphere near a vertex.** -/
theorem Triangles.TriSphere.exists_star_near {ι : Type} [Fintype ι] {θ : ι → (Fin 3 → ℝ) →ₗ[ℝ] ℝ} (hb : BoundedBody θ) (hQ : Q.TriSphere)
    (hv : ∃ t k, Q.P t k = v) : ∃ ε₀ > 0, ∀ x ∈ area ℝ Q.P univ, gauge₁ θ (x - v) ≤ ε₀ → ∃ t a b, Is Q.P t v a b ∧
      ∃ α β : ℝ, 0 ≤ α ∧ 0 ≤ β ∧ α + β < 1 ∧ x - v = α • (a - v) + β • (b - v) := by
  obtain ⟨t₀, k₀, h0⟩ := hv
  have ht₀ : t₀ ∈ Q.starAt v := Triangles.mem_starAt.2 ⟨k₀, h0⟩
  have hclosed : IsClosed (edgeUnion ℝ (bd Q.P (Q.starAt v))) :=
    (Finset.finite_toSet _).isClosed_biUnion fun e _ => by
      rw [← convexHull_pair]; exact (Set.toFinite _).isClosed_convexHull
  obtain ⟨ε₀, h1, h2⟩ := exists_gauge_small hb (v := v) (p := fun x => x ∉ area ℝ Q.P (univ \ Q.starAt v) ∧
      x ∉ edgeUnion ℝ (bd Q.P (Q.starAt v))) (by
    refine Filter.Eventually.and ?_ ?_
    · refine (isClosed_area Q _).isOpen_compl.eventually_mem fun h => ?_
      obtain ⟨u, hu, h⟩ := Set.mem_iUnion₂.1 h
      exact (mem_sdiff.1 hu).2 (Q.mem_starAt_of_hull ht₀ h)
    · refine hclosed.isOpen_compl.eventually_mem fun h => ?_
      obtain ⟨⟨a, b⟩, he, h⟩ := Set.mem_iUnion₂.1 h
      obtain ⟨t, ht⟩ := hQ.mem_bd_star.1 he
      rw [segment_eq_image'] at h
      obtain ⟨r, -, hr⟩ := h
      obtain ⟨h4, h5⟩ := Q.frame_of_is ht (1 - r) r (by dsimp only at hr; rw [← hr]; module)
      linarith)
  refine ⟨ε₀, h1, fun x hx hxε => ?_⟩
  obtain ⟨h3, h4⟩ := h2 x hxε
  obtain ⟨t, -, ht⟩ := Set.mem_iUnion₂.1 hx
  have htX : t ∈ Q.starAt v := by
    by_contra hn
    exact h3 (Set.mem_iUnion₂.2 ⟨t, mem_sdiff.2 ⟨mem_univ _, hn⟩, ht⟩)
  obtain ⟨a, b, h⟩ := Triangles.exists_is_star htX
  rw [h.range_eq] at ht
  obtain ⟨α, β, c1, c2, c3, rfl⟩ := exists_of_hull_three ht
  refine ⟨t, a, b, h, α, β, c1, c2, lt_of_le_of_ne c3 fun h5 => h4 ?_, by abel⟩
  refine Set.mem_iUnion₂.2 ⟨(a, b), hQ.mem_bd_star.2 ⟨t, h⟩, ?_⟩
  rw [segment_eq_image']
  refine ⟨β, ⟨c2, by linarith⟩, ?_⟩
  obtain rfl : α = 1 - β := by linarith
  dsimp only; module

omit [DecidableEq S] in
/-- A point at a level without vertices has points of the surface above it. -/
lemma mem_upper_of_vertices {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {c : ℝ} (h : ∀ t k, φ (Q.P t k) ≠ c) {x : Fin 3 → ℝ} (hx : x ∈ area ℝ Q.P univ)
    (hxc : φ x = c) : x ∈ upper φ (area ℝ Q.P univ) c := by
  obtain ⟨t, -, ht⟩ := Set.mem_iUnion₂.1 hx
  obtain ⟨k, hk⟩ := Triangles.exists_below (φ := -φ) (c := -c) ht (by simp [hxc]) (fun k h' => h t k (by simpa using h'))
  have hk : c < φ (Q.P t k) := by simpa using hk
  refine ⟨hxc, mem_closure_iff_nhds.2 fun O hO => ?_⟩
  have hc : ContinuousAt (fun s : ℝ => x + s • (Q.P t k - x)) 0 := by fun_prop
  have := hc.eventually (p := fun y => y ∈ O) (by
    change ∀ᶠ y in 𝓝 (x + (0 : ℝ) • (Q.P t k - x)), y ∈ O
    rw [zero_smul, add_zero]; exact hO)
  obtain ⟨r, r0, hr⟩ := Metric.eventually_nhds_iff.1 this
  set s := min (r / 2) 1
  have s0 : 0 < s := lt_min (by linarith) one_pos
  refine ⟨_, hr (y := s) (by rw [Real.dist_0_eq_abs, abs_of_pos s0]; exact (min_le_left _ _).trans_lt (by linarith)),
    Set.mem_iUnion₂.2 ⟨t, mem_univ _, ?_⟩, ?_⟩
  · exact (convex_convexHull ℝ _).add_smul_sub_mem ht (subset_convexHull ℝ _ ⟨k, rfl⟩) ⟨s0.le, min_le_right _ _⟩
  · rw [map_add, map_smul, map_sub, hxc, smul_eq_mul]
    have := mul_pos s0 (sub_pos.2 hk)
    linarith

omit [DecidableEq S] in
/-- **Levels without vertices.** -/
lemma level_iff_of_vertices {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {c : ℝ} (h : ∀ t k, φ (Q.P t k) ≠ c) (x : Fin 3 → ℝ) :
    x ∈ upper φ (area ℝ Q.P univ) c ↔ x ∈ lower φ (area ℝ Q.P univ) c := by
  have hc := isClosed_area Q univ
  constructor
  · intro hx
    have := mem_upper_of_vertices (Q := Q) (φ := -φ) (c := -c) (x := x) (fun t k h' => h t k (by simpa using h'))
      (closure_minimal (fun _ hy => hy.1) hc hx.2) (by simp [hx.1])
    rwa [upper_neg, neg_neg] at this
  · intro hx
    exact mem_upper_of_vertices h (closure_minimal (fun _ hy => hy.1) hc hx.2) hx.1

end QOU.MathlibExt.PL
