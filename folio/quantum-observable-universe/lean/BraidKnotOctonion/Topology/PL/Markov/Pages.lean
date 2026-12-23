/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.Pair

set_option autoImplicit false

/-!
# A stabilisation with common half-planes

Every stabilisation step is, up to isotopy through closed braids, a pair `TP` whose closed braid has its
vertices on finitely many half-planes, once round the axis. We may also ask that two given
points `p`, `q` of the new edge lie on two of these half-planes (`StabStep.exists_pair`): put a vertex of
the closed braid on the half-plane of `p` and one on the half-plane of `q`, and then subdivide.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

variable {a b u v x y p : Fin 3 → ℝ} {S : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))}
  {L L' K : PolygonalLink ℝ (Fin 3 → ℝ)} {m M : ℕ} {σ : Equiv.Perm (Fin (m + 1))} {d : ℕ → ℝ × ℝ}
  {D : Fin (m + 1) → ℕ → ℝ × ℝ}

/-- Angular data for a closed braid. -/
theorem PolygonalLink.IsBraided.exists_angData (hL : L.IsBraided) (hk : 0 < L.k) :
    ∃ (m M : ℕ) (σ : Equiv.Perm (Fin (m + 1))) (d : ℕ → ℝ × ℝ) (D : Fin (m + 1) → ℕ → ℝ × ℝ)
      (h : AngData M σ d D), SubdividedBy L h.link := by
  obtain ⟨m, M, hM, σ, d, D, h, hY, hdet, hsec, e⟩ := hL.exists_angular_good hk
  exact ⟨m, M, σ, d, D, ⟨hM, hY, hdet, hsec, slabDistinct_of_passInjective _ _ _ _ hY h⟩, e⟩

lemma hor_angVert (p : Fin (m + 1)) (k : ℕ) : hor (angVert d D p k) = (D p k).1⁻¹ • d k := rfl

lemma hor_passNext (p : Fin (m + 1)) (k : ℕ) :
    hor (passNext M σ (angVert d D) p k) = (angDataNext M σ D p k).1⁻¹ • angDirNext M d k := by
  rw [angVert_passNext]; rfl

/-- **Every direction lies in a sector.** -/
lemma AngData.exists_sector (h : AngData M σ d D) {x : ℝ × ℝ} (hp : x ≠ 0) :
    ∃ k < M, 0 < det2 x (angDirNext M d k) ∧ 0 ≤ det2 (d k) x := by
  have hM3 := h.three
  have hM : 0 < M := by omega
  obtain ⟨k, hk, h1, h2⟩ := exists_mem_cone_of_cycle hM (fun k => d (k % M)) (fun k => by simp)
    (fun k => by
      have hk := Nat.mod_lt k hM
      have := h.det _ hk
      unfold angDirNext at this
      show 0 < det2 (d (k % M)) (d ((k + 1) % M))
      split_ifs at this with h3
      · rwa [show (k + 1) % M = k % M + 1 by rw [Nat.add_mod, Nat.mod_eq_of_lt (show 1 < M by omega),
          Nat.mod_eq_of_lt h3]]
      · rwa [show (k + 1) % M = 0 by
          rw [Nat.add_mod, Nat.mod_eq_of_lt (show 1 < M by omega), show k % M + 1 = M from le_antisymm hk (not_lt.1 h3),
            Nat.mod_self]]) hp
  have e1 : d ((k + 1) % M) = angDirNext M d k := by
    unfold angDirNext
    split_ifs with h3
    · rw [Nat.mod_eq_of_lt h3]
    · rw [show k + 1 = M by omega, Nat.mod_self]
  simp only [Nat.mod_eq_of_lt hk, e1] at h1 h2
  exact ⟨k, hk, h1, h2⟩

/-- **Every half-plane meets the closed braid.** -/
lemma AngData.exists_ray (h : AngData M σ d D) (hp : hor p ≠ 0) :
    ∃ e ∈ h.link.dedges, ∃ κ l : ℝ, 0 ≤ κ ∧ κ < 1 ∧ 0 < l ∧ hor (pt e.1 e.2 κ) = l • hor p := by
  obtain ⟨k, hk, h1, h2⟩ := h.exists_sector hp
  refine ⟨_, by rw [h.link_dedges]; exact ⟨0, k, hk, rfl⟩, ?_⟩
  have c1 := inv_pos.2 (h.pos 0 k hk)
  have c2 := inv_pos.2 (next_pos (σ := σ) h.pos 0 hk)
  set x := angVert d D 0 k
  set y := passNext M σ (angVert d D) 0 k
  have hx : hor x = (D 0 k).1⁻¹ • d k := hor_angVert 0 k
  have hy : hor y = (angDataNext M σ D 0 k).1⁻¹ • angDirNext M d k := hor_passNext 0 k
  have hxy : 0 < turn x y := by
    rw [turn_eq_det2, hx, hy, det2_smul_left, det2_smul_right]
    exact mul_pos c1 (mul_pos c2 (h.det k hk))
  have t1 : 0 ≤ turn x p := by
    rw [turn_eq_det2, hx, det2_smul_left]; exact mul_nonneg c1.le h2
  have t2 : 0 < turn p y := by
    rw [turn_eq_det2, hy, det2_smul_right]; exact mul_pos c2 h1
  rcases t1.eq_or_lt with t1 | t1
  · obtain ⟨c, hc, he⟩ := eq_smul_of_det2_eq_zero (show 0 < det2 (hor x) (hor y) from hxy)
      (show det2 (hor x) (hor p) = 0 from t1.symm) t2
    refine ⟨0, c⁻¹, le_rfl, one_pos, inv_pos.2 hc, ?_⟩
    rw [pt_zero, he, smul_smul, inv_mul_cancel₀ hc.ne', one_smul]
  · obtain ⟨g1, g2⟩ := crossT_mem t1 t2
    obtain ⟨l, hl, he⟩ := hor_crossT hxy t1 t2
    exact ⟨crossT x y p, l, g1.le, g2, hl, he⟩

/-- **A vertex on a given half-plane.** -/
lemma TP.exists_vertex (h : TP L L' S a b u v) (hp : hor p ≠ 0) :
    ∃ S₁ a₁ L₁ L₁', TP L₁ L₁' S₁ a₁ b u v ∧ GoodEquiv L L₁ ∧ GoodEquiv L' L₁' ∧ a₁ ∈ segment ℝ a b ∧
      vset L ⊆ vset L₁ ∧ ∃ w ∈ vset L₁, ∃ l : ℝ, 0 < l ∧ hor w = l • hor p := by
  have hk : 0 < L.k := by
    have : (a, b) ∈ L.dedges := by rw [h.eq]; exact mem_insert _ _
    obtain ⟨i, -⟩ := this
    exact i.pos
  obtain ⟨m, M, σ, d, D, hD, hs⟩ := h.hL.exists_angData hk
  obtain ⟨S₁, a₁, L₁', h1, g1, k1⟩ := h.subdivide hs
  have hsub : ∀ {A B : PolygonalLink ℝ (Fin 3 → ℝ)}, SubdividedBy A B → vset A ⊆ vset B := by
    rintro A B hAB _ ⟨e, he, rfl⟩
    obtain ⟨q, hq⟩ := hAB.vtx e he; exact ⟨_, hq, rfl⟩
  obtain ⟨⟨x, y⟩, he, κ, l, k0, k1', hl, hw⟩ := hD.exists_ray hp
  rcases k0.eq_or_lt with rfl | k0
  · exact ⟨S₁, a₁, _, L₁', h1, hs.good h.hL, g1, k1, hsub hs, x, ⟨_, he, rfl⟩, l, hl, by
      rw [← hw, pt_zero]⟩
  · obtain ⟨N, hN, hg⟩ := exists_isDelta_pt h1.hL he k0 k1'
    obtain ⟨S₂, a₂, L₂', h2, g2, k2⟩ := h1.step k0 k1' hN hg.2.1
    refine ⟨S₂, a₂, N, L₂', h2, (hs.good h.hL).trans hg, g1.trans g2,
      (convex_segment _ _).segment_subset k1 (right_mem_segment ℝ _ _) k2, ?_, _,
      ⟨_, hN.cb, rfl⟩, l, hl, hw⟩
    refine (hsub hs).trans ?_
    rintro _ ⟨f, hf, rfl⟩
    by_cases hfe : f = (x, y)
    · subst hfe; exact ⟨_, hN.ac, rfl⟩
    · exact ⟨f, by rw [hN.eq]; exact Or.inl ⟨hf, hfe⟩, rfl⟩

/-- **A stabilisation in a tetrahedron gives a pair**, with an innermost edge. -/
theorem TetForm.exists_pair (h : TetForm L L') :
    ∃ S a b u v L₁ L₁', TP L₁ L₁' S a b u v ∧ GoodEquiv L L₁ ∧ GoodEquiv L' L₁' := by
  obtain ⟨S, a, b, u, v, L₁, L₁', g1, g1', hT, e, e'⟩ := h
  obtain ⟨b', S', L₂, L₂', g2, g2', e2, e2', hT2, τ, k0, k1, hI⟩ := hT.pull g1.2.1 g1'.2.1 e e'
  obtain ⟨M, hM, hg⟩ := exists_isDelta_pt g2.2.1 (by rw [e2]; exact mem_insert _ _) k0 k1
  obtain ⟨hT3, M', hg', eM'⟩ := hT2.cut k0 k1 g2'.2.1 e2'
  have hn : (a, b') ∉ S' := fun hs => by
    have h1 := hM.ac
    have h2 := pt_mem (a := a) (b := b') k0.le k1.le
    have := hT2.clean _ hs ![1 - τ, τ, 0, 0]
      ⟨fun i => by fin_cases i <;> simp <;> linarith, by simp⟩ (by rw [bc_P]; exact h2)
    rw [bc_P] at this
    rcases this with h | h
    · exact k0.ne' (pt_inj hT2.ab.ne' (h.trans pt_zero.symm))
    · exact k1.ne (pt_inj hT2.ab.ne' (h.trans pt_one.symm))
  refine ⟨insert (a, pt a b' τ) S', pt a b' τ, b', u, v, M, M', ⟨hg.2.1, hg'.2.1, hT3, ?_, eM',
    inner_cut hT2.ab k1 fun s hs hs' => hI s hs hs'⟩, (g1.trans g2).trans hg, (g1'.trans g2').trans hg'⟩
  rw [hM.eq, e2]
  ext f
  simp only [mem_union, mem_diff, mem_insert_iff, mem_singleton_iff]
  constructor
  · tauto
  · rintro (h | h | h)
    · tauto
    · tauto
    · exact Or.inl ⟨Or.inr h, fun h' => hn (h' ▸ h)⟩

/-- **The half-planes of a stabilisation**: `p` and `q` are points of the new edge that lie on two
of the half-planes. -/
structure Paged (M : ℕ) (σ : Equiv.Perm (Fin (m + 1))) (d : ℕ → ℝ × ℝ) (D : Fin (m + 1) → ℕ → ℝ × ℝ)
    (L' : PolygonalLink ℝ (Fin 3 → ℝ)) (S : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))) (a b u v : Fin 3 → ℝ)
    (κ : ℝ) : Prop where
  ang : AngData M σ d D
  tp : TP ang.link L' S a b u v
  pos : 0 < κ
  lt : κ < 1 / 2
  ap : 0 < turn a (pt u v κ)
  bp : 0 < turn b (pt u v κ)
  qa : 0 < turn (pt u v (1 - κ)) a
  qb : 0 < turn (pt u v (1 - κ)) b
  pageP : ∃ k < M, ∃ l : ℝ, 0 < l ∧ d k = l • hor (pt u v κ)
  pageQ : ∃ k < M, ∃ l : ℝ, 0 < l ∧ d k = l • hor (pt u v (1 - κ))

lemma hor_ne_of_turn (h : 0 < turn x y) : hor y ≠ 0 := fun e => by
  rw [turn_eq_det2, e] at h; simp [det2] at h

/-- **Every stabilisation step has common half-planes**, up to isotopy through closed braids. -/
theorem StabStep.exists_paged (h : StabStep L L') (hL : L.IsBraided) (hL' : L'.IsBraided) :
    ∃ (m M : ℕ) (σ : Equiv.Perm (Fin (m + 1))) (d : ℕ → ℝ × ℝ) (D : Fin (m + 1) → ℕ → ℝ × ℝ)
      (K' : PolygonalLink ℝ (Fin 3 → ℝ)) (S : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))) (a b u v : Fin 3 → ℝ)
      (κ : ℝ) (hP : Paged M σ d D K' S a b u v κ), GoodEquiv L hP.ang.link ∧ GoodEquiv L' K' := by
  obtain ⟨S, a, b, u, v, L₀, L₀', h0, g0, g0'⟩ := (h.tet hL hL').exists_pair
  obtain ⟨κ, k0, k1, r1, r2, r3, r4⟩ := h0.tet.exists_cut
  obtain ⟨S₁, a₁, L₁, L₁', h1, g1, g1', s1, v1, w, hw, l, hl, e⟩ :=
    h0.exists_vertex (p := pt u v κ) (hor_ne_of_turn r1)
  obtain ⟨S₂, a₂, L₂, L₂', h2, g2, g2', s2, v2, w', hw', l', hl', e'⟩ :=
    h1.exists_vertex (p := pt u v (1 - κ)) (hor_ne_of_turn (x := pt u v κ) (by
      rw [turn_pt]; exact mul_pos (by linarith) h0.tet.uv))
  have hk : 0 < L₂.k := by
    obtain ⟨_, ⟨i, -⟩, -⟩ := hw'; exact i.pos
  obtain ⟨m, M, σ, d, D, hD, hs⟩ := h2.hL.exists_angData hk
  obtain ⟨S₃, a₃, L₃', h3, g3', s3⟩ := h2.subdivide hs
  have ha : a₃ ∈ segment ℝ a b := by
    have r := right_mem_segment ℝ a b
    have c := convex_segment (𝕜 := ℝ) a b
    exact c.segment_subset (c.segment_subset s1 r s2) r s3
  have page : ∀ w ∈ vset L₂, ∀ {l : ℝ} {p}, 0 < l → hor w = l • hor p →
      ∃ k < M, ∃ l : ℝ, 0 < l ∧ d k = l • hor p := by
    rintro _ ⟨f, hf, rfl⟩ l p hl e
    obtain ⟨q, hq⟩ := hs.vtx f hf
    rw [hD.link_dedges] at hq
    obtain ⟨r, k, hk, e1⟩ := hq
    have e2 := hor_angVert (d := d) (D := D) r k
    rw [← show f.1 = angVert d D r k from congrArg Prod.fst e1] at e2
    have c := hD.pos r k hk
    refine ⟨k, hk, (D r k).1 * l, mul_pos c hl, ?_⟩
    rw [mul_smul, ← e, e2, smul_smul, mul_inv_cancel₀ c.ne', one_smul]
  refine ⟨m, M, σ, d, D, L₃', S₃, a₃, b, u, v, κ, ⟨hD, h3, k0, k1, ?_, r2, ?_, r4, page w (v2 hw) hl e,
    page w' hw' hl' e'⟩, ((g0.trans g1).trans g2).trans (hs.good h2.hL),
    ((g0'.trans g1').trans g2').trans g3'⟩
  · obtain ⟨α, β, c1, c2, c3, rfl⟩ := ha
    have : turn (α • a + β • b) (pt u v κ) = α * turn a (pt u v κ) + β * turn b (pt u v κ) := by
      simp only [turn, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
    rw [this]
    rcases c1.eq_or_lt with rfl | c1
    · rw [show β = 1 by linarith]; linarith
    · have := mul_pos c1 r1; have := mul_nonneg c2 r2.le; linarith
  · obtain ⟨α, β, c1, c2, c3, rfl⟩ := ha
    have : turn (pt u v (1 - κ)) (α • a + β • b) =
        α * turn (pt u v (1 - κ)) a + β * turn (pt u v (1 - κ)) b := by
      simp only [turn, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
    rw [this]
    rcases c1.eq_or_lt with rfl | c1
    · rw [show β = 1 by linarith]; linarith
    · have := mul_pos c1 r3; have := mul_nonneg c2 r4.le; linarith

end QOU.MathlibExt.PL
