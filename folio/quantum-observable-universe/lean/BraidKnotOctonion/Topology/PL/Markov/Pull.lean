/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.Shrink

set_option autoImplicit false

/-!
# The end of the edge of a stabilisation can be moved next to the axis

This is the first half of the argument that `Tet` describes. A point `b'` close to the axis is inserted in
the edge `(a, b)` of the closed braid and in the edge `(v, b)` of its stabilisation. The edge `(b', b)`
then belongs to both, and the four points `a, b', u, v` are again the corners of a tetrahedron for the
stabilisation (`Tet.pull`). What is gained is that, close to `b'`, the edge `(a, b')` is the innermost part
of the closed braid (`Innermost`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

variable {a b u v : Fin 3 → ℝ} {S : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))} {L L' : PolygonalLink ℝ (Fin 3 → ℝ)}

/-! ## Distance from the axis -/

/-- The square of the distance from the axis. -/
def rad (x : Fin 3 → ℝ) : ℝ := x 0 * x 0 + x 1 * x 1

lemma rad_nonneg (x : Fin 3 → ℝ) : 0 ≤ rad x := add_nonneg (mul_self_nonneg _) (mul_self_nonneg _)

lemma continuous_rad : Continuous rad := by unfold rad; fun_prop

lemma rad_pos_of_turn {x y : Fin 3 → ℝ} (h : 0 < turn x y) : 0 < rad x := by
  refine (rad_nonneg x).lt_of_ne fun e => ?_
  have h0 : x 0 = 0 := by unfold rad at e; nlinarith [mul_self_nonneg (x 0), mul_self_nonneg (x 1)]
  have h1 : x 1 = 0 := by unfold rad at e; nlinarith [mul_self_nonneg (x 0), mul_self_nonneg (x 1)]
  unfold turn at h; rw [h0, h1] at h; simp at h

lemma rad_pos_of_turn' {x y : Fin 3 → ℝ} (h : 0 < turn x y) : 0 < rad y :=
  rad_pos_of_turn (y := -x) (by simp only [turn, Pi.neg_apply] at h ⊢; linarith)

/-- An edge that turns stays away from the axis. -/
lemma rad_pos_seg {x y z : Fin 3 → ℝ} (h : 0 < turn x y) (hz : z ∈ segment ℝ x y) : 0 < rad z := by
  obtain ⟨α, β, h0, h1, h2, rfl⟩ := hz
  rcases h1.eq_or_lt with rfl | h1
  · rw [show α = 1 by linarith]; simpa using rad_pos_of_turn h
  · refine rad_pos_of_turn' (x := x) ?_
    have : turn x (α • x + β • y) = β * turn x y := by
      simp only [turn, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
    rw [this]; exact mul_pos h1 h

/-- Finitely many edges that turn have a positive distance from the axis. -/
lemma exists_rad_lt (hS : S.Finite) (h : ∀ e ∈ S, 0 < turn e.1 e.2) :
    ∃ d, 0 < d ∧ ∀ e ∈ S, ∀ z ∈ segment ℝ e.1 e.2, d ≤ rad z := by
  have hK : IsCompact (⋃ e ∈ S, segment ℝ e.1 e.2) := hS.isCompact_biUnion fun e _ => by
    rw [segment_eq_image]; exact isCompact_Icc.image (by fun_prop)
  rcases (⋃ e ∈ S, segment ℝ e.1 e.2).eq_empty_or_nonempty with h0 | h0
  · refine ⟨1, one_pos, fun e he z hz => ?_⟩
    have : z ∈ ⋃ e ∈ S, segment ℝ e.1 e.2 := mem_biUnion he hz
    rw [h0] at this; exact this.elim
  · obtain ⟨x, hx, hm⟩ := hK.exists_isMinOn h0 continuous_rad.continuousOn
    obtain ⟨e, he, hz⟩ := mem_iUnion₂.1 hx
    exact ⟨rad x, rad_pos_seg (h e he) hz, fun e he z hz => hm (mem_biUnion he hz)⟩

/-- Close to its end, the edge `(a, b)` is **innermost**: a point `y` of `S` in the same half-plane as the
point `x` of `(a, b)` is `x` or is further away from the axis. -/
def Innermost (S : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))) (a b : Fin 3 → ℝ) : Prop :=
  ∃ τ₀ : ℝ, 0 < τ₀ ∧ τ₀ < 1 ∧ ∀ τ, τ₀ ≤ τ → τ ≤ 1 → ∀ e ∈ S, ∀ y ∈ segment ℝ e.1 e.2, ∀ c : ℝ, 0 < c →
    y 0 = c * pt a b τ 0 → y 1 = c * pt a b τ 1 → y = pt a b τ ∨ 1 < c

