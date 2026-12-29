/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.StarDisc
import BraidKnotOctonion.Topology.PL.Schoenflies.Layers
import BraidKnotOctonion.Topology.PL.Schoenflies.StarBox

set_option autoImplicit false

/-!
# Germs at the points that are not vertices

`Triangles.TriSphere.exists_germ` : if no edge of a triangulated sphere is horizontal, the sphere has a germ at each point that is not a
vertex.
-/

namespace QOU.MathlibExt.PL

open Finset Shelling Topology

variable {S : Type} [Fintype S] [DecidableEq S] {Q : Triangles S} {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ}

/-- A form that is zero at `d` and not at the horizontal vector `w`. -/
lemma exists_form {d w : Fin 3 → ℝ} (hd : φ d = 1) (hw : φ w = 0) (h0 : w ≠ 0) : ∃ ψ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ, ψ d = 0 ∧ ψ w ≠ 0 := by
  obtain ⟨i, hi⟩ := Function.ne_iff.1 h0
  let π : (Fin 3 → ℝ) →ₗ[ℝ] ℝ := LinearMap.proj i
  refine ⟨π - π d • φ, by simp [hd], ?_⟩
  rw [LinearMap.sub_apply, LinearMap.smul_apply, hw, smul_zero, sub_zero]; exact hi

