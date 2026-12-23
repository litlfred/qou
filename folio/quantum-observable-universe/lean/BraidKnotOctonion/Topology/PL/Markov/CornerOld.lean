/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.Corner

set_option autoImplicit false

/-!
# The tetrahedron of a stabilisation: the first case

The next edge `(b, z)` does not enter the space between the two triangles. Then two points `a₁`, `b₁` of
`[a, b]` close to `b` are the first two corners of the tetrahedron (`Corner.tet₁`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink Filter Topology

variable {a b m d z u v : Fin 3 → ℝ} {R S : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))}
  {L L' : PolygonalLink ℝ (Fin 3 → ℝ)}

section caseB
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable {ε α β γ : ℝ} (h0 : 0 < ε) (h1 : ε < 1 / 2)
  (g1 : ¬ (γ = 0 ∧ 0 ≤ α ∧ 0 ≤ β)) (g2 : ¬ (α = 0 ∧ 0 ≤ β ∧ 0 ≤ γ)) (hB : α ≤ 0 ∨ γ ≤ 0)
include h0 h1 g1 g2 hB

/-- The coordinates of the first point. -/
local notation "P₁" => (![1 - 2 * ε, 2 * ε, 0, 0] : Fin 4 → ℝ)
/-- The coordinates of the second point. -/
local notation "P₂" => (![1 - ε, ε, 0, 0] : Fin 4 → ℝ)
/-- The coordinates of the end of the next edge. -/
local notation "Z" => (![1 - α - β - γ, α, β, γ] : Fin 4 → ℝ)

/-- The next edge does not enter the cone of `a`, `m`, `d`. -/
lemma not_cone {t x y w : ℝ} (ht : 0 ≤ t) (hx : 0 ≤ x) (hy : 0 ≤ y) (hw : 0 ≤ w)
    (e1 : t * α = x) (e2 : t * β = y) (e3 : t * γ = w) : t = 0 := by
  by_contra h
  have ht : 0 < t := ht.lt_of_ne' h
  have a0 : 0 ≤ α := nonneg_of_mul_nonneg_right (e1 ▸ hx) ht
  have b0 : 0 ≤ β := nonneg_of_mul_nonneg_right (e2 ▸ hy) ht
  have c0 : 0 ≤ γ := nonneg_of_mul_nonneg_right (e3 ▸ hw) ht
  rcases hB with h | h
  · exact g2 ⟨le_antisymm h a0, b0, c0⟩
  · exact g1 ⟨le_antisymm h c0, a0, b0⟩

/-- A triangle of the tetrahedron `b a m d` meets the next edge only in `b`. -/
lemma tsZ {p q x : Fin 4 → ℝ} (hp : Bary p) (hq : Bary q) (hx : Bary x) (H : TS p q x e0 e0) :
    TS p q x e0 Z := by
  intro r s t δ η hr hs ht hd he h2 h3 K
  have k1 := K 1; have k2 := K 2; have k3 := K 3
  simp only [e0, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, mul_zero, zero_add]
    at k1 k2 k3
  have pos : ∀ i, 0 ≤ r * p i + s * q i + t * x i := fun i =>
    add_nonneg (add_nonneg (mul_nonneg hr (hp.nonneg i)) (mul_nonneg hs (hq.nonneg i)))
      (mul_nonneg ht (hx.nonneg i))
  have := not_cone h0 h1 g1 g2 hB he (pos 1) (pos 2) (pos 3) k1.symm k2.symm k3.symm
  refine H r s t δ η hr hs ht hd he h2 h3 fun i => ?_
  rw [K i, this]; ring


lemma tb1 : TS e1 e0 P₁ e0 e0 := by
  coords
  have := mul_nonneg hw h0.le
  right; constructor
  · linarith
  · exact zero_of_mul h0 (by linarith)

lemma tb2 : TS e1 e0 P₁ e1 e1 := by
  coords
  have h3 : y + w * (1 - 2 * ε) = 0 := by linarith
  have := mul_nonneg hw (show 0 ≤ 1 - 2 * ε by linarith)
  left; constructor
  · linarith
  · exact zero_of_mul (show 0 < 1 - 2 * ε by linarith) (by linarith)

lemma tb3 : TS P₁ e0 P₂ e1 P₁ := by
  coords
  have h3 : δ * (1 - 2 * ε) + 2 * ε * y + ε * w = 0 := by
    have e1 : x = 1 - y - w := by linarith
    have e2 : η = 1 - δ := by linarith
    rw [e1, e2] at k1; linarith
  have := mul_nonneg hd (show 0 ≤ 1 - 2 * ε by linarith)
  have := mul_nonneg h0.le hw
  have := mul_nonneg h0.le hy
  left; constructor
  · exact zero_of_mul' h0 (by linarith)
  · exact zero_of_mul' h0 (by linarith)

lemma tb4 : TS P₁ e0 P₂ e0 e0 := by
  coords
  have := mul_nonneg hw h0.le
  have := mul_nonneg hx h0.le
  right; constructor
  · exact zero_of_mul h0 (by linarith)
  · exact zero_of_mul h0 (by linarith)

lemma tb5 : TS P₁ e0 P₂ e1 e1 := by
  coords
  have h3 : 2 * ε * y + ε * w + (1 - 2 * ε) = 0 := by
    have e1 : x = 1 - y - w := by linarith
    rw [e1] at k1; linarith
  have := mul_nonneg h0.le hw
  have := mul_nonneg h0.le hy
  exfalso; linarith

lemma tb6 : TS e3 e0 P₂ e1 e2 := by
  coords
  have := mul_le_of_le_one_left h0.le (show w ≤ 1 by linarith)
  exfalso; linarith

lemma tb7 : TS e3 e0 P₂ e2 e3 := by
  coords
  have h3 := zero_of_mul h0 k1
  left; constructor <;> linarith

lemma tb8 : TS e3 e0 P₂ e0 e0 := by
  coords
  right; exact ⟨by linarith, zero_of_mul h0 k1⟩

lemma tb9 : TS e1 e2 P₁ e2 e3 := by
  coords
  right; constructor <;> linarith

lemma tb10' {t : ℝ} (x w : ℝ) (hx : 0 ≤ x) (ht : t ≤ 1) (hs : x + w = 1) (k : x + w * (2 * ε) = t * ε) :
    False := by
  have e : w = 1 - x := by linarith
  rw [e] at k
  have := mul_nonneg hx (show 0 ≤ 1 - 2 * ε by linarith)
  have := mul_le_of_le_one_left h0.le ht
  linarith

lemma tb10 : TS e1 e2 P₁ e3 P₂ := by
  coords
  exact (tb10' h0 h1 g1 g2 hB x w hx (show η ≤ 1 by linarith) (by linarith) k1).elim

lemma tb11 : TS e1 e2 P₁ P₂ e0 := by
  coords
  exact (tb10' h0 h1 g1 g2 hB x w hx (show δ ≤ 1 by linarith) (by linarith) k1).elim

lemma tb12 : TS e1 e2 P₁ e0 e0 := by
  coords
  exact (tb10' h0 h1 g1 g2 hB x w hx (show (0 : ℝ) ≤ 1 by norm_num) (by linarith) (by linarith)).elim

lemma tb13 : TS e1 e2 P₁ e1 e1 := by
  coords
  have h3 : w * (1 - 2 * ε) = 0 := by linarith
  left; exact ⟨by linarith, zero_of_mul (by linarith) h3⟩

lemma te1 : TE P₁ P₂ e1 P₁ := by
  coords4
  have h3 : δ * (1 - 2 * ε) + ε * w 1 = 0 := by
    have e1 : w 0 = 1 - w 1 := by linarith
    have e2 : η = 1 - δ := by linarith
    rw [e1, e2] at k1; linarith
  have := mul_nonneg hd (show 0 ≤ 1 - 2 * ε by linarith)
  have := mul_nonneg h0.le n1
  left; exact ⟨zero_of_mul' h0 (by linarith), by linarith, by linarith⟩

lemma te2 : TE P₁ P₂ P₂ e0 := by
  coords4
  have h3 : ε * (w 0 + (1 - δ)) = 0 := by
    have e1 : w 1 = 1 - w 0 := by linarith
    rw [e1] at k1; linarith
  have := zero_of_mul' h0 h3
  right; exact ⟨by linarith, by linarith, by linarith⟩

lemma te3 : TE P₁ P₂ e0 Z := by
  coords4
  have p1 := mul_nonneg n0 h0.le
  have p2 := mul_nonneg n1 h0.le
  have := not_cone h0 h1 g1 g2 hB he (x := w 0 * (2 * ε) + w 1 * ε) (by linarith) n2 n3 k1.symm
    k2.symm k3.symm
  rw [this] at k1 k2 k3
  have := zero_of_mul h0 (x := w 0) (by linarith)
  have := zero_of_mul h0 (x := w 1) (by linarith)
  exfalso; linarith

lemma bp1 : Bary P₁ :=
  ⟨fun i => by fin_cases i <;> simp <;> linarith, by simp⟩

lemma bp2 : Bary P₂ :=
  ⟨fun i => by fin_cases i <;> simp <;> linarith, by simp⟩

end caseB

lemma Bary.sum1 {w : Fin 4 → ℝ} (h : Bary w) : Sum1 w := h.sum

section sets
variable {X : Type*} (x y p q : X) (T : Set X)

lemma ins₃ : insert x (insert y (insert p T)) = insert p (insert x (insert y T)) := by
  rw [insert_comm y p, insert_comm x p]

lemma ins₂₂ : insert x (insert y (insert p (insert q T))) = insert p (insert q (insert x (insert y T))) := by
  rw [ins₃ x y p, ins₃ x y q]

lemma ins₁₃ : insert x (insert y (insert p (insert q T))) = insert y (insert p (insert q (insert x T))) := by
  rw [insert_comm x y, insert_comm x p, insert_comm x q]

end sets

lemma bc_P (t : ℝ) : bc a b u v ![1 - t, t, 0, 0] = pt a b t := by simp [bc, pt]; module

/-- **The thin tetrahedron on the old edge.** -/
theorem Corner.tet₁ (h : Corner R a b m d z) (hR : R.Finite) (hL : L.IsBraided) (hL' : L'.IsBraided)
    (e : L.dedges = insert (a, b) (insert (b, z) R))
    (e' : L'.dedges = insert (a, m) (insert (m, d) (insert (d, b) (insert (b, z) R))))
    {α β γ : ℝ} (hz : z = bc b a m d ![1 - α - β - γ, α, β, γ])
    (g1 : ¬ (γ = 0 ∧ 0 ≤ α ∧ 0 ≤ β)) (g2 : ¬ (α = 0 ∧ 0 ≤ β ∧ 0 ≤ γ)) (hB : α ≤ 0 ∨ γ ≤ 0) :
    TetForm L L' := by
  have hI := h.ind
  have t1 := h.ab; have t2 := h.am; have t3 := h.bm; have t4 := h.md; have t5 := h.db
  obtain ⟨θ, hθ, H⟩ := exists_thin (isClosed_edges hR) (disjoint_left.2 fun y hy hy' => by
    obtain ⟨f, hf, hy'⟩ := mem_iUnion₂.1 hy'
    exact h.near2 f hf y hy hy')
  have c1 : Continuous fun ε => turn d (pt b a ε) := by unfold turn pt; fun_prop
  have c2 : Continuous fun ε => turn (pt b a ε) m := by unfold turn pt; fun_prop
  have dbl : Tendsto (fun ε : ℝ => 2 * ε) (𝓝[>] 0) (𝓝[>] 0) := by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
    · have : Tendsto (fun ε : ℝ => 2 * ε) (𝓝 0) (𝓝 (2 * 0)) := (continuous_const.mul continuous_id).tendsto 0
      rw [mul_zero] at this; exact this.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with ε hε
      have : 0 < ε := hε
      exact mem_Ioi.2 (by positivity)
  have ev1 := ev_pos c1 (by simpa using t5)
  have ev2 := ev_pos c2 (by simpa using t3)
  have ev3 := ev_dist b a hθ
  obtain ⟨ε, ⟨⟨⟨q1, q1'⟩, q2, q2'⟩, q3, q3'⟩, h0, h1⟩ :=
    ((((ev1.and (dbl.eventually ev1)).and (ev2.and (dbl.eventually ev2))).and
      (ev3.and (dbl.eventually ev3))).and
      (Ioo_mem_nhdsGT (show (0 : ℝ) < 1 / 2 by norm_num))).exists
  have eP : bc b a m d ![1 - 2 * ε, 2 * ε, 0, 0] = pt b a (2 * ε) := bc_P _
  have eQ : bc b a m d ![1 - ε, ε, 0, 0] = pt b a ε := bc_P _
  have hP := bp1 h0 h1 g1 g2 hB
  have hQ := bp2 h0 h1 g1 g2 hB
  have hZ : Sum1 ![1 - α - β - γ, α, β, γ] := by show 1 - α - β - γ + α + β + γ = 1; ring
  have thin : ∀ w, Bary w → ∀ f ∈ R, bc (pt b a (2 * ε)) (pt b a ε) m d w ∉ segment ℝ f.1 f.2 :=
    fun w hw f hf hy => H _ _ q3' q3 w hw (mem_biUnion hf hy)
  -- the turns
  have r1 : 0 < turn a (pt b a (2 * ε)) := by
    rw [frame_right, turn_self]; have := mul_pos (show 0 < 1 - 2 * ε by linarith) t1; linarith
  have r2 : 0 < turn (pt b a (2 * ε)) b := by
    rw [frame_left, turn_self]; have := mul_pos (show 0 < 2 * ε by linarith) t1; linarith
  have r3 : 0 < turn (pt b a (2 * ε)) (pt b a ε) := by
    rw [turn_pt, turn_neg b a]; have := mul_pos h0 t1; linarith
  have r4 : 0 < turn (pt b a ε) b := by
    rw [frame_left, turn_self]; have := mul_pos h0 t1; linarith
  rw [← eP, ← eQ] at thin
  rw [← eP] at r1 r2 r3 q1' q2'
  rw [← eQ] at r3 r4 q1 q2
  -- the old closed braid
  obtain ⟨L₁, k1, l1⟩ : ∃ L₁, GoodEquiv L L₁ ∧ L₁.dedges =
      insert (a, bc b a m d ![1 - 2 * ε, 2 * ε, 0, 0])
        (insert (bc b a m d ![1 - 2 * ε, 2 * ε, 0, 0], b) (insert (b, z) R)) := by
    refine good_insert hL e (Or.inr ?_) (.insert ?_ ?_) r1 r2
    · rw [eP]
      exact ⟨2 * ε, 1 - 2 * ε, by linarith, by linarith, by ring, by unfold pt; module⟩
    · have := (tsZ h0 h1 g1 g2 hB bary1 bary0 hP (tb1 h0 h1 g1 g2 hB)).meet' hI bary1.sum1 bary0.sum1 hP.sum1
        bary0.sum1 hZ
      rwa [bc0, bc1, ← hz] at this
    · have := h.clean1 bary1 bary0 hP (by simp [e1]) (by simp [e0]) (by simp) (tb2 h0 h1 g1 g2 hB)
      rwa [bc0, bc1] at this
  obtain ⟨L₂, k2, l2⟩ : ∃ L₂, GoodEquiv L₁ L₂ ∧ L₂.dedges =
      insert (bc b a m d ![1 - 2 * ε, 2 * ε, 0, 0], bc b a m d ![1 - ε, ε, 0, 0])
        (insert (bc b a m d ![1 - ε, ε, 0, 0], b)
          (insert (a, bc b a m d ![1 - 2 * ε, 2 * ε, 0, 0]) (insert (b, z) R))) := by
    refine good_insert k1.2.1 (by rw [l1, insert_comm]) (Or.inr ?_) (.insert ?_ (.insert ?_ ?_)) r3 r4
    · rw [eP, eQ]
      exact ⟨1 / 2, 1 / 2, by norm_num, by norm_num, by norm_num, by unfold pt; module⟩
    · have := (tb3 h0 h1 g1 g2 hB).meet hI hP bary0 hQ bary1 hP
      rwa [bc0, bc1] at this
    · have := (tsZ h0 h1 g1 g2 hB hP bary0 hQ (tb4 h0 h1 g1 g2 hB)).meet' hI hP.sum1 bary0.sum1 hQ.sum1
        bary0.sum1 hZ
      rwa [bc0, ← hz] at this
    · have := h.clean1 hP bary0 hQ (by simp) (by simp [e0]) (by simp) (tb5 h0 h1 g1 g2 hB)
      rwa [bc0] at this
  -- its stabilisation
  obtain ⟨L₁', k1', l1'⟩ : ∃ L₁', GoodEquiv L' L₁' ∧ L₁'.dedges =
      insert (d, bc b a m d ![1 - ε, ε, 0, 0]) (insert (bc b a m d ![1 - ε, ε, 0, 0], b)
        (insert (a, m) (insert (m, d) (insert (b, z) R)))) := by
    refine good_insert hL' (e'.trans (ins₃ _ _ _ _)) ?_
      (.insert ?_ (.insert ?_ (.insert ?_ ?_))) q1 r4
    · have := sharp_of hI bary3 bary0 hQ fun y w K => by
        have k1 := K 1; have k3 := K 3
        simp only [e0, e3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, mul_zero,
          sub_zero, zero_add] at k1 k3
        obtain rfl := zero_of_mul h0 k1
        exact ⟨by linarith, rfl⟩
      rwa [bc0, bc3] at this
    · have := (tb6 h0 h1 g1 g2 hB).meet hI bary3 bary0 hQ bary1 bary2
      rwa [bc0, bc1, bc2, bc3] at this
    · have := (tb7 h0 h1 g1 g2 hB).meet hI bary3 bary0 hQ bary2 bary3
      rwa [bc0, bc2, bc3] at this
    · have := (tsZ h0 h1 g1 g2 hB bary3 bary0 hQ (tb8 h0 h1 g1 g2 hB)).meet' hI bary3.sum1 bary0.sum1 hQ.sum1
        bary0.sum1 hZ
      rwa [bc0, bc3, ← hz] at this
    · intro f hf y hy hy'
      obtain ⟨r, s, t, n1, n2, n3, n4, rfl⟩ := mem_tri.1 hy
      exfalso
      refine H b (pt b a ε) (by simpa using hθ) q3 ![s, t, 0, r]
        ⟨fun i => by fin_cases i <;> simp [*], by simp; linarith⟩ (mem_biUnion hf ?_)
      convert hy' using 1
      rw [eQ]; simp [bc]; module
  obtain ⟨L₂', k2', l2'⟩ : ∃ L₂', GoodEquiv L₁' L₂' ∧ L₂'.dedges =
      insert (a, bc b a m d ![1 - 2 * ε, 2 * ε, 0, 0]) (insert (bc b a m d ![1 - 2 * ε, 2 * ε, 0, 0], m)
        (insert (m, d) (insert (d, bc b a m d ![1 - ε, ε, 0, 0])
          (insert (bc b a m d ![1 - ε, ε, 0, 0], b) (insert (b, z) R))))) := by
    refine good_insert k1'.2.1 (l1'.trans (ins₂₂ _ _ _ _ _)) ?_
      (.insert ?_ (.insert ?_ (.insert ?_ (.insert ?_ ?_)))) r1 q2'
    · have := sharp_of hI bary1 bary2 hP fun y w K => by
        have k1 := K 1; have k2 := K 2
        simp only [e1, e2, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, mul_zero,
          sub_zero, mul_one, zero_sub, add_zero] at k1 k2
        subst k2
        exact ⟨rfl, zero_of_mul (show 0 < 1 - 2 * ε by linarith) (by linarith)⟩
      rwa [bc1, bc2] at this
    · have := (tb9 h0 h1 g1 g2 hB).meet hI bary1 bary2 hP bary2 bary3
      rwa [bc1, bc2, bc3] at this
    · have := (tb10 h0 h1 g1 g2 hB).meet hI bary1 bary2 hP bary3 hQ
      rwa [bc1, bc2, bc3] at this
    · have := (tb11 h0 h1 g1 g2 hB).meet hI bary1 bary2 hP hQ bary0
      rwa [bc0, bc1, bc2] at this
    · have := (tsZ h0 h1 g1 g2 hB bary1 bary2 hP (tb12 h0 h1 g1 g2 hB)).meet' hI bary1.sum1 bary2.sum1 hP.sum1
        bary0.sum1 hZ
      rwa [bc0, bc1, bc2, ← hz] at this
    · have := h.clean1 bary1 bary2 hP (by simp [e1]) (by simp [e2]) (by simp) (tb13 h0 h1 g1 g2 hB)
      rwa [bc1, bc2] at this
  -- the tetrahedron
  refine ⟨insert (a, bc b a m d ![1 - 2 * ε, 2 * ε, 0, 0])
      (insert (bc b a m d ![1 - ε, ε, 0, 0], b) (insert (b, z) R)),
    bc b a m d ![1 - 2 * ε, 2 * ε, 0, 0], bc b a m d ![1 - ε, ε, 0, 0], m, d, L₂, L₂', k1.trans k2,
    k1'.trans k2', ⟨?_, ?_, r3, q2', t4, q1, q1', q2⟩, ?_, ?_⟩
  · intro w hs K
    rw [bc_two] at K
    have key := hI _ (by
      simp only [e2, e3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
      linear_combination hs) K
    have k1 := key 1; have k2 := key 2; have k3 := key 3
    simp only [e2, e3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, mul_zero, mul_one,
      add_zero, zero_add] at k1 k2 k3
    have e5 : w 1 = - w 0 := by linarith
    have e6 : w 0 = 0 := zero_of_mul h0 (by rw [e5] at k1; linarith)
    intro i; fin_cases i
    · exact e6
    · show w 1 = 0
      rw [e5, e6, neg_zero]
    · exact k2
    · exact k3
  · rintro f (rfl | rfl | rfl | hf) w hw hy
    · refine (te1 h0 h1 g1 g2 hB).meet hI hP.sum1 hQ.sum1 bary1.sum1 hP.sum1 hw ?_
      rwa [bc1]
    · refine (te2 h0 h1 g1 g2 hB).meet hI hP.sum1 hQ.sum1 hQ.sum1 bary0.sum1 hw ?_
      rwa [bc0]
    · refine (te3 h0 h1 g1 g2 hB).meet hI hP.sum1 hQ.sum1 bary0.sum1 hZ hw ?_
      rwa [bc0, ← hz]
    · exact (thin w hw f hf hy).elim
  · exact l2.trans (congrArg _ (insert_comm _ _ _))
  · exact l2'.trans (ins₁₃ _ _ _ _ _)

end QOU.MathlibExt.PL