section coords
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable {A B U V : ℝ} (hA : 0 < A) (hB : 0 < B) (hU : 0 < U) (hV : 0 < V)
include hA hB hU hV

lemma tp0 : TS e0 e1 ![A, B, U, V] e0 e0 := by
  intro α β γ δ ε ha hb hg hd he hs hs' H
  have h1 := H 1; have h2 := H 2
  simp only [e0, e1, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, mul_zero,
    mul_one, add_zero, zero_add] at h1 h2
  obtain rfl := zero_of_mul hU h2
  left; exact ⟨by linarith, rfl⟩

lemma tp1 : TS e0 e1 ![A, B, U, V] e1 e1 := by
  intro α β γ δ ε ha hb hg hd he hs hs' H
  have h0 := H 0; have h2 := H 2
  simp only [e0, e1, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, mul_zero,
    mul_one, add_zero, zero_add] at h0 h2
  obtain rfl := zero_of_mul hU h2
  right; exact ⟨by linarith, rfl⟩

lemma tq0 : TS e3 e1 ![A, B, U, V] e0 e2 := by
  intro α β γ δ ε ha hb hg hd he hs hs' H
  have h1 := H 1; have h3 := H 3
  simp only [e0, e1, e2, e3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, mul_zero,
    mul_one, add_zero, zero_add] at h1 h3
  have h4 := mul_nonneg hg hB.le
  have h5 := mul_nonneg hg hV.le
  exfalso; linarith [zero_of_mul hB (x := γ) (by linarith)]

lemma tq1 : TS e3 e1 ![A, B, U, V] e2 e3 := by
  intro α β γ δ ε ha hb hg hd he hs hs' H
  have h0 := H 0; have h1 := H 1
  simp only [e0, e1, e2, e3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, mul_zero,
    mul_one, add_zero, zero_add] at h0 h1
  obtain rfl := zero_of_mul hA h0
  left; exact ⟨by linarith, rfl⟩

lemma tq2 : TS e3 e1 ![A, B, U, V] e0 e0 := by
  intro α β γ δ ε ha hb hg hd he hs hs' H
  have h1 := H 1; have h2 := H 2; have h3 := H 3
  simp only [e0, e1, e2, e3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, mul_zero,
    mul_one, add_zero, zero_add] at h1 h2 h3
  obtain rfl := zero_of_mul hU h2
  exfalso; linarith

lemma tq3 : TS e3 e1 ![A, B, U, V] e1 e1 := by
  intro α β γ δ ε ha hb hg hd he hs hs' H
  have h0 := H 0; have h3 := H 3
  simp only [e0, e1, e2, e3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, mul_zero,
    mul_one, add_zero, zero_add] at h0 h3
  obtain rfl := zero_of_mul hA h0
  right; exact ⟨by linarith, rfl⟩

end coords

/-- The coordinates of a point in the tetrahedron with one corner moved. -/
lemma bc_corner (X w : Fin 4 → ℝ) : bc a (bc a b u v X) u v w =
    bc a b u v ![w 0 + w 1 * X 0, w 1 * X 1, w 2 + w 1 * X 2, w 3 + w 1 * X 3] := by
  simp only [bc, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]; module

