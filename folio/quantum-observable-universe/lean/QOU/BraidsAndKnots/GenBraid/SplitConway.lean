/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.LinkDiagram.ColouringSplit
import BraidKnotOctonion.Topology.PL.LinkDiagram.ShortEdges
import BraidKnotOctonion.Topology.PL.Seifert.OrientationIndex
import QOU.BraidsAndKnots.GenBraid.ConwayGenus
import QOU.BraidsAndKnots.GenBraid.PositiveGenus
import QOU.Transcendental.BraidKnotOctonion.Braiding.RegularNear

set_option autoImplicit false

/-!
# The Conway polynomial of a split link is zero

* `IsSplit.exists_wall` : a split link has the type of a link with a regular projection and short edges at the crossings, that is on the two
  sides of a vertical plane,
* `IsSplit.conway_eq_zero` : **the Conway polynomial of a split link is `0`**: the diagram has two parts without a common crossing, so the
  determinant of the colouring equations is `0`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink LaurentPolynomial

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

/-- Being on the two sides of a vertical plane is kept by small moves. -/
lemma Walled.exists_regular {N : PolygonalLink ℝ (Fin 3 → ℝ)} {c : ℝ} (h : Walled N c) : ∃ N', DeltaEquiv N N' ∧ N'.IsRegularProj ∧ Walled N' c := by
  obtain ⟨h1, ⟨a, ha, h3⟩, ⟨b, hb, h4⟩⟩ := h
  obtain ⟨δ, hδ, hd⟩ : ∃ δ > 0, ∀ e ∈ N.dedges, δ ≤ |e.1 0 - c| ∧ δ ≤ |e.2 0 - c| := by
    haveI : Nonempty N.dedges := ⟨⟨a, ha⟩⟩
    obtain ⟨m, hm⟩ := Finite.exists_min fun e : N.dedges => min |e.1.1 0 - c| |e.1.2 0 - c|
    refine ⟨_, lt_min ?_ ?_, fun e he => ⟨(hm ⟨e, he⟩).trans (min_le_left _ _), (hm ⟨e, he⟩).trans (min_le_right _ _)⟩⟩ <;>
      rw [abs_pos, sub_ne_zero] <;> rcases h1 _ m.2 with h | h
    exacts [h.1.ne, h.1.ne', h.2.ne, h.2.ne']
  obtain ⟨N', e, hr, k1, k2⟩ := N.exists_near_isRegularProj hδ
  have key : ∀ {x y : Fin 3 → ℝ}, dist y x < δ → δ ≤ |x 0 - c| → (x 0 < c → y 0 < c) ∧ (c < x 0 → c < y 0) := by
    intro x y h h'
    have h2 : |y 0 - x 0| < δ := (Real.dist_eq _ _ ▸ dist_le_pi_dist y x 0).trans_lt h
    rw [abs_lt] at h2
    constructor <;> intro h3
    · rw [abs_of_neg (by linarith)] at h'; linarith
    · rw [abs_of_pos (by linarith)] at h'; linarith
  refine ⟨N', e, hr, fun e' he' => ?_, ?_, ?_⟩
  · obtain ⟨e, he, d1, d2⟩ := k1 e' he'
    obtain ⟨m1, m2⟩ := hd e he
    exact (h1 e he).imp (fun h => ⟨(key d1 m1).1 h.1, (key d2 m2).1 h.2⟩) fun h => ⟨(key d1 m1).2 h.1, (key d2 m2).2 h.2⟩
  · obtain ⟨e', he', d1, -⟩ := k2 a ha
    exact ⟨e', he', (key d1 (hd a ha).1).1 h3⟩
  · obtain ⟨e', he', d1, -⟩ := k2 b hb
    exact ⟨e', he', (key d1 (hd b hb).1).2 h4⟩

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

