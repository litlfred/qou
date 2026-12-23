/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.CornerOld
import BraidKnotOctonion.Topology.PL.Markov.CornerNext
import BraidKnotOctonion.Topology.PL.Markov.Induction

set_option autoImplicit false

/-!
# Every stabilisation is a stabilisation in a tetrahedron

A stabilisation step (`StabStep`) consists of two Δ-moves. In the first case, `(a, b)` is replaced by
`(a, m), (m, b)`, and then `(m, b)`, which turns negatively, by `(m, d), (d, b)`. After a small change of
the position of `d` the four points `a, b, m, d` are the corners of a tetrahedron
(`IsBraided.exists_moved`), and this is a `Corner` (`exists_corner`), to which `Corner.tet₁` or
`Corner.tet₂` applies. The second case is the mirror image of the first one (`Tet.mir`).

* `StabStep.tet` : every stabilisation step is, up to isotopy through closed braids, a stabilisation in a
  tetrahedron (`TetForm`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink Filter Topology

variable {a b c m d x z u v : Fin 3 → ℝ} {R S : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))}
  {L L' M : PolygonalLink ℝ (Fin 3 → ℝ)}

/-! ## Facts on Δ-moves -/

lemma dedges_fst_unique {a b b' : Fin 3 → ℝ} (h : (a, b) ∈ L.dedges) (h' : (a, b') ∈ L.dedges) :
    b = b' :=
  congrArg (fun x : L.dedges => x.1.2)
    (L.edgeSystem.start_injective (a₁ := ⟨_, h⟩) (a₂ := ⟨_, h'⟩) rfl)

lemma exists_next (h : (a, b) ∈ L.dedges) : ∃ z, (b, z) ∈ L.dedges := by
  obtain ⟨⟨⟨p, z⟩, hf⟩, e⟩ := L.edgeSystem.ends ⟨_, h⟩
  exact ⟨z, by rw [show b = p from e.symm]; exact hf⟩

/-- The new vertex of a Δ-move is not a vertex of the old link. -/
lemma PolygonalLink.IsDelta.fresh (h : IsDelta L L' a b x) {e : (Fin 3 → ℝ) × (Fin 3 → ℝ)}
    (he : e ∈ L.dedges) : e.1 ≠ x ∧ e.2 ≠ x := by
  have key : ∀ e ∈ L.dedges, e ≠ (a, b) → e ∈ L'.dedges := fun e he hn => by
    rw [h.eq]; exact Or.inl ⟨he, hn⟩
  obtain ⟨p, q⟩ := e
  constructor
  · rintro (rfl : p = x)
    have hn : (p, q) ≠ (a, b) := fun e => h.ca (congrArg Prod.fst e)
    obtain rfl : q = b := dedges_fst_unique (key _ he hn) h.cb
    exact h.ca (dedges_snd_unique he h.mem)
  · rintro (rfl : q = x)
    have hn : (p, q) ≠ (a, b) := fun e => h.cb_ne (congrArg Prod.snd e)
    obtain rfl : p = a := dedges_snd_unique (key _ he hn) h.ac
    exact h.cb_ne (dedges_fst_unique he h.mem)

/-- The next edge after a Δ-move does not point at the new edge that leaves the triangle. -/
lemma PolygonalLink.IsDelta.ray (h : IsDelta L L' a b x) (hz : (b, z) ∈ L.dedges) (hza : z ≠ a) :
    ∀ c : ℝ, 0 ≤ c → pt b z c ∉ segment ℝ a x := by
  intro c hc hw
  rcases hc.eq_or_lt with rfl | hc
  · rw [pt_zero] at hw
    exact h.cb_ne (h.seg ⟨hw, right_mem_segment ℝ _ _⟩).symm
  · have hbz := dedges_ne hz
    -- a point of the next edge in the triangle
    obtain ⟨s, h0, h1, h2⟩ : ∃ s : ℝ, 0 < s ∧ s ≤ 1 ∧ s * c ≤ 1 := by
      refine ⟨min 1 c⁻¹, lt_min one_pos (inv_pos.2 hc), min_le_left _ _, ?_⟩
      calc min 1 c⁻¹ * c ≤ c⁻¹ * c := mul_le_mul_of_nonneg_right (min_le_right _ _) hc.le
        _ = 1 := inv_mul_cancel₀ hc.ne'
    have e : pt b z (s * c) = pt b (pt b z c) s := by unfold pt; module
    have hT := convex_convexHull ℝ {a, b, x}
    have h3 : pt b z (s * c) ∈ convexHull ℝ {a, b, x} := by
      rw [e]
      exact hT.segment_subset hull₂ (hT.segment_subset hull₁ hull₃ hw) (pt_mem h0.le h1)
    have h4 : pt b z (s * c) ∈ segment ℝ b z := pt_mem (mul_pos h0 hc).le h2
    have h5 := h.tri _ hz ⟨h3, h4⟩
    rcases dedges_meet h.mem hz (fun e => h.ab (congrArg Prod.fst e)) h5 h4 with h6 | h6
    · have : (s * c) • (z - b) = 0 := by
        have := h6.1
        rw [← sub_eq_zero] at this; rw [← this]; unfold pt; module
      rcases smul_eq_zero.1 this with h7 | h7
      · exact (mul_pos h0 hc).ne' h7
      · exact hbz (sub_eq_zero.1 h7).symm
    · exact hza (h6.2.symm.trans h6.1)

/-! ## A small change of position -/

/-- **A small change of the vertices of a closed braid** gives an isotopic closed braid. -/
theorem PolygonalLink.IsBraided.exists_moved (hL : L.IsBraided) :
    ∃ ε > 0, ∀ f : (Fin 3 → ℝ) → Fin 3 → ℝ, (∀ e ∈ L.dedges, dist (f e.1) e.1 < ε) →
      ∃ K : PolygonalLink ℝ (Fin 3 → ℝ), K.dedges = Prod.map f f '' L.dedges ∧ GoodEquiv L K := by
  obtain ⟨σ, hσ⟩ := L.edgeSystem.exists_perm
  have e0 : (fun e : L.dedges => e.1.2) = (fun e : L.dedges => e.1.1) ∘ σ := funext hσ
  have hS : Sys σ fun e : L.dedges => e.1.1 := by
    have := L.edgeSystem
    rw [e0] at this; exact this
  have hP : Pos σ fun e : L.dedges => e.1.1 := fun e => by
    have := isBraided_iff.1 hL _ e.2
    rwa [show e.1.2 = (σ e).1.1 from hσ e] at this
  obtain ⟨ε₁, h1, H1⟩ := hS.eventually hP
  obtain ⟨ε₂, h2, H2⟩ := hL.exists_nhd
  refine ⟨min ε₁ ε₂, lt_min h1 h2, fun f hf => ?_⟩
  have hW := (H1 (fun e => f e.1.1) fun i => (hf _ i.2).trans_le (min_le_left _ _)).1
  obtain ⟨K, hK⟩ := EdgeSystem.exists_link hW
  have hK' : K.dedges = Prod.map f f '' L.dedges := by
    rw [hK]
    ext e
    constructor
    · rintro ⟨x, rfl⟩
      refine ⟨x.1, x.2, ?_⟩
      show (f x.1.1, f x.1.2) = (f x.1.1, f (σ x).1.1)
      rw [show x.1.2 = (σ x).1.1 from hσ x]
    · rintro ⟨x, hx, rfl⟩
      refine ⟨⟨x, hx⟩, ?_⟩
      show (f x.1, f (σ ⟨x, hx⟩).1.1) = (f x.1, f x.2)
      rw [show x.2 = (σ ⟨x, hx⟩).1.1 from hσ ⟨x, hx⟩]
  exact ⟨K, hK', H2 f (fun e he => (hf e he).trans_le (min_le_right _ _)) K hK'⟩

/-! ## Coordinates -/

lemma ind_of_plane (h : Frame a b m) {c₀ c₁ c₂ c₃ : ℝ}
    (ha : c₀ * a 0 + c₁ * a 1 + c₂ * a 2 + c₃ = 0) (hb : c₀ * b 0 + c₁ * b 1 + c₂ * b 2 + c₃ = 0)
    (hm : c₀ * m 0 + c₁ * m 1 + c₂ * m 2 + c₃ = 0) (hd : c₀ * d 0 + c₁ * d 1 + c₂ * d 2 + c₃ ≠ 0) :
    Ind b a m d := by
  intro w hs e
  have w3 : w 3 = 0 := by
    have k0 := congrFun e 0; have k1 := congrFun e 1; have k2 := congrFun e 2
    simp only [bc, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply] at k0 k1 k2
    refine (mul_eq_zero.1 (?_ : w 3 * (c₀ * d 0 + c₁ * d 1 + c₂ * d 2 + c₃) = 0)).resolve_right hd
    linear_combination c₀ * k0 + c₁ * k1 + c₂ * k2 - w 1 * ha - w 0 * hb - w 2 * hm + c₃ * hs
  have hF := h (w 0) (w 2) (by
    rw [← e]; unfold bc; rw [w3, show w 1 = -w 0 - w 2 by linarith]; module)
  intro i; fin_cases i
  · exact hF.1
  · show w 1 = 0
    linarith [hF.1, hF.2]
  · exact hF.2
  · exact w3

/-- Every point has coordinates. -/
lemma Ind.exists_coord (h : Ind a b u v) (z : Fin 3 → ℝ) :
    ∃ α β γ : ℝ, z = bc a b u v ![1 - α - β - γ, α, β, γ] := by
  have hli : LinearIndependent ℝ ![b - a, u - a, v - a] := by
    rw [Fintype.linearIndependent_iff]
    intro g hg
    rw [Fin.sum_univ_three] at hg
    have := h ![- g 0 - g 1 - g 2, g 0, g 1, g 2] (by simp; ring) (by
      rw [← hg]
      simp only [bc, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]; module)
    intro i; fin_cases i
    · exact this 1
    · exact this 2
    · exact this 3
  let B := basisOfLinearIndependentOfCardEqFinrank hli (by simp)
  have hB := B.sum_repr (z - a)
  rw [Fin.sum_univ_three] at hB
  refine ⟨B.repr (z - a) 0, B.repr (z - a) 1, B.repr (z - a) 2, ?_⟩
  have e : ∀ i, B i = ![b - a, u - a, v - a] i := fun i => by simp [B]
  rw [e, e, e] at hB
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val] at hB
  have : z = a + (z - a) := by module
  rw [this, ← hB]
  simp only [bc, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, add_sub_cancel_left]
  rw [hB]; nth_rw 1 [← hB]; module

/-- **A corner gives a tetrahedron.** -/
theorem Corner.tet (h : Corner R a b m d z) (hR : R.Finite) (hL : L.IsBraided) (hL' : L'.IsBraided)
    (e : L.dedges = insert (a, b) (insert (b, z) R))
    (e' : L'.dedges = insert (a, m) (insert (m, d) (insert (d, b) (insert (b, z) R)))) :
    TetForm L L' := by
  obtain ⟨α, β, γ, hz⟩ := h.ind.exists_coord z
  have hzb : z ≠ b := by
    rintro rfl; have := h.bz; rw [turn_self] at this; exact lt_irrefl _ this
  -- the next edge does not point at `[a, m]` or `[m, d]`
  have key : ∀ {p q : Fin 3 → ℝ} {s t : ℝ}, 0 ≤ s → 0 ≤ t → z - b = s • (p - b) + t • (q - b) →
      ∃ c : ℝ, 0 ≤ c ∧ pt b z c ∈ segment ℝ p q := by
    intro p q s t hs ht hst
    have h0 : 0 < s + t := by
      refine (add_nonneg hs ht).lt_of_ne fun h0 => hzb ?_
      have hs0 : s = 0 := by linarith
      have ht0 : t = 0 := by linarith
      rw [hs0, ht0, zero_smul, zero_smul, add_zero] at hst
      exact sub_eq_zero.1 hst
    refine ⟨(s + t)⁻¹, (inv_pos.2 h0).le, (s + t)⁻¹ * s, (s + t)⁻¹ * t,
      mul_nonneg (inv_pos.2 h0).le hs, mul_nonneg (inv_pos.2 h0).le ht, ?_, ?_⟩
    · rw [← mul_add]; exact inv_mul_cancel₀ h0.ne'
    · have e1 : pt b z (s + t)⁻¹ = b + (s + t)⁻¹ • (z - b) := by unfold pt; module
      have e2 : b = ((s + t)⁻¹ * (s + t)) • b := by rw [inv_mul_cancel₀ h0.ne', one_smul]
      have e3 : ((s + t)⁻¹ * s) • p + ((s + t)⁻¹ * t) • q =
          ((s + t)⁻¹ * (s + t)) • b + (s + t)⁻¹ • (s • (p - b) + t • (q - b)) := by module
      rw [e1, hst, e3, ← e2]
  have ez : z - b = α • (a - b) + β • (m - b) + γ • (d - b) := by
    rw [hz]; simp only [bc, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]; module
  by_cases hc : 0 < α ∧ 0 < γ
  · exact h.tet₂ hR hL hL' e e' hz hc.1 hc.2
  · refine h.tet₁ hR hL hL' e e' hz ?_ ?_ ?_
    · rintro ⟨rfl, h1, h2⟩
      obtain ⟨c, h3, h4⟩ := key (p := a) (q := m) h1 h2 (by rw [ez, zero_smul, add_zero])
      exact h.ray1 c h3 h4
    · rintro ⟨rfl, h1, h2⟩
      obtain ⟨c, h3, h4⟩ := key (p := m) (q := d) h1 h2 (by rw [ez, zero_smul, zero_add])
      exact h.ray2 c h3 h4
    · by_contra hn
      push_neg at hn
      exact hc hn

/-! ## The corner of a stabilisation step -/

/-- **A stabilisation step on the right is a stabilisation in a tetrahedron.** -/
theorem tet_right (hL : L.IsBraided) (hL' : L'.IsBraided) (h : IsDelta L M a b m)
    (h' : IsDelta M L' m b d) (hab : 0 < turn a b) (ham : 0 < turn a m) (hmb : turn m b < 0)
    (hmd : 0 < turn m d) (hdb : 0 < turn d b) : TetForm L L' := by
  have hbr := isBraided_iff.1 hL
  -- the first triangle is not flat
  have hF : Frame a b m := h.flat_or_frame.resolve_left fun hx => by
    obtain ⟨α, β, h0, h1, h2, rfl⟩ := hx
    have : turn (α • a + β • b) b = α * turn a b := by
      simp only [turn, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
    rw [this] at hmb
    exact absurd (mul_pos h0 hab) hmb.not_gt
  -- the next edge and the others
  obtain ⟨z, hz⟩ := exists_next h.mem
  have hbz := hbr _ hz
  have hza : z ≠ a := by
    rintro rfl; rw [turn_neg] at hbz; exact absurd hab (by linarith)
  have hne : (a, b) ≠ (b, z) := fun e => h.ab (congrArg Prod.fst e)
  set R := L.dedges \ {(a, b), (b, z)} with hR
  have hRL : R ⊆ L.dedges := diff_subset
  have eL : L.dedges = insert (a, b) (insert (b, z) R) := by
    ext e; simp only [hR, mem_insert_iff, mem_diff, mem_singleton_iff]
    constructor
    · tauto
    · rintro (rfl | rfl | h)
      exacts [h.mem, hz, h.1]
  have hM : ∀ e ∈ L.dedges, e ≠ (a, b) → e ∈ M.dedges := fun e he hn => by
    rw [h.eq]; exact Or.inl ⟨he, hn⟩
  have hRM : ∀ e ∈ R, e ∈ M.dedges := fun e he => hM e he.1 fun e' => he.2 (Or.inl e')
  have hzM : (b, z) ∈ M.dedges := hM _ hz hne.symm
  have hzm : z ≠ m := by
    rintro rfl; exact h.ab (dedges_snd_unique h.ac hzM)
  have hmbL : (m, b) ∉ L.dedges := fun hm => (h.fresh hm).1 rfl
  have hRn : (m, b) ∉ R := fun hm => hmbL hm.1
  have eL' : L'.dedges = insert (a, m) (insert (m, d) (insert (d, b) (insert (b, z) R))) := by
    have k1 : (a, m) ≠ (m, b) := fun e => h.ca (congrArg Prod.fst e).symm
    have k2 : (b, z) ≠ (m, b) := fun e => h.cb_ne (congrArg Prod.fst e).symm
    have k3 : (a, b) ∉ R := fun h => h.2 (Or.inl rfl)
    rw [h'.eq, h.eq, eL]
    ext e
    simp only [mem_union, mem_diff, mem_insert_iff, mem_singleton_iff]
    constructor
    · tauto
    · rintro (rfl | rfl | rfl | rfl | h)
      · exact Or.inl ⟨Or.inr (Or.inl rfl), k1⟩
      · tauto
      · tauto
      · exact Or.inl ⟨Or.inl ⟨by tauto, hne.symm⟩, k2⟩
      · exact Or.inl ⟨Or.inl ⟨by tauto, fun e' => k3 (e' ▸ h)⟩, fun e' => hRn (e' ▸ h)⟩
  -- the other edges and the first triangle
  have near1 : ∀ f ∈ R, ∀ y ∈ convexHull ℝ {a, b, m}, y ∈ segment ℝ f.1 f.2 → y = a := by
    intro f hf y hy hy'
    have h1 := h.tri f (hRL hf) ⟨hy, hy'⟩
    rcases dedges_meet h.mem (hRL hf) (fun e => hf.2 (Or.inl e.symm)) h1 hy' with h2 | h2
    · exfalso
      obtain ⟨p, q⟩ := f
      obtain rfl : p = b := h2.2.symm.trans h2.1
      exact hf.2 (Or.inr (congrArg (Prod.mk p) (dedges_fst_unique (hRL hf) hz)))
    · exact h2.1
  have near3 : ∀ f ∈ R, ∀ y ∈ segment ℝ b z, y ∈ segment ℝ f.1 f.2 → y = z := by
    intro f hf y hy hy'
    rcases dedges_meet hz (hRL hf) (fun e => hf.2 (Or.inr e.symm)) hy hy' with h2 | h2
    · exact h2.1
    · exfalso
      obtain ⟨p, q⟩ := f
      obtain rfl : q = b := h2.2.symm.trans h2.1
      exact hf.2 (Or.inl (congrArg (Prod.mk · q) (dedges_snd_unique (hRL hf) h.mem)))
  have near2 : Disjoint (convexHull ℝ {m, b, d}) (⋃ e ∈ R, segment ℝ e.1 e.2) := by
    rw [disjoint_left]
    intro y hy hy'
    obtain ⟨f, hf, hy'⟩ := mem_iUnion₂.1 hy'
    have h1 := h'.tri f (hRM f hf) ⟨hy, hy'⟩
    have h2 := near1 f hf y ((convex_convexHull ℝ _).segment_subset hull₃ hull₂ h1) hy'
    rw [h2] at h1
    obtain ⟨α, β, h3, h4, h5, h6⟩ := h1
    have : turn a b = α * turn m b := by
      rw [← h6]; simp only [turn, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
    have := mul_nonneg h3 (neg_pos.2 hmb).le
    linarith
  -- the ray along the next edge
  have hzb : z - b ≠ 0 := sub_ne_zero.2 (dedges_ne hz).symm
  have hray : IsClosed ((fun c : ℝ => pt b z c) '' Ici 0) := by
    have h1 : IsClosedMap fun c : ℝ => c • (z - b) := (isClosedEmbedding_smul_left hzb).isClosedMap
    have h2 := (Homeomorph.addLeft b).isClosedMap _ (h1 (Ici (0 : ℝ)) isClosed_Ici)
    rw [← image_comp] at h2
    convert h2 using 2
  have ray2 : Disjoint (convexHull ℝ {m, d, d}) ((fun c : ℝ => pt b z c) '' Ici 0) := by
    rw [disjoint_left]
    rintro _ hy ⟨c, hc, rfl⟩
    refine h'.ray hzM hzm c hc ?_
    rwa [pair_eq_singleton, convexHull_pair] at hy
  -- the small change
  obtain ⟨ε, hε, H⟩ := hL'.exists_moved
  obtain ⟨c₀, c₁, c₂, c₃, hc, ha0, hb0, hm0⟩ := exists_plane a b m
  have hcv : Tendsto (curve d) (𝓝[>] 0) (𝓝 d) := by
    have := (continuous_curve d).tendsto 0
    rw [curve_zero] at this; exact this.mono_left nhdsWithin_le_nhds
  have hR' : R.Finite := L.dedges_finite.subset hRL
  have E1 := eventually_plane d _ _ _ c₃ hc
  have E2 : ∀ᶠ y in 𝓝 d, Disjoint (convexHull ℝ {m, b, y}) (⋃ e ∈ R, segment ℝ e.1 e.2) :=
    (Continuous.tendsto (f := fun y : Fin 3 → ℝ => (m, b, y)) (by fun_prop) d).eventually
      (eventually_disjoint_tri (isClosed_edges hR') near2)
  have E3 : ∀ᶠ y in 𝓝 d, Disjoint (convexHull ℝ {m, y, y}) ((fun c : ℝ => pt b z c) '' Ici 0) :=
    (Continuous.tendsto (f := fun y : Fin 3 → ℝ => (m, y, y)) (by fun_prop) d).eventually
      (eventually_disjoint_tri hray ray2)
  have E4 : ∀ᶠ y in 𝓝 d, 0 < turn m y :=
    (Continuous.tendsto (f := fun y => turn m y) (by unfold turn; fun_prop) d).eventually (lt_mem_nhds hmd)
  have E5 : ∀ᶠ y in 𝓝 d, 0 < turn y b :=
    (Continuous.tendsto (f := fun y => turn y b) (by unfold turn; fun_prop) d).eventually (lt_mem_nhds hdb)
  have E6 : ∀ᶠ y in 𝓝 d, dist y d < ε := Metric.ball_mem_nhds d hε
  obtain ⟨t, k1, k2, k3, k4, k5, k6⟩ := (E1.and (hcv.eventually
    (E2.and (E3.and (E4.and (E5.and E6)))))).exists
  set d' := curve d t
  -- the moved link
  let f : (Fin 3 → ℝ) → Fin 3 → ℝ := Function.update id d d'
  have fd : f d = d' := by simp [f]
  have fn : ∀ y, y ≠ d → f y = y := fun y hy => by simp [f, Function.update_of_ne hy]
  obtain ⟨K, hK, hg⟩ := H f fun e _ => by
    by_cases he : e.1 = d
    · rw [he, fd]; exact k6
    · rw [fn _ he, dist_self]; exact hε
  have fM : ∀ e ∈ M.dedges, Prod.map f f e = e := fun e he =>
    Prod.ext (fn _ (h'.fresh he).1) (fn _ (h'.fresh he).2)
  have eK : K.dedges = insert (a, m) (insert (m, d') (insert (d', b) (insert (b, z) R))) := by
    rw [hK, eL']
    simp only [image_insert_eq]
    rw [fM _ h.ac, fM _ hzM, (image_congr fM).trans (image_id _) |> fun _ => image_congr fun e he => fM e (hRM e he)]
    have g1 : Prod.map f f (m, d) = (m, d') := Prod.ext (fn _ (h'.fresh h.ac).2) fd
    have g2 : Prod.map f f (d, b) = (d', b) := Prod.ext fd (fn _ (h'.fresh hzM).1)
    rw [g1, g2, image_id']
  have hC : Corner R a b m d' z :=
    { ind := ind_of_plane hF ha0 hb0 hm0 k1
      ab := hab
      bz := hbz
      am := ham
      bm := by rw [turn_neg]; linarith
      md := k4
      db := k5
      near1 := near1
      near2 := fun f hf y hy hy' => disjoint_left.1 k2 hy (mem_biUnion hf hy')
      near3 := near3
      ray1 := h.ray hz hza
      ray2 := fun c hc hy => disjoint_left.1 k3
        ((convex_convexHull ℝ _).segment_subset hull₁ hull₂ hy) ⟨c, hc, rfl⟩ }
  obtain ⟨S, a₁, b₁, u, v, L₁, L₁', g1, g2, hT, e1, e2⟩ := hC.tet hR' hL hg.2.1 eL eK
  exact ⟨S, a₁, b₁, u, v, L₁, L₁', g1, hg.trans g2, hT, e1, e2⟩

/-! ## The mirror image -/

lemma refl_bc (w : Fin 4 → ℝ) : bc (refl b) (refl a) (refl v) (refl u) w =
    refl (bc a b u v ![w 1, w 0, w 3, w 2]) := by
  funext i
  fin_cases i <;> simp [bc, refl] <;> ring

/-- The mirror image of a stabilisation in a tetrahedron. -/
lemma Tet.mir (h : Tet S a b u v) : Tet (mir '' S) (refl b) (refl a) (refl v) (refl u) where
  ind w hs e := by
    rw [refl_bc] at e
    have h0 : refl (0 : Fin 3 → ℝ) = 0 := by funext i; fin_cases i <;> simp [refl]
    have := h.ind _ (by simp; linarith) (refl_injective (e.trans h0.symm))
    intro i; fin_cases i
    · exact this 1
    · exact this 0
    · exact this 3
    · exact this 2
  clean e he w hw hy := by
    obtain ⟨f, hf, rfl⟩ := he
    rw [refl_bc] at hy ⊢
    have hw' : Bary ![w 1, w 0, w 3, w 2] := by
      refine ⟨fun i => ?_, by simp; linarith [hw.sum]⟩
      fin_cases i
      exacts [hw.nonneg 1, hw.nonneg 0, hw.nonneg 3, hw.nonneg 2]
    rcases h.clean f hf _ hw' (refl_seg.1 hy) with h1 | h1
    · exact Or.inr (congrArg refl h1)
    · exact Or.inl (congrArg refl h1)
  ab := by rw [turn_refl]; exact h.ab
  au := by rw [turn_refl]; exact h.vb
  uv := by rw [turn_refl]; exact h.uv
  vb := by rw [turn_refl]; exact h.au
  va := by rw [turn_refl]; exact h.bu
  bu := by rw [turn_refl]; exact h.va

lemma TetForm.mir {K K' : PolygonalLink ℝ (Fin 3 → ℝ)} (hK : Mir K L) (hK' : Mir K' L')
    (h : TetForm K K') : TetForm L L' := by
  obtain ⟨S, a, b, u, v, K₁, K₁', g1, g2, hT, e1, e2⟩ := h
  obtain ⟨L₁, h1⟩ := exists_mir K₁
  obtain ⟨L₁', h1'⟩ := exists_mir K₁'
  refine ⟨PL.mir '' S, refl b, refl a, refl v, refl u, L₁, L₁', hK.good h1 g1, hK'.good h1' g2, hT.mir, ?_, ?_⟩
  · rw [h1, e1, image_insert_eq]; rfl
  · rw [h1', e2, image_insert_eq, image_insert_eq, image_insert_eq]
    exact ins₃ _ _ _ _ |>.trans (congrArg _ (insert_comm _ _ _))

/-- **Every stabilisation step is a stabilisation in a tetrahedron**, up to isotopy through closed
braids. -/
theorem StabStep.tet (h : StabStep L L') (hL : L.IsBraided) (hL' : L'.IsBraided) : TetForm L L' := by
  cases h with
  | right M a b m d h h' h1 h2 h3 h4 h5 => exact tet_right hL hL' h h' h1 h2 h3 h4 h5
  | left M a b m d h h' h1 h2 h3 h4 h5 =>
    obtain ⟨K, hK⟩ := exists_mir L
    obtain ⟨N, hN⟩ := exists_mir M
    obtain ⟨K', hK'⟩ := exists_mir L'
    refine TetForm.mir hK.symm hK'.symm (tet_right (hK.braided hL) (hK'.braided hL')
      (hK.isDelta hN h) (hN.isDelta hK' h') ?_ ?_ ?_ ?_ ?_) <;> rwa [turn_refl]

end QOU.MathlibExt.PL
