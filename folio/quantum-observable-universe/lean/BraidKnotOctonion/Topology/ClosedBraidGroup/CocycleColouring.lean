/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.ClosedBraidGroup.Cells

set_option autoImplicit false

/-!
# The colouring of a cocycle

The colours `t top bot (P s j)` of a cocycle form an admissible colouring (`Shape.adm`), because at a crossing the
transition functions factor through the middle chart.  If a subgroup contains the colours of the regions at the
beginning, then it contains the colours of all regions, and after the normalization all values of the cocycle
(`Shape.cocycle_mem`).
-/

namespace BraidKnotOctonion.ClosedBraidPlane

open Set Topology MathlibExt

namespace Shape

variable {B : Shape} {K : Type*} [Group K] (c : (cov B).Cocycle K)

/-- A point of the neighbourhood of the crossing `s`: a quarter or three quarters through it, in the middle between two levels. -/
noncomputable def M (B : Shape) (s : ℕ) (ξ : ℝ) (i : ℕ) : ℝ × ℝ := (s + ξ, -(B.g s + i + 1 / 2))

/-- The two signs of a crossing: which strand is over. -/
theorem sgn_cases (s : ℕ) : (0 < B.e s ∧ ov B s = f B s ∧ un B s = k B s) ∨ (¬ 0 < B.e s ∧ B.e s = -1 ∧ ov B s = k B s ∧ un B s = f B s) := by
  rcases B.e_eq s with e | e
  · have h : 0 < B.e s := by rw [e]; norm_num
    exact Or.inl ⟨h, by funext q; unfold ov; rw [if_pos h], by funext q; unfold un; rw [if_pos h]⟩
  · have h : ¬ 0 < B.e s := by rw [e]; norm_num
    exact Or.inr ⟨h, e, by funext q; unfold ov; rw [if_neg h], by funext q; unfold un; rw [if_neg h]⟩

/-- The place of `M` relative to the first strand. -/
theorem f_M (s : ℕ) (ξ : ℝ) (i : ℕ) : f B s (M B s ξ i) = i - 1 / 2 - ξ := by unfold f M; ring

/-- The place of `M` relative to the second strand. -/
theorem k_M (s : ℕ) (ξ : ℝ) (i : ℕ) : k B s (M B s ξ i) = i - 3 / 2 + ξ := by unfold k M; ring

/-- The points `M` lie in the box of the crossing. -/
theorem M_mem (s : ℕ) {ξ : ℝ} (h0 : 0 < ξ) (h1 : ξ < 1) {i : ℕ} (hi : i ≤ 2) : M B s ξ i ∈ B.Box s := by
  have hi0 : (0 : ℝ) ≤ i := Nat.cast_nonneg i
  have hi' : (i : ℝ) ≤ 2 := by exact_mod_cast hi
  refine ⟨?_, ?_, ?_, ?_⟩ <;> unfold M <;> simp only <;> linarith

variable {c}

/-- The transition function from the upper to the lower chart is locally constant off the projection. -/
theorem top_bot_const : ∀ q ∈ B.W, ∀ᶠ q' in 𝓝 q, c.t .top .bot q' = c.t .top .bot q := fun q hq =>
  c.t_const _ _ q (V_top_bot.2 hq)