lemma form_continuousAt (f : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (w x : Fin 3 → ℝ) : ContinuousAt (fun y => f (y - w)) x :=
  ContinuousAt.comp (f := fun y => y - w) (f.continuous_of_finiteDimensional.continuousAt) (by fun_prop)

omit [Fintype S] [DecidableEq S] in
lemma Triangles.mem_openTri_of_is {t : S} {v a b : Fin 3 → ℝ} (h : Is Q.P t v a b) {α β : ℝ} (hα : 0 < α) (hβ : 0 < β) (hαβ : α + β < 1) :
    v + α • (a - v) + β • (b - v) ∈ openTri (Q.P t) := by
  obtain ⟨k, rfl, rfl, rfl⟩ := h
  fin_cases k
  · refine ⟨![1 - α - β, α, β], fun j => by fin_cases j <;> simp <;> linarith, by rw [Fin.sum_univ_three]; simp; try ring, ?_⟩
    simp only [Fin.sum_univ_three]
    change (1 - α - β) • Q.P t 0 + α • Q.P t 1 + β • Q.P t 2 = Q.P t 0 + α • (Q.P t 1 - Q.P t 0) + β • (Q.P t 2 - Q.P t 0)
    module
  · refine ⟨![β, 1 - α - β, α], fun j => by fin_cases j <;> simp <;> linarith, by rw [Fin.sum_univ_three]; simp; try ring, ?_⟩
    simp only [Fin.sum_univ_three]
    change β • Q.P t 0 + (1 - α - β) • Q.P t 1 + α • Q.P t 2 = Q.P t 1 + α • (Q.P t 2 - Q.P t 1) + β • (Q.P t 0 - Q.P t 1)
    module
  · refine ⟨![α, β, 1 - α - β], fun j => by fin_cases j <;> simp <;> linarith, by rw [Fin.sum_univ_three]; simp; try ring, ?_⟩
    simp only [Fin.sum_univ_three]
    change α • Q.P t 0 + β • Q.P t 1 + (1 - α - β) • Q.P t 2 = Q.P t 2 + α • (Q.P t 0 - Q.P t 2) + β • (Q.P t 1 - Q.P t 2)
    module

omit [DecidableEq S] in
/-- **The sphere near an inner point of a triangle**, in coordinates of its plane. -/
lemma Triangles.near_plane (Q : Triangles S) {t : S} {v a b x d w : Fin 3 → ℝ} {ψ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} (h : Is Q.P t v a b) {α β : ℝ}
    (hx : x = v + α • (a - v) + β • (b - v)) (hα : 0 < α) (hβ : 0 < β) (hαβ : α + β < 1)
    (hp : a - v = φ (a - v) • d + (ψ (a - v) / ψ w) • w) (hq : b - v = φ (b - v) • d + (ψ (b - v) / ψ w) • w)
    (h1 : ∃ r s : ℝ, w = r • (a - v) + s • (b - v)) (h2 : ∃ r s : ℝ, d = r • (a - v) + s • (b - v)) :
    ∀ᶠ y in 𝓝 x, y ∈ area ℝ Q.P univ ↔ y = x + φ (y - x) • d + (ψ (y - x) / ψ w) • w := by
  have ho : x ∈ openTri (Q.P t) := hx ▸ Triangles.mem_openTri_of_is h hα hβ hαβ
  obtain ⟨a₁, b₁, e1⟩ := h1
  obtain ⟨a₂, b₂, e2⟩ := h2
  have c1 : ContinuousAt (fun y => φ (y - x)) x := form_continuousAt φ x x
  have c2 : ContinuousAt (fun y => ψ (y - x) / ψ w) x := (form_continuousAt ψ x x).div_const _
  have v1 : ∀ᶠ y in 𝓝 x, 0 < α + φ (y - x) * a₂ + ψ (y - x) / ψ w * a₁ :=
    continuousAt_const.eventually_lt ((continuousAt_const.add (c1.mul continuousAt_const)).add (c2.mul continuousAt_const)) (by simpa using hα)
  have v2 : ∀ᶠ y in 𝓝 x, 0 < β + φ (y - x) * b₂ + ψ (y - x) / ψ w * b₁ :=
    continuousAt_const.eventually_lt ((continuousAt_const.add (c1.mul continuousAt_const)).add (c2.mul continuousAt_const)) (by simpa using hβ)
  have v3 : ∀ᶠ y in 𝓝 x, (α + φ (y - x) * a₂ + ψ (y - x) / ψ w * a₁) + (β + φ (y - x) * b₂ + ψ (y - x) / ψ w * b₁) < 1 :=
    (((continuousAt_const.add (c1.mul continuousAt_const)).add (c2.mul continuousAt_const)).add
      ((continuousAt_const.add (c1.mul continuousAt_const)).add (c2.mul continuousAt_const))).eventually_lt continuousAt_const (by simpa using hαβ)
  filter_upwards [Q.near_openTri ho, v1, v2, v3] with y hy hy1 hy2 hy3
  constructor
  · intro hyA
    have hy := hy hyA
    rw [h.range_eq] at hy
    obtain ⟨γ, δ, -, -, -, e⟩ := exists_of_hull_three hy
    have e3 : y - x = (γ - α) • (a - v) + (δ - β) • (b - v) := by rw [e, hx]; module
    have e4 : ∀ r s : ℝ, r • (a - v) + s • (b - v) = φ (r • (a - v) + s • (b - v)) • d + (ψ (r • (a - v) + s • (b - v)) / ψ w) • w := by
      intro r s
      rw [map_add, map_smul, map_smul, map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul, smul_eq_mul, smul_eq_mul, add_div, mul_div_assoc,
        mul_div_assoc]
      conv_lhs => rw [hp, hq]
      module
    have e5 := e4 (γ - α) (δ - β)
    rw [← e3] at e5
    rw [add_assoc, ← e5]; abel
  · intro e
    refine Set.mem_iUnion₂.2 ⟨t, mem_univ _, ?_⟩
    rw [h.range_eq]
    have e3 : y = v + (α + φ (y - x) * a₂ + ψ (y - x) / ψ w * a₁) • (a - v) + (β + φ (y - x) * b₂ + ψ (y - x) / ψ w * b₁) • (b - v) := by
      generalize φ (y - x) = r at e ⊢
      generalize ψ (y - x) / ψ w = s at e ⊢
      rw [e, hx]
      nth_rewrite 1 [e2]
      nth_rewrite 1 [e1]
      module
    rw [e3]
    exact mem_hull_three' hy1.le hy2.le hy3.le

omit [Fintype S] [DecidableEq S] in
/-- A germ goes up. -/
lemma Germ.mem_upper {A : Set (Fin 3 → ℝ)} {x d u u' : Fin 3 → ℝ} (g : Germ φ A x d u u') : x ∈ upper φ A (φ x) := by
  refine ⟨rfl, mem_closure_iff_nhds.2 fun O hO => ?_⟩
  have hc : ContinuousAt (fun s : ℝ => x + s • d) 0 := by fun_prop
  have hn : 𝓝 (x + (0 : ℝ) • d) = 𝓝 x := by rw [zero_smul, add_zero]
  have := hc.eventually (p := fun y => y ∈ O ∧ (φ x < φ y → (y ∈ A ↔ ∃ α : ℝ, 0 ≤ α ∧
      (y = x + α • u + (φ y - φ x) • d ∨ y = x + α • u' + (φ y - φ x) • d)))) (by
    rw [hn]; exact Filter.Eventually.and hO g.near)
  obtain ⟨r, r0, hr⟩ := Metric.eventually_nhds_iff.1 this
  obtain ⟨b1, b3⟩ := hr (y := r / 2) (by rw [Real.dist_0_eq_abs, abs_of_pos (by linarith)]; linarith)
  have hl : φ (x + (r / 2) • d) = φ x + r / 2 := by rw [map_add, map_smul, g.d1, smul_eq_mul, mul_one]
  have hlt : φ x < φ (x + (r / 2) • d) := by rw [hl]; linarith
  refine ⟨_, b1, (b3 hlt).2 ⟨0, le_rfl, Or.inl ?_⟩, hlt⟩
  rw [hl, add_sub_cancel_left, zero_smul, add_zero]

/-- **A triangle near an inner point of an edge that is not horizontal.** -/
lemma near_half {a b c x : Fin 3 → ℝ} (hf : Frame ℝ a b c) (hab : φ (b - a) ≠ 0) {r : ℝ} (r0 : 0 < r) (r1 : r < 1) (hx : x = a + r • (b - a)) :
    let d := (φ (b - a))⁻¹ • (b - a)
    let w := (c - a) - φ (c - a) • d
    φ w = 0 ∧ w ≠ 0 ∧ ∀ᶠ y in 𝓝 x, y ∈ convexHull ℝ {a, b, c} ↔ ∃ m : ℝ, 0 ≤ m ∧ y = x + m • w + (φ y - φ x) • d := by
  intro d w
  have φd : φ d = 1 := by simp only [d]; rw [map_smul, smul_eq_mul, inv_mul_cancel₀ hab]
  have φw : φ w = 0 := by simp only [w]; rw [map_sub, map_smul, φd]; simp
  have hbd : b - a = φ (b - a) • d := by simp only [d]; rw [smul_smul, mul_inv_cancel₀ hab, one_smul]
  have hw0 : w ≠ 0 := fun h => by
    obtain ⟨-, h1⟩ := hf (-(φ (c - a) * (φ (b - a))⁻¹)) 1 (by
      rw [one_smul, ← h]; simp only [w, d]; module)
    exact one_ne_zero h1
  refine ⟨φw, hw0, ?_⟩
  have hca : c - a = φ (c - a) • d + w := by simp only [w]; abel
  clear_value d w
  obtain ⟨ψ, ψd, ψw⟩ := exists_form φd φw hw0
  have c1 : ContinuousAt (fun y => φ (y - x)) x := form_continuousAt φ x x
  have c2 : ContinuousAt (fun y => ψ (y - x) / ψ w) x := (form_continuousAt ψ x x).div_const _
  have c3 : ContinuousAt (fun y => r + (φ (y - x) - ψ (y - x) / ψ w * φ (c - a)) / φ (b - a)) x :=
    continuousAt_const.add ((c1.sub (c2.mul continuousAt_const)).div_const _)
  have v1 : ∀ᶠ y in 𝓝 x, 0 < r + (φ (y - x) - ψ (y - x) / ψ w * φ (c - a)) / φ (b - a) :=
    continuousAt_const.eventually_lt c3 (by simpa using r0)
  have v2 : ∀ᶠ y in 𝓝 x, r + (φ (y - x) - ψ (y - x) / ψ w * φ (c - a)) / φ (b - a) + ψ (y - x) / ψ w < 1 :=
    (c3.add c2).eventually_lt continuousAt_const (by simpa using r1)
  filter_upwards [v1, v2] with y h1 h2
  rw [← map_sub]
  constructor
  · intro hy
    obtain ⟨α, β, -, hβ, -, e⟩ := exists_of_hull_three hy
    refine ⟨β, hβ, ?_⟩
    have e1 : y - x = ((α - r) * φ (b - a) + β * φ (c - a)) • d + β • w := by
      rw [e, hx]
      calc a + α • (b - a) + β • (c - a) - (a + r • (b - a)) = (α - r) • (b - a) + β • (c - a) := by module
        _ = (α - r) • (φ (b - a) • d) + β • (φ (c - a) • d + w) := by rw [← hbd, ← hca]
        _ = _ := by module
    have e2 : φ (y - x) = (α - r) * φ (b - a) + β * φ (c - a) := by
      rw [e1, map_add, map_smul, map_smul, φd, φw]; simp
    rw [add_assoc, add_comm (β • w), e2, ← e1]; abel
  · rintro ⟨m, hm, e⟩
    have e1 : y - x = m • w + φ (y - x) • d := by rw [add_assoc] at e; exact sub_eq_of_eq_add' e
    have e2 : ψ (y - x) / ψ w = m := by
      have := congrArg ψ e1
      rw [map_add, map_smul, map_smul, ψd, smul_zero, add_zero, smul_eq_mul] at this
      rw [this, mul_div_cancel_right₀ _ ψw]
    rw [e2] at h1 h2
    have e3 : y = a + (r + (φ (y - x) - m * φ (c - a)) / φ (b - a)) • (b - a) + m • (c - a) := by
      have e4 : ((φ (y - x) - m * φ (c - a)) / φ (b - a)) • (b - a) = (φ (y - x) - m * φ (c - a)) • d := by
        conv_lhs => rw [hbd]
        rw [smul_smul, map_smul, φd, smul_eq_mul, mul_one, div_mul_cancel₀ _ hab]
      calc y = x + (y - x) := by abel
        _ = x + (m • w + φ (y - x) • d) := by rw [← e1]
        _ = a + r • (b - a) + (φ (y - x) - m * φ (c - a)) • d + m • (φ (c - a) • d + w) := by rw [hx]; module
        _ = _ := by rw [← hca, ← e4]; module
    rw [e3]
    exact mem_hull_three' h1.le hm h2.le

/-- **Germs off the vertices.** -/
theorem Triangles.TriSphere.exists_germ (hQ : Q.TriSphere) (hφ : ∀ t k l, k ≠ l → φ (Q.P t k) ≠ φ (Q.P t l)) {x : Fin 3 → ℝ}
    (hx : x ∈ area ℝ Q.P univ) (hxv : ∀ t k, Q.P t k ≠ x) : ∃ d u u', Germ φ (area ℝ Q.P univ) x d u u' := by
  obtain ⟨t, -, ht⟩ := Set.mem_iUnion₂.1 hx
  by_cases hedge : ∃ k, x ∈ segment ℝ (Q.P t k) (Q.P t (k + 1))
  · obtain ⟨k, hk⟩ := hedge
    set a := Q.P t k with ha
    set b := Q.P t (k + 1) with hb
    have htc : Is Q.P t a b (Q.P t (k + 2)) := ⟨k, rfl, rfl, rfl⟩
    set c := Q.P t (k + 2) with hc
    obtain ⟨u, -, c', huc⟩ := exists_is (hQ.opp (htc.edge (mem_univ t)))
    rw [segment_eq_image'] at hk
    obtain ⟨r, ⟨r0, r1⟩, hr⟩ := hk
    dsimp only at hr
    have r0 : 0 < r := lt_of_le_of_ne r0 fun h => hxv t k (by rw [← hr, ← h, zero_smul, add_zero])
    have r1 : r < 1 := lt_of_le_of_ne r1 fun h => hxv t (k + 1) (by rw [← hr, h, one_smul]; abel)
    have hab : φ (b - a) ≠ 0 := by
      rw [map_sub, sub_ne_zero]; exact hφ t _ _ ((by decide : ∀ k : Fin 3, k + 1 ≠ k) k)
    have hba : φ (a - b) ≠ 0 := by rw [← neg_sub, map_neg, neg_ne_zero]; exact hab
    have htf := Q.frame_of_is htc
    have huf := Q.frame_of_is huc
    -- the frame of the other triangle, starting at `a`
    have huf' : Frame ℝ a b c' := fun s m h => by
      obtain ⟨h1, h2⟩ := huf (-s - m) m (by rw [← h]; module)
      exact ⟨by linarith, h2⟩
    obtain ⟨p1, p2, p3⟩ := near_half (φ := φ) htf hab r0 r1 hr.symm
    obtain ⟨q1, q2, q3⟩ := near_half (φ := φ) huf' hab r0 r1 hr.symm
    set d := (φ (b - a))⁻¹ • (b - a) with hd
    set w := (c - a) - φ (c - a) • d with hw
    set w' := (c' - a) - φ (c' - a) • d with hw'
    have φd : φ d = 1 := by rw [hd, map_smul, smul_eq_mul, inv_mul_cancel₀ hab]
    have hur : Set.range (Q.P u) = {a, b, c'} := by
      rw [huc.range_eq]; ext z; simp only [Set.mem_insert_iff, Set.mem_singleton_iff]; tauto
    have htu : t ≠ u := by
      rintro rfl
      obtain ⟨l, l1, l2, -⟩ := huc
      have h1 := Q.injective t (l1.trans hb)
      have h2 := Q.injective t (l2.trans ha)
      rw [h1] at h2
      revert h2; clear * -; revert k; decide
    -- only two triangles contain the point
    have two : ∀ s, x ∈ convexHull ℝ (Set.range (Q.P s)) → s = t ∨ s = u := by
      intro s hs
      have h1 := Q.meet t s x ht hs
      have has : a ∈ Set.range (Q.P s) := by
        by_contra hn
        have h2 : Set.range (Q.P t) ∩ Set.range (Q.P s) ⊆ {b, c} := by
          rintro z ⟨h3, h4⟩
          rw [htc.range_eq] at h3
          refine h3.resolve_left ?_
          rintro rfl; exact hn h4
        have h3 := convexHull_mono (𝕜 := ℝ) h2 h1
        rw [convexHull_pair, segment_eq_image'] at h3
        obtain ⟨m, -, hm⟩ := h3
        dsimp only at hm
        obtain ⟨h4, h5⟩ := htf (r - 1 + m) (-m) (by
          have : a + r • (b - a) - (b + m • (c - b)) = 0 := by rw [hr, hm, sub_self]
          rw [← this]; module)
        linarith
      have hbs : b ∈ Set.range (Q.P s) := by
        by_contra hn
        have h2 : Set.range (Q.P t) ∩ Set.range (Q.P s) ⊆ {a, c} := by
          rintro z ⟨h3, h4⟩
          rw [htc.range_eq] at h3
          rcases h3 with h3 | h3 | h3
          exacts [Or.inl h3, absurd (h3 ▸ h4) hn, Or.inr h3]
        have h3 := convexHull_mono (𝕜 := ℝ) h2 h1
        rw [convexHull_pair, segment_eq_image'] at h3
        obtain ⟨m, -, hm⟩ := h3
        dsimp only at hm
        obtain ⟨h4, h5⟩ := htf r (-m) (by
          have : a + r • (b - a) - (a + m • (c - a)) = 0 := by rw [hr, hm, sub_self]
          rw [← this]; module)
        linarith
      obtain ⟨i, hi⟩ := has
      obtain ⟨j, hj⟩ := hbs
      have hij : i ≠ j := by
        rintro rfl
        exact hab (by rw [← hi, ← hj, sub_self, map_zero])
      have hcase : j = i + 1 ∨ i = j + 1 := by revert hij; clear * -; revert i j; decide
      rcases hcase with rfl | rfl
      · exact Or.inl (Triangles.is_unique (Q := Q) ⟨i, hi, hj, rfl⟩ htc).1
      · exact Or.inr (Triangles.is_unique (Q := Q) ⟨j, hj, hi, rfl⟩ huc).1
    have near : ∀ᶠ y in 𝓝 x, y ∈ area ℝ Q.P univ ↔ y ∈ convexHull ℝ {a, b, c} ∨ y ∈ convexHull ℝ {a, b, c'} := by
      have : x ∉ area ℝ Q.P (univ \ {t, u}) := fun h => by
        obtain ⟨s, hs, h⟩ := Set.mem_iUnion₂.1 h
        refine (mem_sdiff.1 hs).2 ?_
        rcases two s h with rfl | rfl <;> simp
      filter_upwards [(isClosed_area Q _).isOpen_compl.eventually_mem this] with y hy
      rw [← hur, ← htc.range_eq]
      constructor
      · intro h
        obtain ⟨s, -, h⟩ := Set.mem_iUnion₂.1 h
        by_cases hs : s ∈ ({t, u} : Finset S)
        · rcases mem_insert.1 hs with rfl | hs
          · exact Or.inl h
          · rw [mem_singleton.1 hs] at h; exact Or.inr h
        · exact absurd (Set.mem_iUnion₂.2 ⟨s, mem_sdiff.2 ⟨mem_univ _, hs⟩, h⟩) hy
      · rintro (h | h)
        exacts [Set.mem_iUnion₂.2 ⟨t, mem_univ _, h⟩, Set.mem_iUnion₂.2 ⟨u, mem_univ _, h⟩]
    refine ⟨d, w, w', φd, p1, q1, p2, q2, fun m hm h => ?_, ?_⟩
    · -- the two triangles do not overlap
      have hc1 : ContinuousAt (fun s : ℝ => x + s • w) 0 := by fun_prop
      have hn : 𝓝 (x + (0 : ℝ) • w) = 𝓝 x := by rw [zero_smul, add_zero]
      have h1 : ∀ᶠ s in 𝓝 (0 : ℝ), (x + s • w ∈ convexHull ℝ {a, b, c} ↔ ∃ m : ℝ, 0 ≤ m ∧ x + s • w = x + m • w + (φ (x + s • w) - φ x) • d) ∧
          (x + s • w ∈ convexHull ℝ {a, b, c'} ↔ ∃ m : ℝ, 0 ≤ m ∧ x + s • w = x + m • w' + (φ (x + s • w) - φ x) • d) :=
        hc1.eventually (p := fun y => (y ∈ convexHull ℝ {a, b, c} ↔ ∃ m : ℝ, 0 ≤ m ∧ y = x + m • w + (φ y - φ x) • d) ∧
          (y ∈ convexHull ℝ {a, b, c'} ↔ ∃ m : ℝ, 0 ≤ m ∧ y = x + m • w' + (φ y - φ x) • d)) (by rw [hn]; exact p3.and q3)
      obtain ⟨ρ, ρ0, hρ⟩ := Metric.eventually_nhds_iff.1 h1
      obtain ⟨h2, h3⟩ := hρ (y := ρ / 2) (by rw [Real.dist_0_eq_abs, abs_of_pos (by linarith)]; linarith)
      have hl : φ (x + (ρ / 2) • w) - φ x = 0 := by rw [map_add, map_smul, p1]; simp
      have h4 := h2.2 ⟨ρ / 2, by linarith, by rw [hl]; module⟩
      have h5 := h3.2 ⟨ρ / 2 / m, by positivity, by rw [hl, h, smul_smul, div_mul_cancel₀ _ hm.ne']; module⟩
      have h6 := Q.meet t u _ (by rw [htc.range_eq]; exact h4) (by rw [hur]; exact h5)
      by_cases hcu : c ∈ Set.range (Q.P u)
      · have hcc : c = c' := by
          rw [hur] at hcu
          obtain ⟨n1, n2, n3⟩ := Triangles.ne_of_is htc
          rcases hcu with h | h | h
          exacts [absurd h n3, absurd h.symm n2, h]
        exact htu (hQ.simple t u (by rw [htc.range_eq, hur, hcc]))
      · have h7 : Set.range (Q.P t) ∩ Set.range (Q.P u) ⊆ {a, b} := by
          rintro z ⟨h8, h9⟩
          rw [htc.range_eq] at h8
          rcases h8 with h8 | h8 | h8
          exacts [Or.inl h8, Or.inr h8, absurd (h8 ▸ h9) hcu]
        have h8 := convexHull_mono (𝕜 := ℝ) h7 h6
        rw [convexHull_pair, segment_eq_image'] at h8
        obtain ⟨m', -, hm'⟩ := h8
        dsimp only at hm'
        obtain ⟨-, h9⟩ := htf (r - ρ / 2 * φ (c - a) * (φ (b - a))⁻¹ - m') (ρ / 2) (by
          have : x + (ρ / 2) • w - (a + m' • (b - a)) = 0 := by rw [hm', sub_self]
          rw [← this, ← hr, hw, hd]; module)
        linarith
    · filter_upwards [near, p3, q3] with y h1 h2 h3 _
      rw [h1, h2, h3]
      constructor
      · rintro (⟨m, h0, h⟩ | ⟨m, h0, h⟩)
        exacts [⟨m, h0, Or.inl h⟩, ⟨m, h0, Or.inr h⟩]
      · rintro ⟨m, h0, h | h⟩
        exacts [Or.inl ⟨m, h0, h⟩, Or.inr ⟨m, h0, h⟩]
  · push_neg at hedge
    obtain ⟨z, z0, z1, z2⟩ := mem_openTri ht hedge
    have his : Is Q.P t (Q.P t 0) (Q.P t 1) (Q.P t 2) := ⟨0, rfl, rfl, rfl⟩
    set v := Q.P t 0 with hv
    set a := Q.P t 1 with ha
    set b := Q.P t 2 with hb
    have hp : φ (a - v) ≠ 0 := by rw [map_sub, sub_ne_zero]; exact hφ t _ _ (by decide)
    have hq : φ (b - v) ≠ 0 := by rw [map_sub, sub_ne_zero]; exact hφ t _ _ (by decide)
    obtain ⟨d, hd⟩ : ∃ d, d = (φ (a - v))⁻¹ • (a - v) := ⟨_, rfl⟩
    obtain ⟨w, hw⟩ : ∃ w, w = (φ (b - v))⁻¹ • (b - v) - d := ⟨_, rfl⟩
    have φd : φ d = 1 := by rw [hd, map_smul, smul_eq_mul, inv_mul_cancel₀ hp]
    have φw : φ w = 0 := by rw [hw, map_sub, map_smul, smul_eq_mul, inv_mul_cancel₀ hq, φd, sub_self]
    have w0 : w ≠ 0 := fun h => by
      obtain ⟨-, h1⟩ := Q.frame t (-(φ (a - v))⁻¹) (φ (b - v))⁻¹ (by
        change -(φ (a - v))⁻¹ • (a - v) + (φ (b - v))⁻¹ • (b - v) = 0
        rw [← h, hw, hd]; module)
      exact inv_ne_zero hq h1
    have ep : a - v = φ (a - v) • d := by rw [hd, smul_smul, mul_inv_cancel₀ hp, one_smul]
    have eq : b - v = φ (b - v) • d + φ (b - v) • w := by
      rw [← smul_add, hw, add_sub_cancel, smul_smul, mul_inv_cancel₀ hq, one_smul]
    obtain ⟨ψ, ψd, ψw⟩ := exists_form φd φw w0
    have ψp : ψ (a - v) = 0 := by rw [ep, map_smul, ψd, smul_zero]
    have ψq : ψ (b - v) = φ (b - v) * ψ w := by
      conv_lhs => rw [eq]
      rw [map_add, map_smul, map_smul, ψd]; simp
    rw [Fin.sum_univ_three] at z1 z2
    have near := Q.near_plane (φ := φ) (ψ := ψ) (d := d) (w := w) his (α := z 1) (β := z 2) (x := x) (by
      have : z 0 = 1 - z 1 - z 2 := by linarith
      rw [← z2, this]; change (1 - z 1 - z 2) • v + z 1 • a + z 2 • b = _; module) (z0 1) (z0 2) (by linarith [z0 0])
      (by rw [ψp, zero_div, zero_smul, add_zero]; exact ep) (by rw [ψq, mul_div_cancel_right₀ _ ψw]; exact eq)
      ⟨-(φ (a - v))⁻¹, (φ (b - v))⁻¹, by rw [hw, hd]; module⟩ ⟨(φ (a - v))⁻¹, 0, by rw [hd]; module⟩
    refine ⟨d, w, -w, φd, φw, by rw [map_neg, φw, neg_zero], w0, neg_ne_zero.2 w0, fun k hk h => ?_, ?_⟩
    · have := congrArg ψ h
      rw [map_neg, map_smul, smul_eq_mul] at this
      have h1 : (1 + k) * ψ w = 0 := by linarith
      rcases mul_eq_zero.1 h1 with h1 | h1
      · linarith
      · exact ψw h1
    · filter_upwards [near] with y hy _
      rw [hy, ← map_sub]
      constructor
      · intro h
        rcases le_total 0 (ψ (y - x) / ψ w) with h0 | h0
        · refine ⟨_, h0, Or.inl ?_⟩
          conv_lhs => rw [h]
          abel
        · refine ⟨-(ψ (y - x) / ψ w), by linarith, Or.inr ?_⟩
          conv_lhs => rw [h]
          module
      · have back : ∀ m : ℝ, y = x + m • w + φ (y - x) • d → y = x + φ (y - x) • d + (ψ (y - x) / ψ w) • w := fun m h => by
          have h1 : y - x = m • w + φ (y - x) • d := by rw [add_assoc] at h; exact sub_eq_of_eq_add' h
          have h2 : ψ (y - x) = m * ψ w := by
            have := congrArg ψ h1
            rwa [map_add, map_smul, map_smul, ψd, smul_zero, add_zero, smul_eq_mul] at this
          rw [h2, mul_div_cancel_right₀ _ ψw]
          conv_lhs => rw [h]
          abel
        rintro ⟨α, h0, h | h⟩
        · exact back α h
        · exact back (-α) (by rw [neg_smul, ← smul_neg]; exact h)

end QOU.MathlibExt.PL
