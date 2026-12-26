/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.LinkDiagram.PathCrossings
import BraidKnotOctonion.Topology.PL.LinkDiagram.Lift

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Smoothing a crossing does not change the rotation number

For a state of a shadow with the successor map `P`, and a vertex `v₀`, the sum `turn P` over the edges is the right side of
Whitney's formula (`MathlibExt.LinkDiagram.sum_cr_path`): twice the index of `v₀` less the rotation number.
`Shadow.turn_insert`: it is the same number after a crossing has been smoothed. So it depends on the shadow and on
`v₀` only (`Shadow.turn_eq`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set Equiv MathlibExt.LinkDiagram

namespace Shadow

variable {V X : Type*} [Fintype V] [DecidableEq V] [Fintype X] [DecidableEq X] (D : Shadow V X)

/-- **The right side of Whitney's formula.** -/
noncomputable def turn (v₀ : V) (P : Perm V) : ℤ :=
  ∑ v, (up (D.r v) (D.r (P v)) (D.r v₀) - dn (D.r v) (D.r (P v)) (D.r v₀)) +
    ∑ v, (dn (D.r v) (D.r (P v)) (D.r (P (P v))) - up (D.r (P v)) (D.r (P (P v))) (D.r v))

variable {D} {A : Finset X}

/-- A vertex in the hull of a crossing is one of its four ends. -/
lemma mem_hull {x : X} {u : V} (h : D.r u ∈ D.hull x) :
    u = D.a x ∨ u = D.σ (D.a x) ∨ u = D.c x ∨ u = D.σ (D.c x) := by
  by_cases h1 : u = D.a x
  · exact Or.inl h1
  by_cases h2 : u = D.c x
  · exact Or.inr (Or.inr (Or.inl h2))
  rcases D.clean x u h1 h2 _ h (left_mem_segment ℝ _ _) with h | h | h | h
  exacts [Or.inl (D.r_injective h), Or.inr (Or.inl (D.r_injective h)), Or.inr (Or.inr (Or.inl (D.r_injective h))),
    Or.inr (Or.inr (Or.inr (D.r_injective h)))]

/-- No edge outside of the crossing joins two of the ends. -/
lemma no_chord {x : X} {u : V} (h1 : u ≠ D.a x) (h2 : u ≠ D.c x) (hu : D.r u ∈ D.hull x) : D.r (D.σ u) ∉ D.hull x := by
  intro hv
  set z := (2⁻¹ : ℝ) • D.r u + (2⁻¹ : ℝ) • D.r (D.σ u) with hz
  have hzs : z ∈ segment ℝ (D.r u) (D.r (D.σ u)) := ⟨2⁻¹, 2⁻¹, by norm_num, by norm_num, by norm_num, rfl⟩
  have key : ∀ w, z ≠ D.r w := by
    intro w e
    have hn := D.ne u
    rcases D.vertex_mem (u := w) (w := u) (e ▸ hzs) with rfl | rfl
    · refine hn (smul_right_injective _ (by norm_num : (2⁻¹ : ℝ) ≠ 0) ?_)
      simp only
      rw [eq_comm, ← sub_eq_zero] at e ⊢; rw [← neg_eq_zero, ← e, hz]; module
    · refine hn (smul_right_injective _ (by norm_num : (2⁻¹ : ℝ) ≠ 0) ?_)
      simp only
      rw [← sub_eq_zero] at e ⊢; rw [← e, hz]; module
  rcases D.clean x u h1 h2 z (D.seg_hull hu hv hzs) hzs with h | h | h | h <;> exact key _ h

/-- The successor of a second end does not lie in the hull. -/
lemma succ_b_not_mem (x : X) : D.r (D.σ (D.σ (D.a x))) ∉ D.hull x :=
  no_chord (fun e => a_ne_b x x e.symm) (fun e => c_ne_b x x e.symm) (D.b_mem x)

lemma succ_d_not_mem (x : X) : D.r (D.σ (D.σ (D.c x))) ∉ D.hull x :=
  no_chord (fun e => a_ne_d x x e.symm) (fun e => c_ne_d x x e.symm) (D.d_mem x)

lemma pred_a_not_mem (x : X) : D.r (D.σ.symm (D.a x)) ∉ D.hull x := fun h =>
  no_chord (u := D.σ.symm (D.a x)) (fun e => a_ne_b x x ((D.σ.symm_apply_eq).1 e))
    (fun e => a_ne_d x x ((D.σ.symm_apply_eq).1 e)) h (by rw [apply_symm_apply]; exact D.a_mem x)

lemma pred_c_not_mem (x : X) : D.r (D.σ.symm (D.c x)) ∉ D.hull x := fun h =>
  no_chord (u := D.σ.symm (D.c x)) (fun e => c_ne_b x x ((D.σ.symm_apply_eq).1 e))
    (fun e => c_ne_d x x ((D.σ.symm_apply_eq).1 e)) h (by rw [apply_symm_apply]; exact D.c_mem x)

/-- The edges of a state at second ends of strands. -/
lemma next_b (x : X) : D.next A (D.σ (D.a x)) = D.σ (D.σ (D.a x)) :=
  next_other fun y => ⟨fun e => a_ne_b y x e.symm, fun e => c_ne_b y x e.symm⟩

lemma next_d (x : X) : D.next A (D.σ (D.c x)) = D.σ (D.σ (D.c x)) :=
  next_other fun y => ⟨fun e => a_ne_d y x e.symm, fun e => c_ne_d y x e.symm⟩

lemma next_eq_a {x : X} {v : V} (h : D.next A v = D.a x) : v = D.σ.symm (D.a x) := by
  rcases D.next_cases A v with ⟨e, -⟩ | ⟨y, -, ⟨-, e⟩ | ⟨-, e⟩⟩
  · rw [eq_symm_apply, ← e, h]
  · exact absurd (h.symm.trans e) (a_ne_d x y)
  · exact absurd (h.symm.trans e) (a_ne_b x y)

lemma next_eq_c {x : X} {v : V} (h : D.next A v = D.c x) : v = D.σ.symm (D.c x) := by
  rcases D.next_cases A v with ⟨e, -⟩ | ⟨y, -, ⟨-, e⟩ | ⟨-, e⟩⟩
  · rw [eq_symm_apply, ← e, h]
  · exact absurd (h.symm.trans e) (c_ne_d x y)
  · exact absurd (h.symm.trans e) (c_ne_b x y)

lemma next_pred_a (x : X) : D.next A (D.σ.symm (D.a x)) = D.a x := by
  obtain ⟨v, hv⟩ := (D.next A).surjective (D.a x)
  rw [← next_eq_a hv, hv]

lemma next_pred_c (x : X) : D.next A (D.σ.symm (D.c x)) = D.c x := by
  obtain ⟨v, hv⟩ := (D.next A).surjective (D.c x)
  rw [← next_eq_c hv, hv]

/-- The two states differ at the two strands only. -/
lemma next_insert_of_ne {x : X} (hx : x ∉ A) {v : V} (h1 : v ≠ D.a x) (h2 : v ≠ D.c x) :
    D.next (insert x A) v = D.next A v := by
  rw [D.smoothing.smooth A x hx, Perm.mul_apply, swap_apply_of_ne_of_ne h1 h2]

/-! ## The edges near a crossing -/

lemma cr_eq_zero {p q a b : ℝ × ℝ} (h : ∀ z ∈ segment ℝ p q, z ∉ segment ℝ a b) : cr p q a b = 0 :=
  cr_of_not_meet fun hm => by obtain ⟨z, h1, h2⟩ := meet_imp hm; exact h z h1 h2

lemma not_inTriangle {x : X} {a b c p : ℝ × ℝ} (ha : a ∈ D.hull x) (hb : b ∈ D.hull x) (hc : c ∈ D.hull x)
    (hp : p ∉ D.hull x) : ¬ InTriangle a b c p := by
  rintro ⟨s, t, u, hs, ht, hu, h, e⟩
  refine hp ?_
  have hc' : Convex ℝ (D.hull x) := convex_convexHull ℝ _
  have : p = (s / (s + t + u)) • a + (t / (s + t + u)) • b + (u / (s + t + u)) • c := by
    have h' : p = (s + t + u)⁻¹ • ((s + t + u) • p) := by rw [smul_smul, inv_mul_cancel₀ h.ne', one_smul]
    rw [h', e, smul_add, smul_add, smul_smul, smul_smul, smul_smul]
    simp only [div_eq_inv_mul]
  rw [this]
  refine hc'.sum_mem (t := (Finset.univ : Finset (Fin 3))) (w := ![s / (s + t + u), t / (s + t + u), u / (s + t + u)])
    (z := ![a, b, c]) ?_ ?_ ?_ |> fun h => by simpa [Fin.sum_univ_three] using h
  · intro i _; fin_cases i <;> simp <;> positivity
  · simp only [Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
      Matrix.tail_cons]
    rw [← add_div, ← add_div, div_self h.ne']
  · intro i _; fin_cases i <;> simpa

/-- An edge that ends or starts at the crossing meets a segment in the hull in an end only. -/
lemma cr_strand {x : X} {u v w : V} (h1 : u ≠ D.a x) (h2 : u ≠ D.c x)
    (hv : D.r v ∈ D.hull x) (hw : D.r w ∈ D.hull x)
    (hn : ∀ e, u = e ∨ D.σ u = e → D.r e ∉ segment ℝ (D.r v) (D.r w)) :
    ∀ z ∈ segment ℝ (D.r u) (D.r (D.σ u)), z ∉ segment ℝ (D.r v) (D.r w) := by
  intro z hz hz'
  have key : ∀ e, z = D.r e → False := fun e he => hn e (D.vertex_mem (he ▸ hz)) (he ▸ hz')
  rcases D.clean x u h1 h2 z (D.seg_hull hv hw hz') hz with h | h | h | h <;> exact key _ h

lemma sum_sub_of_eq_off (S : Finset V) (F G : V → ℤ) (h : ∀ v ∉ S, F v = G v) :
    ∑ v, F v - ∑ v, G v = ∑ v ∈ S, (F v - G v) := by
  rw [← Finset.sum_sub_distrib]
  exact (Finset.sum_subset (Finset.subset_univ S) fun v _ hv => by rw [h v hv, sub_self]).symm

lemma sum_four {a b c d : V} (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d) (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d)
    (F : V → ℤ) : ∑ v ∈ ({a, b, c, d} : Finset V), F v = F a + F b + F c + F d := by
  rw [Finset.sum_insert (by simp [hab, hac, had]), Finset.sum_insert (by simp [hbc, hbd]), Finset.sum_pair hcd]; ring

lemma turn_def (v₀ : V) (P : Perm V) : D.turn v₀ P =
    ∑ v, (up (D.r v) (D.r (P v)) (D.r v₀) - dn (D.r v) (D.r (P v)) (D.r v₀)) +
      (∑ v, dn (D.r v) (D.r (P v)) (D.r (P (P v))) - ∑ v, up (D.r v) (D.r (P v)) (D.r (P.symm v))) := by
  unfold turn
  rw [Finset.sum_sub_distrib (f := fun v => dn _ _ _),
    ← Equiv.sum_comp P (fun v => up (D.r v) (D.r (P v)) (D.r (P.symm v)))]
  simp only [symm_apply_apply]

/-- **Smoothing one more crossing does not change the number.** -/
theorem turn_insert {x : X} (hx : x ∉ A) {v₀ : V} (h₀ : D.r v₀ ∉ D.hull x) :
    D.turn v₀ (D.next (insert x A)) = D.turn v₀ (D.next A) := by
  have hc := D.cross x
  have hx' := Finset.mem_insert_self x A
  have ha := D.a_mem x
  have hb := D.b_mem x
  have hcm := D.c_mem x
  have hd := D.d_mem x
  have nab := a_ne_b (D := D) x x
  have nad := a_ne_d (D := D) x x
  have ncb := c_ne_b (D := D) x x
  have ncd := c_ne_d (D := D) x x
  have nac := D.ac_ne x
  have nbd : D.σ (D.a x) ≠ D.σ (D.c x) := fun e => nac (D.σ.injective e)
  have hp := pred_a_not_mem (D := D) x
  have hr := pred_c_not_mem (D := D) x
  have hq := succ_b_not_mem (D := D) x
  have hs := succ_d_not_mem (D := D) x
  have hpa : D.σ.symm (D.a x) ≠ D.a x := fun e => hp (by rw [e]; exact ha)
  have hpc : D.σ.symm (D.a x) ≠ D.c x := fun e => hp (by rw [e]; exact hcm)
  have hra : D.σ.symm (D.c x) ≠ D.a x := fun e => hr (by rw [e]; exact ha)
  have hrc : D.σ.symm (D.c x) ≠ D.c x := fun e => hr (by rw [e]; exact hcm)
  have hpr : D.σ.symm (D.a x) ≠ D.σ.symm (D.c x) := fun e => nac (D.σ.symm.injective e)
  -- the segments
  have s1 : D.r (D.a x) ∉ segment ℝ (D.r (D.σ (D.a x))) (D.r (D.σ (D.c x))) := fun h =>
    absurd hc.ha (not_lt.2 (side_nonpos hc.hb.le (side_self_right _ _).le h))
  have s2 : D.r (D.c x) ∉ segment ℝ (D.r (D.σ (D.a x))) (D.r (D.σ (D.c x))) := fun h =>
    absurd hc.hc (not_lt.2 (side_nonneg (side_self_right _ _).ge hc.hd.le h))
  have s3 : D.r (D.σ (D.a x)) ∉ segment ℝ (D.r (D.a x)) (D.r (D.c x)) := fun h =>
    absurd hc.hb (not_lt.2 (side_nonneg hc.ha.le (side_self_left _ _).ge h))
  have s4 : D.r (D.σ (D.c x)) ∉ segment ℝ (D.r (D.a x)) (D.r (D.c x)) := fun h =>
    absurd hc.hd (not_lt.2 (side_nonpos (side_self_left _ _).le hc.hc.le h))
  have c1 := cr_eq_zero (cr_strand (D := D) (x := x) hpa hpc hb hd (by
    rintro e (rfl | h)
    · exact fun h => hp (D.seg_hull hb hd h)
    · rw [apply_symm_apply] at h; rwa [← h]))
  have c2 := cr_eq_zero (cr_strand (D := D) (x := x) hra hrc hb hd (by
    rintro e (rfl | h)
    · exact fun h => hr (D.seg_hull hb hd h)
    · rw [apply_symm_apply] at h; rwa [← h]))
  have c3 := cr_eq_zero fun z h1 h2 => cr_strand (D := D) (x := x) nab.symm ncb.symm ha hcm (by
    rintro e (rfl | rfl)
    · exact s3
    · exact fun h => hq (D.seg_hull ha hcm h)) z h2 h1
  have c4 := cr_eq_zero fun z h1 h2 => cr_strand (D := D) (x := x) nad.symm ncd.symm ha hcm (by
    rintro e (rfl | rfl)
    · exact s4
    · exact fun h => hs (D.seg_hull ha hcm h)) z h2 h1
  have c5 : cr (D.r (D.a x)) (D.r (D.c x)) (D.r (D.σ (D.a x))) (D.r (D.σ (D.c x))) = 0 := by
    refine cr_eq_zero fun z h1 h2 => ?_
    have k1 := side_nonpos (side_self_left (D.r (D.a x)) (D.r (D.σ (D.a x)))).le hc.hc.le h1
    have k2 := side_nonneg (side_self_right (D.r (D.a x)) (D.r (D.σ (D.a x)))).ge hc.hd.le h2
    have k := le_antisymm k1 k2
    have e1 := eq_of_side_zero hc.hc.ne (side_self_left _ _) (segment_symm ℝ (D.r (D.a x)) _ ▸ h1) k
    have e2 := eq_of_side_zero hc.hd.ne' (side_self_right _ _) (segment_symm ℝ (D.r (D.σ (D.a x))) _ ▸ h2) k
    exact nab (D.r_injective (e1.symm.trans e2))
  rw [apply_symm_apply] at c1 c2
  unfold cr at c1 c2 c3 c4 c5
  -- the triangles
  have t1 := up_triangle (not_inTriangle ha hb hd h₀)
  have t2 := up_triangle (not_inTriangle hcm hd hb h₀)
  have t3 := dn_triangle (not_inTriangle ha hb hd h₀)
  have t4 := dn_triangle (not_inTriangle hcm hd hb h₀)
  have t5 := up_triangle (not_inTriangle ha hb hd hp)
  have t6 := up_triangle (not_inTriangle hcm hd hb hr)
  have t7 := dn_triangle (not_inTriangle ha hb hcm hq)
  have t8 := dn_triangle (not_inTriangle hcm hd ha hs)
  simp only [up_swap (D.r (D.a x)) (D.r (D.σ (D.c x))), dn_swap (D.r (D.a x)) (D.r (D.σ (D.c x))),
    up_swap (D.r (D.σ (D.a x))) (D.r (D.σ (D.c x))), dn_swap (D.r (D.σ (D.a x))) (D.r (D.σ (D.c x))),
    up_swap (D.r (D.c x)) (D.r (D.σ (D.a x))), dn_swap (D.r (D.c x)) (D.r (D.σ (D.a x))),
    dn_swap (D.r (D.a x)) (D.r (D.c x))] at t1 t2 t3 t4 t5 t6 t7 t8
  -- the sums
  have pa := next_a (D := D) hx'
  have pc := next_c (D := D) hx'
  have pa' := next_a' (D := D) hx
  have pc' := next_c' (D := D) hx
  have hb1 := next_b (D := D) (A := insert x A) x
  have hb2 := next_b (D := D) (A := A) x
  have hd1 := next_d (D := D) (A := insert x A) x
  have hd2 := next_d (D := D) (A := A) x
  have hp1 := next_pred_a (D := D) (A := insert x A) x
  have hp2 := next_pred_a (D := D) (A := A) x
  have hr1 := next_pred_c (D := D) (A := insert x A) x
  have hr2 := next_pred_c (D := D) (A := A) x
  have e1 := sum_sub_of_eq_off (V := V) ({D.a x, D.c x} : Finset V)
    (fun v => up (D.r v) (D.r (D.next (insert x A) v)) (D.r v₀) - dn (D.r v) (D.r (D.next (insert x A) v)) (D.r v₀))
    (fun v => up (D.r v) (D.r (D.next A v)) (D.r v₀) - dn (D.r v) (D.r (D.next A v)) (D.r v₀)) (fun v hv => by
      simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hv
      simp only [next_insert_of_ne hx hv.1 hv.2])
  have e2 := sum_sub_of_eq_off (V := V) ({D.σ.symm (D.a x), D.σ.symm (D.c x), D.a x, D.c x} : Finset V)
    (fun v => dn (D.r v) (D.r (D.next (insert x A) v)) (D.r (D.next (insert x A) (D.next (insert x A) v))))
    (fun v => dn (D.r v) (D.r (D.next A v)) (D.r (D.next A (D.next A v)))) (fun v hv => by
      simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hv
      simp only [next_insert_of_ne hx hv.2.2.1 hv.2.2.2]
      rw [next_insert_of_ne hx (fun e => hv.1 (next_eq_a e)) (fun e => hv.2.1 (next_eq_c e))])
  have e3 := sum_sub_of_eq_off (V := V) ({D.a x, D.c x, D.σ (D.a x), D.σ (D.c x)} : Finset V)
    (fun v => up (D.r v) (D.r (D.next (insert x A) v)) (D.r ((D.next (insert x A)).symm v)))
    (fun v => up (D.r v) (D.r (D.next A v)) (D.r ((D.next A).symm v))) (fun v hv => by
      simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hv
      simp only [next_insert_of_ne hx hv.1 hv.2.1]
      have : (D.next (insert x A)).symm v = (D.next A).symm v := by
        rw [symm_apply_eq, next_insert_of_ne hx, apply_symm_apply]
        · intro e; rw [symm_apply_eq, pa'] at e; exact hv.2.2.2 e
        · intro e; rw [symm_apply_eq, pc'] at e; exact hv.2.2.1 e
      rw [this])
  rw [Finset.sum_pair nac] at e1
  rw [sum_four hpr hpa hpc hra hrc nac] at e2
  rw [sum_four nac nab nad ncb ncd nbd] at e3
  have y1 : (D.next (insert x A)).symm (D.a x) = D.σ.symm (D.a x) := by rw [symm_apply_eq, hp1]
  have y2 : (D.next (insert x A)).symm (D.c x) = D.σ.symm (D.c x) := by rw [symm_apply_eq, hr1]
  have y3 : (D.next (insert x A)).symm (D.σ (D.a x)) = D.a x := by rw [symm_apply_eq, pa]
  have y4 : (D.next (insert x A)).symm (D.σ (D.c x)) = D.c x := by rw [symm_apply_eq, pc]
  have y1' : (D.next A).symm (D.a x) = D.σ.symm (D.a x) := by rw [symm_apply_eq, hp2]
  have y2' : (D.next A).symm (D.c x) = D.σ.symm (D.c x) := by rw [symm_apply_eq, hr2]
  have y3' : (D.next A).symm (D.σ (D.a x)) = D.c x := by rw [symm_apply_eq, pc']
  have y4' : (D.next A).symm (D.σ (D.c x)) = D.a x := by rw [symm_apply_eq, pa']
  simp only [pa, pc, pa', pc', hb1, hb2, hd1, hd2, hp1, hp2, hr1, hr2, y1, y2, y3, y4, y1', y2', y3', y4'] at e1 e2 e3
  rw [turn_def, turn_def]
  linarith

/-- **All states of a shadow have the same number.** -/
theorem turn_eq {v₀ : V} (h₀ : ∀ x, D.r v₀ ∉ D.hull x) (A : Finset X) :
    D.turn v₀ (D.next A) = D.turn v₀ (D.next ∅) := by
  induction A using Finset.induction_on with
  | empty => rfl
  | insert x A hx ih => rw [turn_insert hx (h₀ x), ih]

end Shadow

end QOU.MathlibExt.PL
