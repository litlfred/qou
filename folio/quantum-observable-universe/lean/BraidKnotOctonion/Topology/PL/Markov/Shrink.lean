/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.Tet

set_option autoImplicit false

/-!
# The new edge of a stabilisation can be moved towards the axis

This is the second half of the argument that `Tet` describes: the new edge `(u, v)` is replaced by a
shorter path `p', q'` that passes as close to the axis as we like (`Tet.shrink`). Two points are inserted
and the corners `u` and `v` are removed; every triangle that this uses lies in the tetrahedron, and it is
checked in coordinates that it meets the rest of the closed braid only where it should.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

variable {a b u v : Fin 3 → ℝ} {S : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))} {L L' : PolygonalLink ℝ (Fin 3 → ℝ)}

/-! ## Shrinking the new edge -/

/-- The coordinates of two points of the new edge. -/
def nu (κ : ℝ) : Fin 4 → ℝ := ![0, 0, 1 - κ, κ]

lemma nu_bary {κ : ℝ} (h0 : 0 ≤ κ) (h1 : κ ≤ 1) : Bary (nu κ) :=
  ⟨fun i => by fin_cases i <;> simp [nu, h0, h1], by simp [nu]⟩

lemma bc_nu (κ : ℝ) : bc a b u v (nu κ) = pt u v κ := by simp [bc, nu, pt]; module

lemma frame_right (z s t : Fin 3 → ℝ) (κ : ℝ) :
    turn z (pt s t κ) = (1 - κ) * turn z s + κ * turn z t := by
  simp only [turn, pt, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]; ring

lemma frame_left (z s t : Fin 3 → ℝ) (κ : ℝ) :
    turn (pt s t κ) z = (1 - κ) * turn s z + κ * turn t z := by
  simp only [turn, pt, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]; ring

lemma turn_neg (x y : Fin 3 → ℝ) : turn x y = - turn y x := by unfold turn; ring

/-- A small number for four positive ones. -/
lemma exists_small {x₁ x₂ x₃ x₄ : ℝ} (h1 : 0 < x₁) (h2 : 0 < x₂) (h3 : 0 < x₃) (h4 : 0 < x₄) :
    ∃ κ : ℝ, 0 < κ ∧ κ < 1 / 2 ∧ κ * x₁ < (1 - κ) * x₂ ∧ κ * x₂ < (1 - κ) * x₁ ∧
      κ * x₃ < (1 - κ) * x₄ ∧ κ * x₄ < (1 - κ) * x₃ := by
  have ev : ∀ x y : ℝ, 0 < y → ∀ᶠ κ in nhdsWithin (0 : ℝ) (Ioi 0), κ * x < (1 - κ) * y := by
    intro x y hy
    refine Filter.Eventually.filter_mono nhdsWithin_le_nhds ?_
    refine ContinuousAt.eventually_lt (f := fun κ : ℝ => κ * x) (g := fun κ : ℝ => (1 - κ) * y)
      (by fun_prop) (by fun_prop) (by simpa using hy)
  obtain ⟨κ, ⟨⟨a1, a2⟩, a3, a4⟩, h, h'⟩ := (((ev x₁ x₂ h2).and (ev x₂ x₁ h1)).and
    ((ev x₃ x₄ h4).and (ev x₄ x₃ h3))).and (Ioo_mem_nhdsGT (show (0 : ℝ) < 1 / 2 by norm_num)) |>.exists
  exact ⟨κ, h, h', a1, a2, a3, a4⟩

