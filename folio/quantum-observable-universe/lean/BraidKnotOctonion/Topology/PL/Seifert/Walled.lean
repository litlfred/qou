/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.OrientationIndex

set_option autoImplicit false

/-!
# Links on the two sides of a vertical plane

* `Walled` : every edge of the link is on one side of the plane `x 0 = c`, and there are edges on both sides,
* `IsSplit.exists_walled` : **a split link has the type of a link on the two sides of a vertical plane**,
* `Walled.of_carrier` : this depends only on the set of the points of the link.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

lemma fst_lt_of_mem_segment {x y z : ℝ × ℝ} {c : ℝ} (hx : x.1 < c) (hy : y.1 < c) (h : z ∈ segment ℝ x y) : z.1 < c :=
  (convex_halfSpace_lt (LinearMap.fst ℝ ℝ ℝ).isLinear c).segment_subset hx hy h

lemma lt_fst_of_mem_segment {x y z : ℝ × ℝ} {c : ℝ} (hx : c < x.1) (hy : c < y.1) (h : z ∈ segment ℝ x y) : c < z.1 :=
  (convex_halfSpace_gt (LinearMap.fst ℝ ℝ ℝ).isLinear c).segment_subset hx hy h

/-- Every edge of `L` is on one side of the plane `x 0 = c`, and there are edges on both sides. -/
def Walled (L : PolygonalLink ℝ (Fin 3 → ℝ)) (c : ℝ) : Prop :=
  (∀ e ∈ L.dedges, (e.1 0 < c ∧ e.2 0 < c) ∨ (c < e.1 0 ∧ c < e.2 0)) ∧ (∃ e ∈ L.dedges, e.1 0 < c) ∧ ∃ e ∈ L.dedges, c < e.1 0

