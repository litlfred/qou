/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.Corner

set_option autoImplicit false

/-!
# The tetrahedron of a stabilisation: the second case

The next edge `(b, z)` points into the space between the two triangles. Then `b` and a point `b₁` of
`[b, z]` close to `b` are the first two corners of the tetrahedron (`Corner.tet₂`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink Filter Topology

variable {a b m d z u v : Fin 3 → ℝ} {R S : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))}
  {L L' : PolygonalLink ℝ (Fin 3 → ℝ)}

section caseF
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable {ε α β γ : ℝ} (h0 : 0 < ε) (h1 : ε < 1) (hα : 0 < α) (hγ : 0 < γ)
include h0 h1 hα hγ

/-- The coordinates of the point on the next edge. -/
local notation "P" => (![1 - ε * (α + β + γ), ε * α, ε * β, ε * γ] : Fin 4 → ℝ)
/-- The coordinates of the end of the next edge. -/
local notation "Z" => (![1 - α - β - γ, α, β, γ] : Fin 4 → ℝ)

lemma two_zero {x y A : ℝ} (hA : 0 < A) (hx : 0 ≤ x) (hy : 0 ≤ y) (h : x * A + y * (ε * A) = 0) :
    x = 0 ∧ y = 0 := by
  have p1 := mul_nonneg hx hA.le
  have p2 := mul_nonneg hy (mul_pos h0 hA).le
  exact ⟨zero_of_mul hA (by linarith), zero_of_mul (mul_pos h0 hA) (by linarith)⟩

lemma tf1 {s : Fin 4 → ℝ} (h3 : s 3 = 0) : TS e0 Z P e1 s := by
  coords
  rw [h3, mul_zero] at k3
  exact Or.inl (two_zero h0 h1 hα hγ hγ hy hw k3)

lemma tf3 {s : Fin 4 → ℝ} (h3 : s 1 = 0) : TS e0 Z P s e3 := by
  coords
  rw [h3, mul_zero] at k1
  exact Or.inl (two_zero h0 h1 hα hγ hα hy hw k1)

lemma tf5 : TS e3 P e0 P Z := by
  coords
  have h3 : (y * ε) * α = (δ * ε + η) * α := by linarith
  have h4 := eq_of_mul hα h3
  have h5 : η * (1 - ε) + ε * (x + w) = 0 := by
    have e1 : y = 1 - x - w := by linarith
    have e2 : δ = 1 - η := by linarith
    rw [e1, e2] at h4; linarith
  have p1 := mul_nonneg he (show 0 ≤ 1 - ε by linarith)
  have p2 := mul_nonneg h0.le (add_nonneg hx hw)
  have := zero_of_mul' h0 (x := x + w) (by linarith)
  right; constructor <;> linarith

lemma tf6 : TS e3 P e0 e1 e2 := by
  coords
  have p := mul_nonneg hy (mul_pos h0 hγ).le
  have := zero_of_mul (mul_pos h0 hγ) (x := y) (by linarith)
  subst this
  exfalso; linarith

lemma tf7 : TS e3 P e0 e2 e3 := by
  coords
  have := zero_of_mul (mul_pos h0 hα) k1
  subst this
  left; constructor <;> linarith

lemma tf8 : TS e1 e2 e0 e2 e3 := by
  coords
  right; constructor <;> linarith

lemma tf9 : TS e1 e2 e0 e3 P := by
  coords
  have p := mul_nonneg he (mul_pos h0 hγ).le
  have := zero_of_mul (mul_pos h0 hγ) (x := η) (by linarith)
  subst this
  exfalso; linarith

lemma tf10 : TS e1 e2 e0 P Z := by
  coords
  have := two_zero h0 h1 hα hγ hγ he hd (by linarith)
  exfalso; linarith

lemma tf11 : TS e1 e2 e0 e1 e1 := by
  coords
  left; constructor <;> linarith

lemma tg1 : TE e0 P e1 e0 := by
  coords4
  have p := mul_nonneg n1 (mul_pos h0 hγ).le
  have h3 := zero_of_mul (mul_pos h0 hγ) (x := w 1) (by linarith)
  rw [h3] at k1 k2 k3
  left; exact ⟨h3, by linarith, by linarith⟩

lemma tg2 : TE e0 P P Z := by
  coords4
  have h3 : (w 1 * ε) * α = (δ * ε + η) * α := by linarith
  have h4 := eq_of_mul hα h3
  have h5 : η * (1 - ε) + ε * (w 0 + w 2 + w 3) = 0 := by
    have e1 : w 1 = 1 - w 0 - w 2 - w 3 := by linarith
    have e2 : δ = 1 - η := by linarith
    rw [e1, e2] at h4; linarith
  have p1 := mul_nonneg he (show 0 ≤ 1 - ε by linarith)
  have p2 := mul_nonneg h0.le (add_nonneg (add_nonneg n0 n2) n3)
  have := zero_of_mul' h0 (x := w 0 + w 2 + w 3) (by linarith)
  right; exact ⟨by linarith, by linarith, by linarith⟩

end caseF

set_option maxHeartbeats 400000 in
/-- **The thin tetrahedron on the next edge.** -/
theorem Corner.tet₂ (h : Corner R a b m d z) (hR : R.Finite) (hL : L.IsBraided) (hL' : L'.IsBraided)
    (e : L.dedges = insert (a, b) (insert (b, z) R))
    (e' : L'.dedges = insert (a, m) (insert (m, d) (insert (d, b) (insert (b, z) R))))
    {α β γ : ℝ} (hz : z = bc b a m d ![1 - α - β - γ, α, β, γ]) (hα : 0 < α) (hγ : 0 < γ) :
    TetForm L L' := by
  have hI := h.ind
  have t1 := h.ab; have t2 := h.am; have t3 := h.bm; have t4 := h.md; have t5 := h.db; have t6 := h.bz
  obtain ⟨θ, hθ, H⟩ := exists_thin (isClosed_edges hR) (disjoint_left.2 fun y hy hy' => by
    obtain ⟨f, hf, hy'⟩ := mem_iUnion₂.1 hy'
    exact h.near2 f hf y hy hy')
  have c1 : Continuous fun ε => turn d (pt b z ε) := by unfold turn pt; fun_prop
  have c2 : Continuous fun ε => turn (pt b z ε) m := by unfold turn pt; fun_prop
  obtain ⟨ε, ⟨⟨q1, q2⟩, q3⟩, h0, h1⟩ :=
    (((ev_pos c1 (by simpa using t5)).and (ev_pos c2 (by simpa using t3))).and (ev_dist b z hθ)).and
      (Ioo_mem_nhdsGT (show (0 : ℝ) < 1 by norm_num)) |>.exists
  have eP : bc b a m d ![1 - ε * (α + β + γ), ε * α, ε * β, ε * γ] = pt b z ε := by
    rw [hz]; simp only [bc, pt, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]; module
  have hP : Sum1 ![1 - ε * (α + β + γ), ε * α, ε * β, ε * γ] := by
    show 1 - ε * (α + β + γ) + ε * α + ε * β + ε * γ = 1; ring
  have hZ : Sum1 ![1 - α - β - γ, α, β, γ] := by show 1 - α - β - γ + α + β + γ = 1; ring
  have hb : dist b b < θ := by simpa using hθ
  have r1 : 0 < turn b (pt b z ε) := by
    rw [frame_right, turn_self]; have := mul_pos h0 t6; linarith
  have r2 : 0 < turn (pt b z ε) z := by
    rw [frame_left, turn_self]; have := mul_pos (show 0 < 1 - ε by linarith) t6; linarith
  have hop : pt b z ε ∈ openSegment ℝ b z := ⟨1 - ε, ε, by linarith, h0, by ring, by unfold pt; module⟩
  have hhull : convexHull ℝ {b, z, pt b z ε} ⊆ segment ℝ b z := by
    refine convexHull_min ?_ (convex_segment _ _)
    rintro _ (rfl | rfl | rfl)
    exacts [left_mem_segment ℝ _ _, right_mem_segment ℝ _ _, openSegment_subset_segment ℝ _ _ hop]
  have cR : Clean b z (pt b z ε) R := fun f hf y hy hy' => Or.inr (h.near3 f hf y (hhull hy) hy')
  rw [← eP] at r1 r2 hop cR q1 q2 q3
  -- the old closed braid
  obtain ⟨L₁, k1, l1⟩ : ∃ L₁, GoodEquiv L L₁ ∧ L₁.dedges =
      insert (b, bc b a m d ![1 - ε * (α + β + γ), ε * α, ε * β, ε * γ])
        (insert (bc b a m d ![1 - ε * (α + β + γ), ε * α, ε * β, ε * γ], z) (insert (a, b) R)) := by
    refine good_insert hL (by rw [e, insert_comm]) (Or.inr hop) (.insert ?_ cR) r1 r2
    have := (tf1 (β := β) h0 h1 hα hγ (s := e0) (by simp [e0])).meet' hI bary0.sum hZ hP bary1.sum bary0.sum
    rwa [bc0, bc1, ← hz] at this
  -- its stabilisation
  obtain ⟨L₁', k1', l1'⟩ : ∃ L₁', GoodEquiv L' L₁' ∧ L₁'.dedges =
      insert (b, bc b a m d ![1 - ε * (α + β + γ), ε * α, ε * β, ε * γ])
        (insert (bc b a m d ![1 - ε * (α + β + γ), ε * α, ε * β, ε * γ], z)
          (insert (a, m) (insert (m, d) (insert (d, b) R)))) := by
    refine good_insert hL' (by rw [e']; ext y; simp only [mem_insert_iff]; tauto) (Or.inr hop)
      (.insert ?_ (.insert ?_ (.insert ?_ cR))) r1 r2
    · have := (tf1 (β := β) h0 h1 hα hγ (s := e2) (by simp [e2])).meet' hI bary0.sum hZ hP bary1.sum bary2.sum
      rwa [bc0, bc1, bc2, ← hz] at this
    · have := (tf3 (β := β) h0 h1 hα hγ (s := e2) (by simp [e2])).meet' hI bary0.sum hZ hP bary2.sum bary3.sum
      rwa [bc0, bc2, bc3, ← hz] at this
    · have := (tf3 (β := β) h0 h1 hα hγ (s := e0) (by simp [e0])).meet' hI bary0.sum hZ hP bary0.sum bary3.sum
      rw [bc0, bc3, ← hz, segment_symm] at this; exact this
  obtain ⟨L₂', k2', l2'⟩ : ∃ L₂', GoodEquiv L₁' L₂' ∧ L₂'.dedges =
      insert (d, bc b a m d ![1 - ε * (α + β + γ), ε * α, ε * β, ε * γ])
        (insert (bc b a m d ![1 - ε * (α + β + γ), ε * α, ε * β, ε * γ], z)
          (insert (a, m) (insert (m, d) R))) := by
    refine good_remove k1'.2.1 (x := b) (by
        rw [l1']
        generalize bc b a m d ![1 - ε * (α + β + γ), ε * α, ε * β, ε * γ] = B
        ext y; simp only [mem_insert_iff]; tauto)
      (.insert ?_ (.insert ?_ (.insert ?_ ?_))) q1
    · have := (tf5 (β := β) h0 h1 hα hγ).meet' hI bary3.sum hP bary0.sum hP hZ
      rwa [bc0, bc3, ← hz] at this
    · have := (tf6 (β := β) h0 h1 hα hγ).meet' hI bary3.sum hP bary0.sum bary1.sum bary2.sum
      rwa [bc0, bc1, bc2, bc3] at this
    · have := (tf7 (β := β) h0 h1 hα hγ).meet' hI bary3.sum hP bary0.sum bary2.sum bary3.sum
      rwa [bc0, bc2, bc3] at this
    · intro f hf y hy hy'
      obtain ⟨r, s, t, n1, n2, n3, n4, rfl⟩ := mem_tri.1 hy
      exfalso
      refine H b _ hb q3 ![t, s, 0, r]
        ⟨fun i => by fin_cases i <;> simp [*], by simp; linarith⟩ (mem_biUnion hf ?_)
      convert hy' using 1
      generalize bc b a m d ![1 - ε * (α + β + γ), ε * α, ε * β, ε * γ] = q
      simp [bc]; module
  obtain ⟨L₃', k3', l3'⟩ : ∃ L₃', GoodEquiv L₂' L₃' ∧ L₃'.dedges =
      insert (a, b) (insert (b, m) (insert (m, d)
        (insert (d, bc b a m d ![1 - ε * (α + β + γ), ε * α, ε * β, ε * γ])
          (insert (bc b a m d ![1 - ε * (α + β + γ), ε * α, ε * β, ε * γ], z) R)))) := by
    refine good_insert k2'.2.1 (by
        rw [l2']
        generalize bc b a m d ![1 - ε * (α + β + γ), ε * α, ε * β, ε * γ] = B
        ext y; simp only [mem_insert_iff]; tauto) ?_
      (.insert ?_ (.insert ?_ (.insert ?_ ?_))) t1 t3
    · have := sharp_of hI bary1 bary2 bary0 fun y w K => by
        have k1 := K 1; have k2 := K 2
        simp only [e0, e1, e2, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, mul_zero,
          sub_zero, mul_one, zero_sub, add_zero] at k1 k2
        subst k2
        exact ⟨rfl, by linarith⟩
      rwa [bc0, bc1, bc2] at this
    · have := (tf8 h0 h1 hα hγ).meet hI bary1 bary2 bary0 bary2 bary3
      rwa [bc0, bc1, bc2, bc3] at this
    · have := (tf9 (β := β) h0 h1 hα hγ).meet' hI bary1.sum bary2.sum bary0.sum bary3.sum hP
      rwa [bc0, bc1, bc2, bc3] at this
    · have := (tf10 (β := β) h0 h1 hα hγ).meet' hI bary1.sum bary2.sum bary0.sum hP hZ
      rwa [bc0, bc1, bc2, ← hz] at this
    · have := h.clean1 bary1 bary2 bary0 (by simp [e1]) (by simp [e2]) (by simp [e0]) (tf11 h0 h1 hα hγ)
      rwa [bc0, bc1, bc2] at this
  -- the tetrahedron
  refine ⟨insert (a, b) (insert (bc b a m d ![1 - ε * (α + β + γ), ε * α, ε * β, ε * γ], z) R),
    b, bc b a m d ![1 - ε * (α + β + γ), ε * α, ε * β, ε * γ], m, d, L₁, L₃', k1,
    (k1'.trans k2').trans k3', ⟨?_, ?_, r1, t3, t4, q1, t5, q2⟩, ?_, ?_⟩
  · intro w hs K
    have K' : bc (bc b a m d e0) (bc b a m d ![1 - ε * (α + β + γ), ε * α, ε * β, ε * γ]) m d w = 0 := by
      rw [bc0]; exact K
    rw [bc_two] at K'
    have key := hI _ (by
      simp only [e0, e2, e3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
      linear_combination hs) K'
    have k1 := key 1; have k2 := key 2; have k3 := key 3
    simp only [e0, e2, e3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, mul_zero, mul_one,
      add_zero, zero_add] at k1 k2 k3
    have e6 := zero_of_mul (mul_pos h0 hα) k1
    rw [e6] at k2 k3 hs
    have e2 : w 2 = 0 := by linarith
    have e3 : w 3 = 0 := by linarith
    intro i; fin_cases i
    · show w 0 = 0
      linarith
    · exact e6
    · exact e2
    · exact e3
  · rintro f (rfl | rfl | hf) w hw hy
    · have := (tg1 (β := β) h0 h1 hα hγ).meet hI bary0.sum hP bary1.sum bary0.sum hw (by
        rw [bc0, bc1]; exact hy)
      rwa [bc0] at this
    · have := (tg2 (β := β) h0 h1 hα hγ).meet hI bary0.sum hP hP hZ hw (by
        rw [bc0, ← hz]; exact hy)
      rwa [bc0] at this
    · exact (H _ _ hb q3 w hw (mem_biUnion hf hy)).elim
  · rw [l1]
    generalize bc b a m d ![1 - ε * (α + β + γ), ε * α, ε * β, ε * γ] = B
    ext y; simp only [mem_insert_iff]; tauto
  · rw [l3']
    generalize bc b a m d ![1 - ε * (α + β + γ), ε * α, ε * β, ε * γ] = B
    ext y; simp only [mem_insert_iff]; tauto

end QOU.MathlibExt.PL