/-- An edge that ends close enough to the axis is innermost close to its end. -/
lemma innermost_insert {c : Fin 3 → ℝ} {d : ℝ} (s1 : 0 < turn a c) (h6 : 0 < turn a b)
    (s2 : 0 < turn c b) (rX : rad c < d)
    (hdS : ∀ e ∈ S, ∀ z ∈ segment ℝ e.1 e.2, d ≤ rad z) : Innermost (insert (c, b) S) a c := by
  have ev : ∀ᶠ τ in nhdsWithin (1 : ℝ) (Iio 1), rad (pt a c τ) < d := by
    refine Filter.Eventually.filter_mono nhdsWithin_le_nhds ?_
    refine ContinuousAt.eventually_lt (f := fun τ : ℝ => rad (pt a c τ)) (g := fun _ => d)
      (by unfold rad pt; fun_prop) (by fun_prop) ?_
    simpa [pt] using rX
  obtain ⟨τ₁, h7, h8⟩ := (mem_nhdsLT_iff_exists_Ioo_subset).1 ev
  refine ⟨max ((1 + τ₁) / 2) (1 / 2), by positivity, max_lt (by linarith [mem_Iio.1 h7]) (by norm_num), ?_⟩
  intro τ hτ hτ' f hf y hy k hk y0 y1
  have τ0 : 1 / 2 ≤ τ := (le_max_right _ _).trans hτ
  have τ1 : (1 + τ₁) / 2 ≤ τ := (le_max_left _ _).trans hτ
  have hr : rad (pt a c τ) < d := by
    rcases hτ'.eq_or_lt with rfl | hτ'
    · simpa [pt] using rX
    · exact h8 ⟨by linarith [mem_Iio.1 h7], hτ'⟩
  rcases hf with rfl | hf
  · left
    obtain ⟨δ, ε, g1, g2, g3, rfl⟩ := hy
    have hz : turn (pt a c τ) (δ • c + ε • b) = 0 := by
      unfold turn; rw [y0, y1]; ring
    have hz' : (1 - τ) * δ * turn a c + (1 - τ) * ε * turn a b + τ * ε * turn c b = 0 := by
      rw [← hz]; simp only [turn, pt, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]; ring
    have p1 := mul_nonneg (mul_nonneg (sub_nonneg.2 hτ') g1) s1.le
    have p2 := mul_nonneg (mul_nonneg (sub_nonneg.2 hτ') g2) h6.le
    have p3 := mul_nonneg (mul_nonneg (show 0 ≤ τ by linarith) g2) s2.le
    have q3 := zero_of_mul s2 (x := τ * ε) (by linarith)
    have hε : ε = 0 := (mul_eq_zero.1 q3).resolve_left (by linarith)
    have hδ : δ = 1 := by linarith
    have q1 := zero_of_mul s1 (x := (1 - τ) * δ) (by linarith)
    have hτ1 : τ = 1 := by rw [hδ] at q1; linarith
    rw [hε, hδ, hτ1]; simp [pt]
  · right
    by_contra hk'
    push_neg at hk'
    have l1 := hdS f hf y hy
    have l2 : rad y = k * k * rad (pt a c τ) := by unfold rad; rw [y0, y1]; ring
    have l3 : k * k ≤ 1 := by nlinarith
    have := mul_le_mul_of_nonneg_right l3 (rad_nonneg (pt a c τ))
    linarith


/-- **The corner `b` can be moved next to the axis.** -/
theorem Tet.pull (h : Tet S a b u v) (hL : L.IsBraided) (hL' : L'.IsBraided)
    (e : L.dedges = insert (a, b) S)
    (e' : L'.dedges = insert (a, u) (insert (u, v) (insert (v, b) S))) :
    ∃ (b' : Fin 3 → ℝ) (S' : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))) (L₁ L₁' : PolygonalLink ℝ (Fin 3 → ℝ)),
      GoodEquiv L L₁ ∧ GoodEquiv L' L₁' ∧ L₁.dedges = insert (a, b') S' ∧
      L₁'.dedges = insert (a, u) (insert (u, v) (insert (v, b') S')) ∧ Tet S' a b' u v ∧
      Innermost S' a b' := by
  obtain ⟨H, hH, hpos, H0, H1⟩ := h.exists_axis
  have h1 := h.au; have h2 := h.uv; have h3 := h.vb; have h4 := h.va; have h5 := h.bu; have h6 := h.ab
  have hbr := isBraided_iff.1 hL
  -- the distance of the other edges from the axis
  obtain ⟨d, hd, hdS⟩ := exists_rad_lt (S := S) (L.dedges_finite.subset (by rw [e]; exact subset_insert _ _))
    fun f hf => hbr f (by rw [e]; exact mem_insert_of_mem _ hf)
  -- how far to move
  obtain ⟨ρ, hρr, hρ, hρ'⟩ : ∃ ρ : ℝ, ρ * ρ * rad (pt a b (1 / 2)) < d ∧ 0 < ρ ∧ ρ < 1 := by
    have : ∀ᶠ ρ in nhdsWithin (0 : ℝ) (Ioi 0), ρ * ρ * rad (pt a b (1 / 2)) < d :=
      Filter.Eventually.filter_mono nhdsWithin_le_nhds <|
        ContinuousAt.eventually_lt (f := fun ρ : ℝ => ρ * ρ * rad (pt a b (1 / 2))) (g := fun _ => d)
          (by fun_prop) (by fun_prop) (by simpa using hd)
    obtain ⟨ρ, h, h'⟩ := (this.and (Ioo_mem_nhdsGT (show (0 : ℝ) < 1 by norm_num))).exists
    exact ⟨ρ, h, h'⟩
  set w : Fin 4 → ℝ := ![1 / 2, 1 / 2, 0, 0] with hw
  have ew : bc a b u v w = pt a b (1 / 2) := by simp [bc, hw, pt]; module
  have bw : Bary w := ⟨fun i => by fin_cases i <;> simp [hw], by simp [hw]; norm_num⟩
  set X : Fin 4 → ℝ := sc H ρ w with hX
  have bX : Bary X := sc_bary hH bw hρ.le hρ'.le
  have t1 : ∀ z, turn (bc a b u v X) z = ρ * turn (pt a b (1 / 2)) z := fun z => by
    rw [hX, turn_sc_left H0 H1, ew]
  have t2 : ∀ z, turn z (bc a b u v X) = ρ * turn z (pt a b (1 / 2)) := fun z => by
    rw [hX, turn_sc_right H0 H1, ew]
  have rX : rad (bc a b u v X) < d := by
    refine lt_of_eq_of_lt ?_ hρr
    rw [hX, bc_sc, ew]
    simp only [rad, Pi.add_apply, Pi.smul_apply, smul_eq_mul, H0, H1]; ring
  obtain ⟨A, B, U, V, hA, hB, hU, hV, cX⟩ :
      ∃ A B U V : ℝ, 0 < A ∧ 0 < B ∧ 0 < U ∧ 0 < V ∧ X = ![A, B, U, V] := by
    have hr : 0 < 1 - ρ := by linarith
    have m := fun i => mul_pos hr (hpos i)
    refine ⟨X 0, X 1, X 2, X 3, ?_, ?_, ?_, ?_, ?_⟩
    · simp [hX, sc, hw]; linarith [m 0]
    · simp [hX, sc, hw]; linarith [m 1]
    · simp [hX, sc, hw]; linarith [m 2]
    · simp [hX, sc, hw]; linarith [m 3]
    · funext i; fin_cases i <;> rfl
  rw [cX] at t1 t2 bX rX
  clear_value X
  have hI := h.ind
  set c := bc a b u v ![A, B, U, V] with hc
  have s1 : 0 < turn a c := by
    rw [t2, frame_right, turn_self]; have := mul_pos hρ h6; linarith
  have s2 : 0 < turn c b := by
    rw [t1, frame_left, turn_self]; have := mul_pos hρ h6; linarith
  have s3 : 0 < turn v c := by
    rw [t2, frame_right]; have := mul_pos hρ h4; have := mul_pos hρ h3; linarith
  have s4 : 0 < turn c u := by
    rw [t1, frame_left]; have := mul_pos hρ h1; have := mul_pos hρ h5; linarith
  -- insert the new corner in both
  obtain ⟨L₁, g1, c1⟩ : ∃ L₁, GoodEquiv L L₁ ∧ L₁.dedges = insert (a, c) (insert (c, b) S) := by
    refine good_insert hL e ?_ ?_ s1 s2
    · have := sharp_of hI bary0 bary1 bX fun y z H => by
        have h0 := H 0; have h2 := H 2
        simp only [e0, e1, Matrix.cons_val_zero, Matrix.cons_val, mul_zero,
          sub_zero, zero_add] at h0 h2
        obtain rfl := zero_of_mul hU h2
        exact ⟨by linarith, rfl⟩
      rwa [bc0, bc1] at this
    · have := h.cleanS bary0 bary1 bX (tp0 hA hB hU hV) (tp1 hA hB hU hV)
      rwa [bc0, bc1] at this
  obtain ⟨L₁', g2, c2⟩ : ∃ L₁', GoodEquiv L' L₁' ∧
      L₁'.dedges = insert (v, c) (insert (c, b) (insert (a, u) (insert (u, v) S))) := by
    refine good_insert hL' (by rw [e']; ext z; simp only [mem_insert_iff]; tauto) ?_
      (.insert ?_ (.insert ?_ ?_)) s3 s2
    · have := sharp_of hI bary3 bary1 bX fun y z H => by
        have h1 := H 1; have h2 := H 2
        simp only [e1, e3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, mul_zero,
          sub_zero, zero_add] at h1 h2
        obtain rfl := zero_of_mul hU h2
        exact ⟨by linarith, rfl⟩
      rwa [bc3, bc1] at this
    · have := (tq0 hA hB hU hV).meet hI bary3 bary1 bX bary0 bary2
      rwa [bc0, bc1, bc2, bc3] at this
    · have := (tq1 hA hB hU hV).meet hI bary3 bary1 bX bary2 bary3
      rwa [bc1, bc2, bc3] at this
    · have := h.cleanS bary3 bary1 bX (tq2 hA hB hU hV) (tq3 hA hB hU hV)
      rwa [bc1, bc3] at this
  refine ⟨c, insert (c, b) S, L₁, L₁', g1, g2, c1, by
    rw [c2]; ext z; simp only [mem_insert_iff]; tauto, ⟨?_, ?_, s1, h1, h2, s3, h4, s4⟩, ?_⟩
  · -- the new tetrahedron
    intro w hs hw
    rw [hc, bc_corner] at hw
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val] at hw
    have hsX := bX.sum
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val] at hsX
    have key := hI _ (by
      simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
      linear_combination hs + w 1 * hsX) hw
    have k0 := key 0; have k1 := key 1; have k2 := key 2; have k3 := key 3
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val] at k0 k1 k2 k3
    have w1 := zero_of_mul hB k1
    rw [w1] at k0 k2 k3
    intro i; fin_cases i
    · simpa using k0
    · exact w1
    · simpa using k2
    · simpa using k3
  · -- it meets the other edges only in its corners
    have hsX := bX.sum
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val] at hsX
    intro f hf w hw hz
    have n0 := hw.nonneg 0; have n1 := hw.nonneg 1; have n2 := hw.nonneg 2; have n3 := hw.nonneg 3
    have hs := hw.sum
    have ez : bc a c u v w = bc a b u v ![w 0 + w 1 * A, w 1 * B, w 2 + w 1 * U, w 3 + w 1 * V] := by
      rw [hc, bc_corner]; rfl
    have bz : Bary ![w 0 + w 1 * A, w 1 * B, w 2 + w 1 * U, w 3 + w 1 * V] := by
      refine ⟨fun i => ?_, by simp; linear_combination hs + w 1 * hsX⟩
      fin_cases i <;> simp <;> positivity
    rcases hf with rfl | hf
    · right
      obtain ⟨δ, ε, g1, g2, g3, g4⟩ := hz
      have key := hI.eq (w := ![δ * A, δ * B + ε, δ * U, δ * V])
        (w' := ![w 0 + w 1 * A, w 1 * B, w 2 + w 1 * U, w 3 + w 1 * V]) (by
          simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
          linear_combination δ * hsX + g3 - hs - w 1 * hsX) (by
          rw [← ez, ← g4, hc]
          simp only [bc, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]; module)
      have k0 := key 0; have k1 := key 1
      simp only [Matrix.cons_val_zero, Matrix.cons_val_one] at k0 k1
      have l1 : w 1 ≤ δ := le_of_mul_le_mul_right (by linarith) hA
      have l2 : δ ≤ w 1 := le_of_mul_le_mul_right (by linarith) hB
      obtain rfl := le_antisymm l2 l1
      have : ε = 0 := by linarith
      subst this
      rw [← g4]
      rw [show w 1 = 1 by linarith]; module
    · rw [ez] at hz ⊢
      rcases h.clean f hf _ bz hz with h7 | h7
      · exact Or.inl h7
      · exfalso
        have key := hI.eq (bz.sum.trans bary1.sum.symm) (h7.trans bc1.symm)
        have k0 := key 0; have k1 := key 1
        simp only [e1, Matrix.cons_val_zero, Matrix.cons_val_one] at k0 k1
        have := mul_nonneg n1 hA.le
        rw [zero_of_mul hA (x := w 1) (by linarith)] at k1
        norm_num at k1
  · exact innermost_insert s1 h6 s2 rX hdS

end QOU.MathlibExt.PL