/-- A half of the neighbourhood of a crossing is convex. -/
theorem convex_side (s : ℕ) (ε : ℝ) : Convex ℝ (B.Box s ∩ {q | 0 < ε * ov B s q}) ∧ Convex ℝ (B.Box s ∩ {q | 0 < ε * un B s q}) := by
  have hf : Convex ℝ {q | 0 < ε * f B s q} := by
    have : {q | 0 < ε * f B s q} = {q : ℝ × ℝ | 0 < (-ε) * q.1 + (-ε) * q.2 + ε * (s - B.g s - 1)} := by
      ext q; unfold f; simp only [mem_setOf_eq]; ring_nf
    rw [this]; exact convex_half _ _ _
  have hk : Convex ℝ {q | 0 < ε * k B s q} := by
    have : {q | 0 < ε * k B s q} = {q : ℝ × ℝ | 0 < ε * q.1 + (-ε) * q.2 + ε * (-(B.g s : ℝ) - 2 - s)} := by
      ext q; unfold k; simp only [mem_setOf_eq]; ring_nf
    rw [this]; exact convex_half _ _ _
  rcases sgn_cases (B := B) s with ⟨-, h, h'⟩ | ⟨-, -, h, h'⟩ <;> rw [h, h']
  exacts [⟨(convex_Box s).inter hf, (convex_Box s).inter hk⟩, ⟨(convex_Box s).inter hk, (convex_Box s).inter hf⟩]

/-- The transition function from the upper to the middle chart depends only on the side of the over-strand. -/
theorem w_const (s : Fin B.m) (ε : ℝ) {q q' : ℝ × ℝ} (hq : q ∈ B.Box s) (hq' : q' ∈ B.Box s)
    (h : 0 < ε * ov B s q) (h' : 0 < ε * ov B s q') : c.t .top (.mid s) q = c.t .top (.mid s) q' :=
  eq_of_convex (O := (cov B).V .top (.mid s)) (fun q hq => c.t_const _ _ q hq) (convex_side s ε).1
    (fun p hp => V_top_mid.2 ⟨hp.1, fun e => by have := hp.2; rw [mem_setOf_eq, e, mul_zero] at this; exact lt_irrefl _ this⟩)
    ⟨hq, h⟩ ⟨hq', h'⟩

/-- The transition function from the middle to the lower chart depends only on the side of the under-strand. -/
theorem u_const (s : Fin B.m) (ε : ℝ) {q q' : ℝ × ℝ} (hq : q ∈ B.Box s) (hq' : q' ∈ B.Box s)
    (h : 0 < ε * un B s q) (h' : 0 < ε * un B s q') : c.t (.mid s) .bot q = c.t (.mid s) .bot q' :=
  eq_of_convex (O := (cov B).V (.mid s) .bot) (fun q hq => c.t_const _ _ q hq) (convex_side s ε).2
    (fun p hp => V_mid_bot.2 ⟨hp.1, fun e => by have := hp.2; rw [mem_setOf_eq, e, mul_zero] at this; exact lt_irrefl _ this⟩)
    ⟨hq, h⟩ ⟨hq', h'⟩

/-- The colours at a crossing factor through the middle chart. -/
theorem top_bot_mul (s : Fin B.m) {q : ℝ × ℝ} (hq : q ∈ B.Box s) (ho : ov B s q ≠ 0) (hu : un B s q ≠ 0) :
    c.t .top .bot q = c.t .top (.mid s) q * c.t (.mid s) .bot q :=
  (c.t_mul _ _ _ q (V_top_mid.2 ⟨hq, ho⟩) (V_mid_bot.2 ⟨hq, hu⟩) (V_top_bot.2 ((box_mem_W hq).2 ⟨ho, hu⟩))).symm

/-- The values at the points near a crossing. -/
theorem top_bot_M (s : Fin B.m) : c.t .top .bot (M B s (1 / 4) 0) = c.t .top .bot (P s (B.g s)) ∧
    c.t .top .bot (M B s (1 / 4) 1) = c.t .top .bot (P s (B.g s + 1)) ∧
    c.t .top .bot (M B s (3 / 4) 1) = c.t .top .bot (P (s + 1) (B.g s + 1)) ∧
    c.t .top .bot (M B s (1 / 4) 2) = c.t .top .bot (P s (B.g s + 2)) := by
  have hg0 : (0 : ℝ) ≤ B.g s := Nat.cast_nonneg _
  refine ⟨?_, ?_, ?_, ?_⟩
  · refine const_signs top_bot_const s.2 (-1) (-1) ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
      simp only [P, M, f, k] <;> push_cast <;> linarith
  · refine const_signs top_bot_const s.2 1 (-1) ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
      simp only [P, M, f, k] <;> push_cast <;> linarith
  · refine const_signs top_bot_const s.2 (-1) 1 ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
      simp only [P, M, f, k] <;> push_cast <;> linarith
  · refine const_signs top_bot_const s.2 1 1 ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
      simp only [P, M, f, k] <;> push_cast <;> linarith

variable (c) in
/-- The data of a cocycle at a crossing: the values above and below a crossing at the four points. -/
theorem cross (s : Fin B.m) : ∃ wi wo ui uo : K,
    (∀ q ∈ B.Box s, (0 < ov B s q → c.t .top (.mid s) q = wo) ∧ (ov B s q < 0 → c.t .top (.mid s) q = wi) ∧
      (0 < un B s q → c.t (.mid s) .bot q = uo) ∧ (un B s q < 0 → c.t (.mid s) .bot q = ui)) ∧
    c.t .top .bot (P s (B.g s)) = wi * ui ∧ c.t .top .bot (P s (B.g s + 2)) = wo * uo ∧
    ((0 < B.e s ∧ c.t .top .bot (P s (B.g s + 1)) = wo * ui ∧ c.t .top .bot (P (s + 1) (B.g s + 1)) = wi * uo) ∨
     (¬ 0 < B.e s ∧ B.e s = -1 ∧ c.t .top .bot (P s (B.g s + 1)) = wi * uo ∧ c.t .top .bot (P (s + 1) (B.g s + 1)) = wo * ui)) := by
  have m0 := M_mem (B := B) s (ξ := 1 / 4) (by norm_num) (by norm_num) (i := 0) (by norm_num)
  have m1 := M_mem (B := B) s (ξ := 1 / 4) (by norm_num) (by norm_num) (i := 1) (by norm_num)
  have m2 := M_mem (B := B) s (ξ := 1 / 4) (by norm_num) (by norm_num) (i := 2) (by norm_num)
  have m3 := M_mem (B := B) s (ξ := 3 / 4) (by norm_num) (by norm_num) (i := 1) (by norm_num)
  have f0 := f_M (B := B) s (1 / 4) 0
  have f1 := f_M (B := B) s (1 / 4) 1
  have f2 := f_M (B := B) s (1 / 4) 2
  have f3 := f_M (B := B) s (3 / 4) 1
  have k0 := k_M (B := B) s (1 / 4) 0
  have k1 := k_M (B := B) s (1 / 4) 1
  have k2 := k_M (B := B) s (1 / 4) 2
  have k3 := k_M (B := B) s (3 / 4) 1
  norm_num at f0 f1 f2 f3 k0 k1 k2 k3
  obtain ⟨t0, t1, t3, t2⟩ := top_bot_M (c := c) s
  have hc := sgn_cases (B := B) s
  have o0 : ov B s (M B s (1 / 4) 0) < 0 ∧ un B s (M B s (1 / 4) 0) < 0 := by
    rcases hc with ⟨-, h, h'⟩ | ⟨-, -, h, h'⟩ <;> rw [h, h', f0, k0] <;> norm_num
  have o2 : 0 < ov B s (M B s (1 / 4) 2) ∧ 0 < un B s (M B s (1 / 4) 2) := by
    rcases hc with ⟨-, h, h'⟩ | ⟨-, -, h, h'⟩ <;> rw [h, h', f2, k2] <;> norm_num
  have W : ∀ q ∈ B.Box s, (0 < ov B s q → c.t .top (.mid s) q = c.t .top (.mid s) (M B s (1 / 4) 2)) ∧
      (ov B s q < 0 → c.t .top (.mid s) q = c.t .top (.mid s) (M B s (1 / 4) 0)) ∧
      (0 < un B s q → c.t (.mid s) .bot q = c.t (.mid s) .bot (M B s (1 / 4) 2)) ∧
      (un B s q < 0 → c.t (.mid s) .bot q = c.t (.mid s) .bot (M B s (1 / 4) 0)) := fun q hq =>
    ⟨fun h => w_const s 1 hq m2 (by linarith) (by linarith [o2.1]), fun h => w_const s (-1) hq m0 (by linarith) (by linarith [o0.1]),
      fun h => u_const s 1 hq m2 (by linarith) (by linarith [o2.2]), fun h => u_const s (-1) hq m0 (by linarith) (by linarith [o0.2])⟩
  refine ⟨_, _, _, _, W, ?_, ?_, ?_⟩
  · rw [← t0, top_bot_mul s m0 o0.1.ne o0.2.ne]
  · rw [← t2, top_bot_mul s m2 o2.1.ne' o2.2.ne']
  · rcases hc with ⟨h0, h, h'⟩ | ⟨h0, h00, h, h'⟩
    · have o1 : 0 < ov B s (M B s (1 / 4) 1) ∧ un B s (M B s (1 / 4) 1) < 0 := by rw [h, h', f1, k1]; norm_num
      have o3 : ov B s (M B s (3 / 4) 1) < 0 ∧ 0 < un B s (M B s (3 / 4) 1) := by rw [h, h', f3, k3]; norm_num
      refine Or.inl ⟨h0, ?_, ?_⟩
      · rw [← t1, top_bot_mul s m1 o1.1.ne' o1.2.ne, (W _ m1).1 o1.1, (W _ m1).2.2.2 o1.2]
      · rw [← t3, top_bot_mul s m3 o3.1.ne o3.2.ne', (W _ m3).2.1 o3.1, (W _ m3).2.2.1 o3.2]
    · have o1 : ov B s (M B s (1 / 4) 1) < 0 ∧ 0 < un B s (M B s (1 / 4) 1) := by rw [h, h', f1, k1]; norm_num
      have o3 : 0 < ov B s (M B s (3 / 4) 1) ∧ un B s (M B s (3 / 4) 1) < 0 := by rw [h, h', f3, k3]; norm_num
      refine Or.inr ⟨h0, h00, ?_, ?_⟩
      · rw [← t1, top_bot_mul s m1 o1.1.ne o1.2.ne', (W _ m1).2.1 o1.1, (W _ m1).2.2.1 o1.2]
      · rw [← t3, top_bot_mul s m3 o3.1.ne' o3.2.ne, (W _ m3).1 o3.1, (W _ m3).2.2.2 o3.2]

variable (c) in
/-- **The values of a cocycle on the regions are an admissible family.** -/
theorem adm : B.Adm fun s j => c.t .top .bot (P s j) where
  step s hs j hj hne := by
    have := P_step top_bot_const hs hj hne (σ := c.t .top .bot)
    exact this
  close j _ := P_close top_bot_const j
  pos s hs h := by
    obtain ⟨wi, wo, ui, uo, -, h1, h2, ⟨-, h3, h4⟩ | ⟨h0, -⟩⟩ := cross c ⟨s, hs⟩
    · simp only at h1 h2 h3 h4 ⊢
      rw [h1, h2, h3, h4]; group
    · exact absurd (by simp only; rw [h]; norm_num) h0
  neg s hs h := by
    obtain ⟨wi, wo, ui, uo, -, h1, h2, ⟨h0, -⟩ | ⟨-, -, h3, h4⟩⟩ := cross c ⟨s, hs⟩
    · simp only [h] at h0; norm_num at h0
    · simp only at h1 h2 h3 h4 ⊢
      rw [h1, h2, h3, h4]; group

/-- A subgroup that contains the colours at the beginning of the braid contains all colours. -/
theorem Adm.mem {S : ℕ → ℕ → K} (h : B.Adm S) {H : Subgroup K} (h0 : ∀ j ≤ B.n, S 0 j ∈ H) :
    ∀ s ≤ B.m, ∀ j ≤ B.n, S s j ∈ H := by
  intro s
  induction s with
  | zero => exact fun _ => h0
  | succ s ih =>
    intro hs j hj
    have hg := B.g_le s hs
    have ih := ih (by omega)
    by_cases e : j = B.g s + 1
    · subst e
      have a := ih (B.g s) (by omega)
      have b := H.inv_mem (ih (B.g s + 1) hj)
      have d := ih (B.g s + 2) hg
      rcases B.e_eq s with e | e
      · rw [h.pos s hs e]; exact H.mul_mem (H.mul_mem a b) d
      · rw [h.neg s hs e]; exact H.mul_mem (H.mul_mem d b) a
    · rw [h.step s hs j hj e]; exact ih j hj

variable (c) in
/-- **A subgroup with the values on the regions before the first crossing has all values.** -/
theorem cocycle_mem {H : Subgroup K} (h0 : ∀ j ≤ B.n, c.t .top .bot (P 0 j) ∈ H)
    (h1 : ∀ s : Fin B.m, c.t .bot (.mid s) (M B s (1 / 4) 0) = 1) : ∀ i j, ∀ q ∈ (cov B).V i j, c.t i j q ∈ H := by
  have hS := (adm c).mem h0
  have inv : ∀ i j, ∀ q ∈ (cov B).V i j, c.t j i q = (c.t i j q)⁻¹ := by
    intro i j q hq
    have := c.t_mul i j i q hq (V_symm hq) ⟨hq.1, hq.1, fun z hz => by
      rw [uIcc_self, mem_singleton_iff] at hz; rw [hz]; exact (cov B).free i q hq.1⟩
    rw [c.t_self i q hq.1] at this
    exact eq_inv_of_mul_eq_one_right this
  have hTB : ∀ q ∈ (cov B).V .top .bot, c.t .top .bot q ∈ H := by
    intro q hq
    obtain ⟨s, hs, j, hj, e⟩ := exists_P top_bot_const (V_top_bot.1 hq) (σ := c.t .top .bot)
    rw [e]; exact hS s hs j hj
  have hcr : ∀ s : Fin B.m, (∀ q ∈ (cov B).V .top (.mid s), c.t .top (.mid s) q ∈ H) ∧
      (∀ q ∈ (cov B).V (.mid s) .bot, c.t (.mid s) .bot q ∈ H) := by
    intro s
    obtain ⟨wi, wo, ui, uo, hW, e0, e2, e13⟩ := cross c s
    have hg := B.g_le s s.2
    have m0 := M_mem (B := B) s (ξ := 1 / 4) (by norm_num) (by norm_num) (i := 0) (by norm_num)
    have o0 : un B s (M B s (1 / 4) 0) < 0 := by
      rcases sgn_cases (B := B) s with ⟨-, h, h'⟩ | ⟨-, -, h, h'⟩ <;> rw [h'] <;> first | rw [f_M] | rw [k_M]
      all_goals norm_num
    have hui : ui = 1 := by
      have a := (hW _ m0).2.2.2 o0
      have b := inv _ _ _ (V_mid_bot.2 ⟨m0, o0.ne⟩)
      rw [h1 s] at b
      rw [← a]; exact inv_eq_one.1 b.symm
    subst hui
    have d0 := hS s s.2.le (B.g s) (by omega)
    have d1 := hS s s.2.le (B.g s + 1) (by omega)
    have d2 := hS s s.2.le (B.g s + 2) hg
    have d3 := hS (s + 1) s.2 (B.g s + 1) (by omega)
    simp only at d0 d1 d2 d3
    rw [e0, mul_one] at d0
    have hwo : wo ∈ H := by
      rcases e13 with ⟨-, e1, -⟩ | ⟨-, -, -, e3⟩
      · rw [e1, mul_one] at d1; exact d1
      · rw [e3, mul_one] at d3; exact d3
    have huo : uo ∈ H := by
      rw [e2] at d2
      exact (H.mul_mem_cancel_left hwo).1 d2
    constructor
    · intro q hq
      obtain ⟨hb, hne⟩ := V_top_mid.1 hq
      rcases lt_or_gt_of_ne hne with h | h
      · rw [(hW q hb).2.1 h]; exact d0
      · rw [(hW q hb).1 h]; exact hwo
    · intro q hq
      obtain ⟨hb, hne⟩ := V_mid_bot.1 hq
      rcases lt_or_gt_of_ne hne with h | h
      · rw [(hW q hb).2.2.2 h]; exact H.one_mem
      · rw [(hW q hb).2.2.1 h]; exact huo
  rintro (_ | _ | s) (_ | _ | s') q hq
  · rw [c.t_self _ _ hq.1]; exact H.one_mem
  · exact hTB q hq
  · exact (hcr s').1 q hq
  · rw [inv _ _ _ (V_symm hq)]; exact H.inv_mem (hTB q (V_symm hq))
  · rw [c.t_self _ _ hq.1]; exact H.one_mem
  · rw [inv _ _ _ (V_symm hq)]; exact H.inv_mem ((hcr s').2 q (V_symm hq))
  · rw [inv _ _ _ (V_symm hq)]; exact H.inv_mem ((hcr s).1 q (V_symm hq))
  · exact (hcr s).2 q hq
  · obtain rfl := V_mid_mid hq
    rw [c.t_self _ _ hq.1]; exact H.one_mem

end Shape
end BraidKnotOctonion.ClosedBraidPlane
