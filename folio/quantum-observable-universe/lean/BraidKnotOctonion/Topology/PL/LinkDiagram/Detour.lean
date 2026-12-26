/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.LinkDiagram.Lift

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# A strand that dips below the other one at a crossing

At a crossing `x` of a shadow the strand from `a x` to `σ (a x)` is replaced by two edges, through a point straight
below the crossing point. If this point is lower than the other strand, the edges form a link, whatever the
heights of the two ends of the strand are (`Shadow.edgeSystem_detour`). Its type is that of the link
in which this strand is the lower one (`Shadow.exists_detour`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set Equiv MathlibExt.LinkDiagram

namespace PlaneCrosses

variable {a b c d q z : ℝ × ℝ}

/-- The two strands have a common inner point. -/
lemma exists_point (h : PlaneCrosses a b c d) : ∃ μ κ : ℝ, 0 < μ ∧ μ < 1 ∧ 0 < κ ∧ κ < 1 ∧
    a + μ • (b - a) = c + κ • (d - c) := by
  have hs := side_sum a b c d
  have h1 := h.ha
  have h2 := h.hb
  have h3 := h.hc
  have h4 := h.hd
  have e := side_weights a b c d
  generalize side c d a = A at *
  generalize side c d b = B at *
  generalize side a b c = C at *
  generalize side a b d = G at *
  have hW : 0 < A - B := by linarith
  refine ⟨A / (A - B), -C / (A - B), div_pos h1 hW, (div_lt_one hW).2 (by linarith), div_pos (by linarith) hW,
    (div_lt_one hW).2 (by linarith), ?_⟩
  have e' : (A - B) • (a + (A / (A - B)) • (b - a)) = (A - B) • (c + (-C / (A - B)) • (d - c)) := by
    rw [smul_add, smul_add, smul_smul, smul_smul, mul_div_cancel₀ _ hW.ne', mul_div_cancel₀ _ hW.ne']
    have hG : G = A - B + C := by linarith
    rw [hG] at e
    have := congrArg Neg.neg e
    calc (A - B) • a + A • (b - a) = -(B • a + -A • b) := by module
      _ = -(-(A - B + C) • c + C • d) := this
      _ = _ := by module
  exact smul_right_injective _ hW.ne' e'

/-- The common point of the strands is unique. -/
lemma eq_of_mem (h : PlaneCrosses a b c d) (hq : q ∈ segment ℝ a b) (hq' : side c d q = 0) (hz : z ∈ segment ℝ a b)
    (hz' : side c d z = 0) : z = q := by
  obtain ⟨s, t, _, _, hst, rfl⟩ := hq
  obtain ⟨s', t', _, _, hst', rfl⟩ := hz
  rw [side_add_smul _ _ _ _ hst] at hq'
  rw [side_add_smul _ _ _ _ hst'] at hz'
  obtain rfl : s = 1 - t := by linarith
  obtain rfl : s' = 1 - t' := by linarith
  have e : (t - t') * (side c d b - side c d a) = 0 := by linear_combination hq' - hz'
  have := (mul_eq_zero.1 e).resolve_right (by linarith [h.ha, h.hb])
  rw [sub_eq_zero.1 this]

end PlaneCrosses

namespace Shadow

variable {V X : Type*} [Fintype V] [DecidableEq V] [Fintype X] [DecidableEq X] (D : Shadow V X)

/-- The first ends of the edges; `none` stands for the edge that starts at the new point `m`. -/
def detS (k : V → ℝ) (m : Fin 3 → ℝ) : Option V → Fin 3 → ℝ
  | none => m
  | some v => D.lift k v

/-- The second ends of the edges. -/
def detT (A : Finset X) (x : X) (k : V → ℝ) (m : Fin 3 → ℝ) : Option V → Fin 3 → ℝ
  | none => D.lift k (D.σ (D.a x))
  | some v => if v = D.a x then m else D.lift k (D.next A v)

variable {D} {A : Finset X} {ε : X → Bool} {k : V → ℝ} {x : X} {q : ℝ × ℝ} {l : ℝ}

/-- **The detour forms a link.** -/
theorem edgeSystem_detour (hx : x ∈ A) (hk : D.Fits (A.erase x) ε k)
    (hq : q ∈ segment ℝ (D.r (D.a x)) (D.r (D.σ (D.a x)))) (hq' : side (D.r (D.c x)) (D.r (D.σ (D.c x))) q = 0)
    (hc : l < k (D.c x)) (hd : l < k (D.σ (D.c x))) :
    EdgeSystem ℝ (D.detS k (above q l)) (D.detT A x k (above q l)) := by
  have hX := D.cross x
  have hna := next_a (D := D) hx
  have hnc := next_c (D := D) hx
  have qa : D.r (D.a x) ≠ q := fun e => hX.ha.ne' (e ▸ hq')
  have qb : q ≠ D.r (D.σ (D.a x)) := fun e => hX.hb.ne (e ▸ hq')
  have hsub1 : segment ℝ (D.r (D.a x)) q ⊆ segment ℝ (D.r (D.a x)) (D.r (D.σ (D.a x))) :=
    (convex_segment _ _).segment_subset (left_mem_segment ℝ _ _) hq
  have hsub2 : segment ℝ q (D.r (D.σ (D.a x))) ⊆ segment ℝ (D.r (D.a x)) (D.r (D.σ (D.a x))) :=
    (convex_segment _ _).segment_subset hq (right_mem_segment ℝ _ _)
  -- the detour and the other strand
  have low1 : ∀ z, z ∈ segment ℝ (D.lift k (D.a x)) (above q l) →
      z ∈ segment ℝ (D.lift k (D.c x)) (D.lift k (D.σ (D.c x))) → False := by
    intro z h1 h2
    have e := hX.eq_of_mem hq hq' (hsub1 (pr_mem_segment h1)) (side_of_mem (pr_mem_segment h2))
    have e' := eq_of_pr_eq_of_mem_segment (p := D.lift k (D.a x)) (q := above q l) qa h1
      (right_mem_segment ℝ _ _) e
    have := height_gt h2 (m := l) hc hd
    rw [e'] at this; exact lt_irrefl _ this
  have low2 : ∀ z, z ∈ segment ℝ (above q l) (D.lift k (D.σ (D.a x))) →
      z ∈ segment ℝ (D.lift k (D.c x)) (D.lift k (D.σ (D.c x))) → False := by
    intro z h1 h2
    have e := hX.eq_of_mem hq hq' (hsub2 (pr_mem_segment h1)) (side_of_mem (pr_mem_segment h2))
    have e' := eq_of_pr_eq_of_mem_segment (p := above q l) (q := D.lift k (D.σ (D.a x))) qb h1
      (left_mem_segment ℝ _ _) e
    have := height_gt h2 (m := l) hc hd
    rw [e'] at this; exact lt_irrefl _ this
  -- the two edges of the detour
  have m12 : ∀ z, z ∈ segment ℝ (D.lift k (D.a x)) (above q l) →
      z ∈ segment ℝ (above q l) (D.lift k (D.σ (D.a x))) → z = above q l := by
    intro z h1 h2
    have k1 := side_nonneg hX.ha.le hq'.ge (pr_mem_segment h1)
    have k2 := side_nonpos hq'.le hX.hb.le (pr_mem_segment h2)
    have e := hX.eq_of_mem hq hq' (hsub1 (pr_mem_segment h1)) (le_antisymm k2 k1)
    exact eq_of_pr_eq_of_mem_segment (p := D.lift k (D.a x)) (q := above q l) qa h1 (right_mem_segment ℝ _ _) e
  -- the detour and the other edges
  have planar : ∀ w, w ≠ D.a x → w ≠ D.c x → ∀ p ∈ segment ℝ (D.r (D.a x)) (D.r (D.σ (D.a x))),
      p ∈ D.edge A w → (w = D.σ (D.a x) ∧ p = D.r w) ∨ (D.a x = D.next A w ∧ p = D.r (D.a x)) := by
    intro w h1 h2 p hp hp'
    have := meet_next (D := D) (A := A) (v := D.a x) (w := w) h1.symm
      (fun y _ => ⟨fun e => h2 (D.a_injective e.1 ▸ e.2), fun e => D.ac_ne' _ _ e.1⟩)
      (by unfold edge; rw [hna]; exact hp) hp'
    rwa [hna] at this
  have m1 : ∀ w, w ≠ D.a x → ∀ z, z ∈ segment ℝ (D.lift k (D.a x)) (above q l) →
      z ∈ segment ℝ (D.lift k w) (D.lift k (D.next A w)) → z = D.lift k (D.a x) ∧ z = D.lift k (D.next A w) := by
    intro w hw z h1 h2
    by_cases hwc : w = D.c x
    · subst hwc; rw [hnc] at h2; exact (low1 z h1 h2).elim
    rcases planar w hw hwc _ (hsub1 (pr_mem_segment h1)) (pr_mem_segment h2) with ⟨rfl, e⟩ | ⟨e, e'⟩
    · have k1 := side_nonneg hX.ha.le hq'.ge (pr_mem_segment h1)
      rw [e] at k1; exact absurd hX.hb (not_lt.2 k1)
    · have := eq_of_pr_eq_of_mem_segment (p := D.lift k (D.a x)) (q := above q l) qa h1 (left_mem_segment ℝ _ _) e'
      exact ⟨this, by rw [← e]; exact this⟩
  have m2 : ∀ w, w ≠ D.a x → ∀ z, z ∈ segment ℝ (above q l) (D.lift k (D.σ (D.a x))) →
      z ∈ segment ℝ (D.lift k w) (D.lift k (D.next A w)) → z = D.lift k (D.σ (D.a x)) ∧ z = D.lift k w := by
    intro w hw z h1 h2
    by_cases hwc : w = D.c x
    · subst hwc; rw [hnc] at h2; exact (low2 z h1 h2).elim
    rcases planar w hw hwc _ (hsub2 (pr_mem_segment h1)) (pr_mem_segment h2) with ⟨rfl, e⟩ | ⟨-, e⟩
    · have := eq_of_pr_eq_of_mem_segment (p := above q l) (q := D.lift k (D.σ (D.a x))) qb h1
        (right_mem_segment ℝ _ _) e
      exact ⟨this, this⟩
    · have k1 := side_nonpos hq'.le hX.hb.le (pr_mem_segment h1)
      rw [e] at k1; exact absurd hX.ha (not_lt.2 k1)
  refine EdgeSystem.of_closed ?_ ?_ ?_ ?_
  · rintro (_ | v)
    · exact fun e => qb (congrArg pr e)
    · by_cases hv : v = D.a x
      · subst hv; simp only [detS, detT, if_true]; exact fun e => qa (congrArg pr e)
      · simp only [detS, detT, if_neg hv]; exact fun e => edge_ne (D := D) (A := A) v (congrArg pr e)
  · rintro (_ | v) (_ | w) hvw z h1 h2
    · exact absurd rfl hvw
    · by_cases hw : w = D.a x
      · subst hw; simp only [detS, detT, if_true] at h1 h2 ⊢
        have := m12 z h2 h1; exact Or.inr ⟨this, this⟩
      · simp only [detS, detT, if_neg hw] at h1 h2 ⊢
        exact Or.inl (m2 w hw z h1 h2)
    · by_cases hv : v = D.a x
      · subst hv; simp only [detS, detT, if_true] at h1 h2 ⊢
        have := m12 z h1 h2; exact Or.inl ⟨this, this⟩
      · simp only [detS, detT, if_neg hv] at h1 h2 ⊢
        exact Or.inr (m2 v hv z h2 h1).symm
    · have hvw : v ≠ w := fun e => hvw (congrArg some e)
      by_cases hv : v = D.a x
      · subst hv
        simp only [detS, detT, if_true, if_neg hvw.symm] at h1 h2 ⊢
        exact Or.inr (m1 w hvw.symm z h1 h2)
      by_cases hw : w = D.a x
      · subst hw
        simp only [detS, detT, if_true, if_neg hvw] at h1 h2 ⊢
        exact Or.inl (m1 v hvw z h2 h1).symm
      simp only [detS, detT, if_neg hv, if_neg hw] at h1 h2 ⊢
      have := lift_meet (D := D) (A := A) hvw (fun y hy => ⟨?_, ?_⟩) h1 h2
      · rcases this with ⟨e, e'⟩ | ⟨e, e'⟩
        · exact Or.inl ⟨by rw [← e]; exact e', e'⟩
        · exact Or.inr ⟨e', by rw [← e]; exact e'⟩
      · rintro ⟨rfl, rfl⟩
        have hy' : y ∈ A.erase x := Finset.mem_erase.2 ⟨fun e => hv (by rw [e]), hy⟩
        rw [next_a hy] at h1; rw [next_c hy] at h2; exact hk.not_meet hy' h1 h2
      · rintro ⟨rfl, rfl⟩
        have hy' : y ∈ A.erase x := Finset.mem_erase.2 ⟨fun e => hw (by rw [e]), hy⟩
        rw [next_c hy] at h1; rw [next_a hy] at h2; exact hk.not_meet hy' h2 h1
  · rintro (_ | v)
    · exact ⟨some (D.σ (D.a x)), rfl⟩
    · by_cases hv : v = D.a x
      · exact ⟨none, by subst hv; simp only [detS, detT, if_true]⟩
      · exact ⟨some (D.next A v), by simp only [detS, detT, if_neg hv]⟩
  · rintro (_ | v)
    · exact ⟨some (D.a x), by simp only [detS, detT, if_true]⟩
    · by_cases hv : v = D.σ (D.a x)
      · exact ⟨none, by subst hv; rfl⟩
      · have hu : (D.next A).symm v ≠ D.a x := fun e => hv (by rw [← hna, ← e, apply_symm_apply])
        exact ⟨some ((D.next A).symm v), by simp only [detS, detT, if_neg hu, apply_symm_apply]⟩

/-- The edges of a detour of a link that has the point `m` on its strand. -/
lemma edgeSet_detour (m : Fin 3 → ℝ) (hna : D.next A (D.a x) = D.σ (D.a x)) :
    (edgeSet (D.lift k) (fun v => D.lift k (D.next A v)) \ {(D.lift k (D.a x), D.lift k (D.σ (D.a x)))}) ∪
      {(D.lift k (D.a x), m), (m, D.lift k (D.σ (D.a x)))} = edgeSet (D.detS k m) (D.detT A x k m) := by
  have inj : ∀ {u v}, D.lift k u = D.lift k v → u = v := fun e => D.r_injective (congrArg pr e)
  ext e
  constructor
  · rintro (⟨⟨v, rfl⟩, h⟩ | rfl | rfl)
    · have hv : v ≠ D.a x := by rintro rfl; exact h (by simp only [hna]; rfl)
      exact ⟨some v, by simp only [detS, detT, if_neg hv]⟩
    · exact ⟨some (D.a x), by simp only [detS, detT, if_true]⟩
    · exact ⟨none, rfl⟩
  · rintro ⟨_ | v, rfl⟩
    · exact Or.inr (Or.inr rfl)
    · by_cases hv : v = D.a x
      · subst hv; exact Or.inr (Or.inl (by simp only [detS, detT, if_true]))
      · refine Or.inl ⟨⟨v, by simp only [detS, detT, if_neg hv]⟩, fun h => ?_⟩
        exact hv (inj (congrArg Prod.fst h))

/-- **The link with the detour** has the type of the link in which the strand from `a x` is the lower one. -/
theorem exists_detour (hx : x ∈ A) (hk : D.Fits (A.erase x) ε k)
    (hq : q ∈ openSegment ℝ (D.r (D.a x)) (D.r (D.σ (D.a x))))
    (hq' : side (D.r (D.c x)) (D.r (D.σ (D.c x))) q = 0) (hc : l < k (D.c x)) (hd : l < k (D.σ (D.c x))) :
    ∃ N K : PolygonalLink ℝ (Fin 3 → ℝ), N.dedges = edgeSet (D.detS k (above q l)) (D.detT A x k (above q l)) ∧
      ∃ h, D.Fits A (Function.update ε x false) h ∧ D.IsLift A h K ∧ DeltaEquiv N K := by
  have hq1 := openSegment_subset_segment ℝ _ _ hq
  have hna := next_a (D := D) hx
  -- the heights with both ends of the strand at the height `l`
  set h : V → ℝ := Function.update (Function.update k (D.a x) l) (D.σ (D.a x)) l with hh
  have hab : D.a x ≠ D.σ (D.a x) := a_ne_b x x
  have h1 : h (D.a x) = l := by rw [hh, Function.update_of_ne hab, Function.update_self]
  have h2 : h (D.σ (D.a x)) = l := by rw [hh, Function.update_self]
  have h3 : ∀ {v}, v ≠ D.a x → v ≠ D.σ (D.a x) → h v = k v := fun {v} e e' => by
    rw [hh, Function.update_of_ne e', Function.update_of_ne e]
  have hc' : h (D.c x) = k (D.c x) := h3 (D.ac_ne x).symm (c_ne_b x x)
  have hd' : h (D.σ (D.c x)) = k (D.σ (D.c x)) := h3 (a_ne_d x x).symm fun e => D.ac_ne x (D.σ.injective e).symm
  have hf' : D.Fits (A.erase x) ε h := by
    intro y hy
    have hyx := Finset.ne_of_mem_erase hy
    have e1 : h (D.a y) = k (D.a y) := h3 (fun e => hyx (D.a_injective e)) (a_ne_b y x)
    have e2 : h (D.σ (D.a y)) = k (D.σ (D.a y)) :=
      h3 (a_ne_b x y).symm fun e => hyx (D.a_injective (D.σ.injective e))
    have e3 : h (D.c y) = k (D.c y) := h3 (D.ac_ne' x y).symm (c_ne_b y x)
    have e4 : h (D.σ (D.c y)) = k (D.σ (D.c y)) := h3 (a_ne_d x y).symm fun e => D.ac_ne' x y (D.σ.injective e).symm
    rw [e1, e2, e3, e4]; exact hk y hy
  have hf : D.Fits A (Function.update ε x false) h := by
    intro y hy
    by_cases hyx : y = x
    · subst hyx
      rw [Function.update_self, h1, h2, hc', hd']
      exact ⟨fun e => by simp at e, fun _ => ⟨hc, hd, hc, hd⟩⟩
    · rw [Function.update_of_ne hyx]
      exact hf' y (Finset.mem_erase.2 ⟨hyx, hy⟩)
  obtain ⟨K, hK⟩ := exists_isLift hf
  -- put the point on the strand
  have hm : above q l ∈ openSegment ℝ (D.lift h (D.a x)) (D.lift h (D.σ (D.a x))) := by
    obtain ⟨s, t, hs, ht, hst, e⟩ := hq
    refine ⟨s, t, hs, ht, hst, ?_⟩
    rw [← above_pr (s • D.lift h (D.a x) + t • D.lift h (D.σ (D.a x)))]
    have e2 : pr (s • D.lift h (D.a x) + t • D.lift h (D.σ (D.a x))) = q := by
      rw [map_add, map_smul, map_smul]; exact e
    rw [e2]; congr 1
    simp only [Pi.add_apply, Pi.smul_apply, lift_two, smul_eq_mul, h1, h2]; rw [← add_mul, hst, one_mul]
  have hmem : (D.lift h (D.a x), D.lift h (D.σ (D.a x))) ∈ K.dedges := by
    rw [hK]; exact ⟨D.a x, by simp only [hna]⟩
  obtain ⟨K', hKK', hK'⟩ := PolygonalLink.exists_insert K hmem hm
  rw [hK, edgeSet_detour _ hna] at hK'
  -- lift the ends
  have sys : ∀ t : unitInterval, EdgeSystem ℝ (D.detS (fun v => (1 - t.1) * h v + t.1 * k v) (above q l))
      (D.detT A x (fun v => (1 - t.1) * h v + t.1 * k v) (above q l)) := fun t => by
    refine edgeSystem_detour hx (hf'.convex hk t.2.1 t.2.2) hq1 hq' ?_ ?_
    · rw [hc']; linarith
    · rw [hd']; linarith
  obtain ⟨N, hN⟩ := (sys 1).exists_link
  refine ⟨N, K, by simpa using hN, h, hf, hK, ?_⟩
  refine Relation.EqvGen.symm _ _ (Relation.EqvGen.trans _ _ _ hKK'
    (EdgeSystem.deltaEquiv_of_family _ _ ?_ ?_ sys ?_ hN))
  · rintro (_ | v)
    · exact continuous_const
    · exact continuous_vertical _ _ _ _
  · rintro (_ | v)
    · exact continuous_vertical _ _ _ _
    · by_cases hv : v = D.a x
      · simp only [detT, if_pos hv]; exact continuous_const
      · simp only [detT, if_neg hv]; exact continuous_vertical _ _ _ _
  · simpa using hK'

end Shadow

end QOU.MathlibExt.PL