open GeomBraid in
/-- **The Conway polynomial of a split link is `0`.** -/
theorem IsSplit.conway_eq_zero {L : PolygonalLink ℝ (Fin 3 → ℝ)} (h : IsSplit L) {P : Polynomial ℤ} (hP : HasConway.{0} ⟦L⟧ P) : P = 0 := by
  obtain ⟨N₀, c, e₀, w₀⟩ := h.exists_walled
  obtain ⟨N, e₁, hN, w₁⟩ := w₀.exists_regular
  obtain ⟨M, e₂, hc, hM, -, off, -⟩ := hN.exists_fine_off finite_empty
  have w := w₁.of_carrier hc
  haveI : Finite M.doublePoints := hM.reg.finite_doublePoints
  letI : Fintype M.doublePoints := Fintype.ofFinite _
  letI : DecidableEq M.doublePoints := Subtype.instDecidableEq
  obtain ⟨D, ε, hfit, hlift, hr, hσ, hx⟩ := hM.exists_shadow_vert
  obtain ⟨edge, ⟨_, ⟨i₁, j₁, rfl⟩, h1⟩, ⟨_, ⟨i₂, j₂, rfl⟩, h2⟩⟩ := w
  -- a vertex away from the crossings
  obtain ⟨p⟩ : Nonempty N.Vtx := by obtain ⟨_, ⟨i, j, rfl⟩, _⟩ := w₁.2.1; exact ⟨⟨i, j⟩⟩
  obtain ⟨⟨v₀, hv⟩, hp⟩ := off p
  have h₀ : ∀ x, D.r v₀ ∉ D.hull x := fun x => by
    have := hp (D.a x) (D.c x) x.1 x.2 (by have := (hx x).1; rwa [hr, hσ] at this) (by have := (hx x).2; rwa [hr, hσ] at this)
    unfold Shadow.hull
    rw [hr, hσ]
    have e : M.pt v₀ = N.pt p := congrArg pr hv
    rw [e]; exact this
  have hP' : HasConway.{0} ⟦M⟧ P := by
    rwa [show (⟦L⟧ : LinkClass) = ⟦M⟧ from Quotient.sound (((e₀.trans _ _ _ e₁)).trans _ _ _ e₂)] at hP
  obtain ⟨m, hm⟩ := colourDet_eq_eval (R := ℤ) h₀ hfit hlift hP'
  -- the two sides
  have st : ∀ v, (M.vert v 0 < c ∧ M.vert (M.succ v) 0 < c) ∨ (c < M.vert v 0 ∧ c < M.vert (M.succ v) 0) := fun v => edge _ (mem_dedges_vert v)
  have side : ∀ (v : M.Vtx) (z : ℝ × ℝ), z ∈ segment ℝ (D.r v) (D.r (D.σ v)) → (M.vert v 0 < c ↔ z.1 < c) := fun v z hz => by
    rw [hr, hσ] at hz
    have f : IsLinearMap ℝ (Prod.fst : ℝ × ℝ → ℝ) := (LinearMap.fst ℝ ℝ ℝ).isLinear
    rcases st v with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · exact iff_of_true h1 ((convex_halfSpace_lt f c).segment_subset (x := M.pt v) (y := M.pt (M.succ v)) h1 h2 hz)
    · exact iff_of_false h1.not_gt ((convex_halfSpace_gt f c).segment_subset (x := M.pt v) (y := M.pt (M.succ v)) h1 h2 hz).not_gt
  have zero : D.colourDet (T 1 : ℤ[T;T⁻¹]) (T (-1)) v₀ Finset.univ ε = 0 := by
    have hs : ∀ v, M.vert (D.σ v) 0 < c ↔ M.vert v 0 < c := fun v => by
      rw [hσ]; rcases st v with ⟨h1, h2⟩ | ⟨h1, h2⟩
      · exact iff_of_true h2 h1
      · exact iff_of_false h2.not_gt h1.not_gt
    have hac : ∀ x, M.vert (D.a x) 0 < c ↔ M.vert (D.c x) 0 < c := fun x => (side _ _ (hx x).1).trans (side _ _ (hx x).2).symm
    by_cases h : M.vert v₀ 0 < c
    · exact Shadow.colourDet_eq_zero_of_split (fun v => ¬ M.vert v 0 < c) (fun v => not_congr (hs v)) (fun x => not_congr (hac x)) (not_not.2 h)
        (w := ⟨i₂, j₂⟩) h2.not_gt _ _
    · exact Shadow.colourDet_eq_zero_of_split (fun v => M.vert v 0 < c) hs hac h (w := ⟨i₁, j₁⟩) h1 _ _
  by_contra hne
  have h6 := (coeff_eval_sub (K := ℤ) P hne).1
  rw [← T_mul_apply_add _ m, ← hm, zero] at h6
  exact h6 rfl

end QOU.MathlibExt.PL