/-- **The new edge can be shrunk towards the axis.** There are two points `p`, `q` of `[u, v]`, and a
point `h₀` of the axis, such that the closed braid with the new edges `(a, u), (u, v), (v, b)` is
isotopic to the one with the new edges `(a, p'), (p', q'), (q', b)`, where `p'` and `q'` are `p` and `q`
shrunk by any `ρ < 1` towards `h₀`. -/
theorem Tet.shrink (h : Tet S a b u v) (hL' : L'.IsBraided)
    (e : L'.dedges = insert (a, u) (insert (u, v) (insert (v, b) S))) :
    ∃ (p q h₀ : Fin 3 → ℝ), h₀ 0 = 0 ∧ h₀ 1 = 0 ∧ 0 < turn b p ∧ 0 < turn a p ∧ 0 < turn p q ∧
      0 < turn q b ∧ 0 < turn q a ∧ ∀ ρ : ℝ, 0 < ρ → ρ < 1 →
      ∃ L₁, GoodEquiv L' L₁ ∧ L₁.dedges = insert (a, (1 - ρ) • h₀ + ρ • p)
        (insert ((1 - ρ) • h₀ + ρ • p, (1 - ρ) • h₀ + ρ • q) (insert ((1 - ρ) • h₀ + ρ • q, b) S)) ∧
        ∀ τ : ℝ, 0 < τ → τ < 1 → Clean a ((1 - ρ) • h₀ + ρ • p) (pt a b τ)
          (insert ((1 - ρ) • h₀ + ρ • p, (1 - ρ) • h₀ + ρ • q)
            (insert ((1 - ρ) • h₀ + ρ • q, b) S)) := by
  obtain ⟨H, hH, hpos, H0, H1⟩ := h.exists_axis
  have h1 := h.au; have h2 := h.uv; have h3 := h.vb; have h4 := h.va; have h5 := h.bu
  -- the two points are close to the ends
  obtain ⟨κ, k0, k1, k2, k3, k4, k5⟩ := exists_small h4 h1 h5 h3
  have r1 : 0 < turn a (pt u v κ) := by rw [frame_right, turn_neg a v]; linarith
  have r2 : 0 < turn (pt u v (1 - κ)) b := by rw [frame_left, turn_neg u b]; linarith
  have r3 : 0 < turn (pt u v κ) (pt u v (1 - κ)) := by
    rw [turn_pt]; exact mul_pos (by linarith) h2
  have r4 : 0 < turn b (pt u v κ) := by rw [frame_right, turn_neg b v]; linarith
  have r5 : 0 < turn (pt u v (1 - κ)) a := by rw [frame_left, turn_neg u a]; linarith
  refine ⟨pt u v κ, pt u v (1 - κ), bc a b u v H, H0, H1, r4, r1, r3, r2, r5, fun ρ hρ hρ' => ?_⟩
  set P : Fin 4 → ℝ := sc H ρ (nu κ) with hP
  set Q : Fin 4 → ℝ := sc H ρ (nu (1 - κ)) with hQ
  have eP : (1 - ρ) • bc a b u v H + ρ • pt u v κ = bc a b u v P := by rw [hP, bc_sc, bc_nu]
  have eQ : (1 - ρ) • bc a b u v H + ρ • pt u v (1 - κ) = bc a b u v Q := by rw [hQ, bc_sc, bc_nu]
  rw [eP, eQ]
  have bP : Bary P := sc_bary hH (nu_bary k0.le (by linarith)) hρ.le hρ'.le
  have bQ : Bary Q := sc_bary hH (nu_bary (by linarith) (by linarith)) hρ.le hρ'.le
  -- the turns
  have t1 : ∀ z, turn (bc a b u v P) z = ρ * turn (pt u v κ) z := fun z => by
    rw [hP, turn_sc_left H0 H1, bc_nu]
  have t2 : ∀ z, turn z (bc a b u v P) = ρ * turn z (pt u v κ) := fun z => by
    rw [hP, turn_sc_right H0 H1, bc_nu]
  have t3 : ∀ z, turn (bc a b u v Q) z = ρ * turn (pt u v (1 - κ)) z := fun z => by
    rw [hQ, turn_sc_left H0 H1, bc_nu]
  have t4 : ∀ z, turn z (bc a b u v Q) = ρ * turn z (pt u v (1 - κ)) := fun z => by
    rw [hQ, turn_sc_right H0 H1, bc_nu]
  -- the coordinates
  obtain ⟨A, B, U₁, V₁, U₂, V₂, hA, hB, hU, hV, hU', hV', cP, cQ⟩ :
      ∃ A B U₁ V₁ U₂ V₂ : ℝ, 0 < A ∧ 0 < B ∧ U₂ < U₁ ∧ V₁ < V₂ ∧ 0 < U₂ ∧ 0 < V₁ ∧
        P = ![A, B, U₁, V₁] ∧ Q = ![A, B, U₂, V₂] := by
    have hr : 0 < 1 - ρ := by linarith
    have m := fun i => mul_pos hr (hpos i)
    have m1 := mul_pos hρ k0
    refine ⟨(1 - ρ) * H 0, (1 - ρ) * H 1, (1 - ρ) * H 2 + ρ * (1 - κ), (1 - ρ) * H 3 + ρ * κ,
      (1 - ρ) * H 2 + ρ * κ, (1 - ρ) * H 3 + ρ * (1 - κ), m 0, m 1, by nlinarith, by nlinarith,
      by linarith [m 2], by linarith [m 3], ?_, ?_⟩ <;> funext i <;> fin_cases i <;>
        simp [hP, hQ, sc, nu]
  rw [cP] at t1 t2 bP ⊢
  rw [cQ] at t3 t4 bQ ⊢
  clear_value P Q
  have hI := h.ind
  have hL0 : L'.dedges = insert (u, v) (insert (a, u) (insert (v, b) S)) := by
    rw [e, insert_comm]
  -- insert the first point
  obtain ⟨L₁, g1, c1⟩ : ∃ L₁, GoodEquiv L' L₁ ∧ L₁.dedges = insert (u, bc a b u v ![A, B, U₁, V₁])
      (insert (bc a b u v ![A, B, U₁, V₁], v) (insert (a, u) (insert (v, b) S))) := by
    refine good_insert hL' hL0 ?_ (.insert ?_ (.insert ?_ ?_)) ?_ ?_
    · have := sharp_of hI bary2 bary3 bP fun y z H => by
        have h0 := H 0; have h3 := H 3
        simp [e2, e3] at h0 h3
        have hz : z = 0 := h0.resolve_right hA.ne'
        subst hz; exact ⟨by linarith, rfl⟩
      rwa [bc2, bc3] at this
    · have := (ts1 hA hB hU hV).meet hI bary2 bary3 bP bary0 bary2
      rwa [bc0, bc2, bc3] at this
    · have := (ts1' hA hB hU hV).meet hI bary2 bary3 bP bary3 bary1
      rwa [bc1, bc2, bc3] at this
    · have := h.cleanS bary2 bary3 bP (ts1a hA hB hU hV) (ts1b hA hB hU hV)
      rwa [bc2, bc3] at this
    · rw [t2, frame_right, turn_self]
      have := mul_pos k0 h2; rw [mul_zero, zero_add]; exact mul_pos hρ this
    · rw [t1, frame_left, turn_self]
      have := mul_pos (show 0 < 1 - κ by linarith) h2
      rw [mul_zero, add_zero]; exact mul_pos hρ this
  -- insert the second point
  obtain ⟨L₂, g2, c2⟩ : ∃ L₂, GoodEquiv L₁ L₂ ∧ L₂.dedges =
      insert (bc a b u v ![A, B, U₁, V₁], bc a b u v ![A, B, U₂, V₂])
        (insert (bc a b u v ![A, B, U₂, V₂], v)
          (insert (a, u) (insert (u, bc a b u v ![A, B, U₁, V₁]) (insert (v, b) S)))) := by
    refine good_insert g1.2.1 (by rw [c1, insert_comm]; congr 1; rw [insert_comm]) ?_
      (.insert ?_ (.insert ?_ (.insert ?_ ?_))) ?_ ?_
    · have := sharp_of hI bP bary3 bQ fun y z H => by
        have h0 := H 0; have h3 := H 3; have h2 := H 2
        simp [e3] at h0 h3 h2
        have hy : y = 0 := h0.resolve_right hA.ne'
        subst hy
        refine ⟨rfl, ?_⟩
        exact (mul_eq_zero.1 (by linear_combination h2 : z * (U₂ - U₁) = 0)).resolve_right
          (sub_neg.2 hU).ne
      rwa [bc3] at this
    · have := (ts2 hA hB hU hV).meet hI bP bary3 bQ bary0 bary2
      rwa [bc0, bc2, bc3] at this
    · have := (ts2' hA hB hU hV).meet hI bP bary3 bQ bary2 bP
      rwa [bc2, bc3] at this
    · have := (ts2'' hA hB hU hV).meet hI bP bary3 bQ bary3 bary1
      rwa [bc1, bc3] at this
    · have := h.cleanS bP bary3 bQ (ts2a hA hB hU hV) (ts2b hA hB hU hV)
      rwa [bc3] at this
    · rw [t1, t4]; exact mul_pos hρ (mul_pos hρ r3)
    · rw [t3, frame_left, turn_self]
      have := mul_pos k0 h2
      rw [mul_zero, add_zero, sub_sub_cancel]; exact mul_pos hρ this
  -- remove `u`
  obtain ⟨L₃, g3, c3⟩ : ∃ L₃, GoodEquiv L₂ L₃ ∧ L₃.dedges = insert (a, bc a b u v ![A, B, U₁, V₁])
      (insert (bc a b u v ![A, B, U₁, V₁], bc a b u v ![A, B, U₂, V₂])
        (insert (bc a b u v ![A, B, U₂, V₂], v) (insert (v, b) S))) := by
    refine good_remove g2.2.1 (x := u) ?_ (.insert ?_ (.insert ?_ (.insert ?_ ?_))) ?_
    · rw [c2]; ext z; simp only [mem_insert_iff]; tauto
    · have := (ts3 hA hB hU hV).meet hI bary0 bP bary2 bP bQ
      rwa [bc0, bc2] at this
    · have := (ts3' hA hB hU hV).meet hI bary0 bP bary2 bQ bary3
      rwa [bc0, bc2, bc3] at this
    · have := (ts3'' hA hB hU hV).meet hI bary0 bP bary2 bary3 bary1
      rwa [bc0, bc1, bc2, bc3] at this
    · have := h.cleanS bary0 bP bary2 (ts3a hA hB hU hV) (ts3b hA hB hU hV)
      rwa [bc0, bc2] at this
    · rw [t2]; exact mul_pos hρ r1
  -- remove `v`
  obtain ⟨L₄, g4, c4⟩ : ∃ L₄, GoodEquiv L₃ L₄ ∧ L₄.dedges = insert (bc a b u v ![A, B, U₂, V₂], b)
      (insert (a, bc a b u v ![A, B, U₁, V₁])
        (insert (bc a b u v ![A, B, U₁, V₁], bc a b u v ![A, B, U₂, V₂]) S)) := by
    refine good_remove g3.2.1 (x := v) ?_ (.insert ?_ (.insert ?_ ?_)) ?_
    · rw [c3]; ext z; simp only [mem_insert_iff]; tauto
    · have := (ts4 hA hB hU hV).meet hI bQ bary1 bary3 bary0 bP
      rwa [bc0, bc1, bc3] at this
    · have := (ts4' hA hB hU hV).meet hI bQ bary1 bary3 bP bQ
      rwa [bc1, bc3] at this
    · have := h.cleanS bQ bary1 bary3 (ts4a hA hB hU hV) (ts4b hA hB hU hV)
      rwa [bc1, bc3] at this
    · rw [t3]; exact mul_pos hρ r2
  refine ⟨L₄, ((g1.trans g2).trans g3).trans g4, by
    rw [c4]; ext z; simp only [mem_insert_iff]; tauto, fun τ h0 h0' => ?_⟩
  have bT : Bary ![1 - τ, τ, 0, 0] :=
    ⟨fun i => by fin_cases i <;> simp [h0.le, h0'.le], by simp⟩
  have eT : bc a b u v ![1 - τ, τ, 0, 0] = pt a b τ := by simp [bc, pt]; module
  refine .insert ?_ (.insert ?_ ?_)
  · have := (ts5 hA hB hU hV h0 h0' hU' hV').meet hI bary0 bP bT bP bQ
    rwa [bc0, eT] at this
  · have := (ts5' hA hB hU hV h0 h0' hU' hV').meet hI bary0 bP bT bQ bary1
    rwa [bc0, bc1, eT] at this
  · have := h.cleanS bary0 bP bT (ts5a hA hB hU hV h0 h0' hU' hV') (ts5b hA hB hU hV h0 h0' hU' hV')
    rwa [bc0, eT] at this

end QOU.MathlibExt.PL