/-- A split link has the type of a link on the two sides of a vertical plane. -/
lemma IsSplit.exists_walled {L : PolygonalLink ℝ (Fin 3 → ℝ)} (h : IsSplit L) : ∃ N c, DeltaEquiv L N ∧ Walled N c := by
  obtain ⟨N, φ, c, h1, h2, ⟨a, ha, h3⟩, ⟨b, hb, h4⟩⟩ := h
  have hφ : φ ≠ 0 := by rintro rfl; exact lt_asymm h3 h4
  have hφ' : (LinearMap.proj 0 : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) ≠ 0 := fun h => by
    have := LinearMap.congr_fun h (Pi.single 0 1); simp at this
  -- a direction in the plane
  obtain ⟨u, hu, hu0⟩ := (Submodule.ne_bot_iff _).1 (LinearMap.ker_ne_bot_of_finrank_lt (f := φ) (by simp))
  obtain ⟨g, g0, -, -, g3⟩ := exists_affine_match (E := Fin 3 → ℝ) (by simp) (p := 0) (q := u) (p' := 0) (q' := Pi.single 1 1) hφ hφ' hu0.symm
    (fun h => by have := congrFun h 1; simp at this) (by rw [map_zero]; exact (LinearMap.mem_ker.1 hu).symm) (by simp)
  have g3 : ∀ x, g x 0 = φ x := fun x => by have := g3 x; simpa using this
  obtain ⟨N', hN'⟩ := N.exists_map (g := g) (by
    have := injective_of_det_pos g0
    exact g.linear_injective_iff.1 this)
  refine ⟨N', c, h1.trans _ _ _ (deltaEquiv_affine (by simp) g0 hN'), ?_, ?_, ?_⟩ <;> rw [hN']
  · rintro _ ⟨e, he, rfl⟩
    simp only [Prod.map_fst, Prod.map_snd, g3]; exact h2 e he
  · exact ⟨_, ⟨a, ha, rfl⟩, by simp only [Prod.map_fst, g3]; exact h3⟩
  · exact ⟨_, ⟨b, hb, rfl⟩, by simp only [Prod.map_fst, g3]; exact h4⟩

/-- A link on the two sides of a plane is moved to one with short edges at the crossings without leaving its carrier. -/
lemma Walled.of_carrier {N N' : PolygonalLink ℝ (Fin 3 → ℝ)} {c : ℝ} (h : Walled N c) (e : N'.carrier = N.carrier) : Walled N' c := by
  obtain ⟨h1, ⟨a, ha, h3⟩, ⟨b, hb, h4⟩⟩ := h
  have side : ∀ x ∈ N.carrier, x 0 < c ∨ c < x 0 := fun x hx => by
    obtain ⟨e, he, h⟩ := mem_carrier.1 hx
    refine (h1 e he).imp (fun h' => ?_) fun h' => ?_
    · exact (convex_halfSpace_lt (LinearMap.proj 0 : (Fin 3 → ℝ) →ₗ[ℝ] ℝ).isLinear c).segment_subset h'.1 h'.2 h
    · exact (convex_halfSpace_gt (LinearMap.proj 0 : (Fin 3 → ℝ) →ₗ[ℝ] ℝ).isLinear c).segment_subset h'.1 h'.2 h
  have edge : ∀ e' ∈ N'.dedges, (e'.1 0 < c ∧ e'.2 0 < c) ∨ (c < e'.1 0 ∧ c < e'.2 0) := by
    rintro ⟨x, y⟩ h
    have sub : ∀ z ∈ segment ℝ x y, z 0 < c ∨ c < z 0 := fun z hz => side z (e ▸ mem_carrier.2 ⟨_, h, hz⟩)
    rcases sub x (left_mem_segment ℝ _ _) with h1 | h1 <;> rcases sub y (right_mem_segment ℝ _ _) with h2 | h2
    · exact .inl ⟨h1, h2⟩
    · exfalso
      have hp : 0 < y 0 - x 0 := by linarith
      have := sub _ ⟨(y 0 - c) / (y 0 - x 0), (c - x 0) / (y 0 - x 0), by apply div_nonneg <;> linarith, by apply div_nonneg <;> linarith,
        by rw [← add_div, div_eq_one_iff_eq hp.ne']; ring, rfl⟩
      have e : (((y 0 - c) / (y 0 - x 0)) • x + ((c - x 0) / (y 0 - x 0)) • y) 0 = c := by
        change (y 0 - c) / (y 0 - x 0) * x 0 + (c - x 0) / (y 0 - x 0) * y 0 = c
        rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, div_eq_iff hp.ne']; ring
      rw [e] at this; exact this.elim (lt_irrefl _) (lt_irrefl _)
    · exfalso
      have hp : 0 < x 0 - y 0 := by linarith
      have := sub _ ⟨(c - y 0) / (x 0 - y 0), (x 0 - c) / (x 0 - y 0), by apply div_nonneg <;> linarith, by apply div_nonneg <;> linarith,
        by rw [← add_div, div_eq_one_iff_eq hp.ne']; ring, rfl⟩
      have e : (((c - y 0) / (x 0 - y 0)) • x + ((x 0 - c) / (x 0 - y 0)) • y) 0 = c := by
        change (c - y 0) / (x 0 - y 0) * x 0 + (x 0 - c) / (x 0 - y 0) * y 0 = c
        rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, div_eq_iff hp.ne']; ring
      rw [e] at this; exact this.elim (lt_irrefl _) (lt_irrefl _)
    · exact .inr ⟨h1, h2⟩
  refine ⟨edge, ?_, ?_⟩
  · obtain ⟨e', he', h⟩ := mem_carrier.1 (e ▸ mem_carrier.2 ⟨_, ha, left_mem_segment ℝ _ _⟩ : a.1 ∈ N'.carrier)
    refine ⟨e', he', ((edge e' he').resolve_right fun h' => ?_).1⟩
    exact lt_asymm h3 ((convex_halfSpace_gt (LinearMap.proj 0 : (Fin 3 → ℝ) →ₗ[ℝ] ℝ).isLinear c).segment_subset h'.1 h'.2 h)
  · obtain ⟨e', he', h⟩ := mem_carrier.1 (e ▸ mem_carrier.2 ⟨_, hb, left_mem_segment ℝ _ _⟩ : b.1 ∈ N'.carrier)
    refine ⟨e', he', ((edge e' he').resolve_left fun h' => ?_).1⟩
    exact lt_asymm h4 ((convex_halfSpace_lt (LinearMap.proj 0 : (Fin 3 → ℝ) →ₗ[ℝ] ℝ).isLinear c).segment_subset h'.1 h'.2 h)

end QOU.MathlibExt.PL
