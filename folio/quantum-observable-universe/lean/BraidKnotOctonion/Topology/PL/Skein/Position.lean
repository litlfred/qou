/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Skein.Orient
import BraidKnotOctonion.Topology.PL.Markov.Throw

set_option autoImplicit false

/-!
# A skein triple in position

A skein triple is **in position** (`Stand`) when both strands of the crossing run round the vertical axis
in the positive direction, the two crossing points and the turning point `m` lie on one vertical
line with `m` above, and the second strand, seen from the axis, passes from the inside to the
outside of the first one.

Every skein triple can be moved into position without changing the link types, so that in addition
no edge of the rest lies in a plane through the axis (`SkeinAt.exists_position`). First choose the crossing
point so that the line through `m` is not parallel to an edge of the rest, then make this line
vertical, and shift the crossing far away from the axis. The orientation of the crossing decides which
end of the line is up.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

/-- **The position of a crossing.** -/
structure Stand (a b c d m : Fin 3 → ℝ) (μ : ℝ) : Prop where
  hor0 : m 0 = pt a b μ 0
  hor1 : m 1 = pt a b μ 1
  up : pt a b μ 2 < m 2
  ab : 0 < turn a b
  cd : 0 < turn c d
  cr : 0 < turn (d - c) (b - a)

variable {S : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))} {a b c d m : Fin 3 → ℝ} {μ κ ν : ℝ}
  {P N O : PolygonalLink ℝ (Fin 3 → ℝ)}

lemma SkeinAt.finite (h : SkeinAt S a b c d m μ κ ν P N O) : S.Finite :=
  P.dedges_finite.subset (by rw [h.pass]; exact (subset_insert _ _).trans (subset_insert _ _))

lemma SkeinAt.ne (h : SkeinAt S a b c d m μ κ ν P N O) {e : (Fin 3 → ℝ) × (Fin 3 → ℝ)} (he : e ∈ S) :
    e.1 ≠ e.2 :=
  dedges_ne (L := P) (by rw [h.pass]; exact mem_insert_of_mem _ (mem_insert_of_mem _ he))

/-- **A crossing point such that no edge of the rest is parallel to the line through it.** -/
lemma SkeinAt.exists_free (h : SkeinAt S a b c d m μ κ ν P N O) :
    ∃ μ', 0 < μ' ∧ μ' < 1 ∧ ∀ e ∈ S, ∀ r : ℝ, e.2 - e.1 ≠ r • (pt c d κ - pt a b μ') := by
  obtain ⟨fX, fY, fZ, C, ⟨hX, -, hZ⟩, -, hX', -, hZ'⟩ := h.cross.exists_chart
  have ν0 := h.cross.ν0
  have heq := h.cross.eq
  let bad : (Fin 3 → ℝ) × (Fin 3 → ℝ) → Set ℝ := fun e =>
    {μ' | ∃ r : ℝ, e.2 - e.1 = r • (pt c d κ - pt a b μ')}
  have hv : ∀ μ' : ℝ, pt c d κ - pt a b μ' = ν • (m - pt a b μ) + (μ - μ') • (b - a) := fun μ' => by
    rw [heq]; unfold pt; module
  have hbad : ∀ e ∈ S, (bad e).Subsingleton := by
    rintro e he x ⟨r, hr⟩ y ⟨s, hs⟩
    rw [hv] at hr hs
    have e1 := congrArg fZ (hr.symm.trans hs)
    have e2 := congrArg fX (hr.symm.trans hs)
    simp only [map_smul, map_add, smul_eq_mul, hX, hX', hZ, hZ', mul_zero, mul_one, add_zero,
      zero_add] at e1 e2
    have e3 : r = s := mul_right_cancel₀ ν0.ne' e1
    subst e3
    have r0 : r ≠ 0 := by
      rintro rfl
      rw [zero_smul] at hr
      exact h.ne he (sub_eq_zero.1 hr).symm
    linarith [mul_left_cancel₀ r0 e2]
  obtain ⟨μ', ⟨h0, h1⟩, hn⟩ := ((Ioo_infinite (zero_lt_one' ℝ)).diff
    (h.finite.biUnion fun e he => (hbad e he).finite)).nonempty
  refine ⟨μ', h0, h1, fun e he r hr => hn ?_⟩
  simp only [mem_iUnion]
  exact ⟨e, he, r, hr⟩

/-- **A large number that avoids finitely many others.** -/
lemma exists_large {F : Set ℝ} (hF : F.Finite) (r : ℝ) : ∃ R, r < R ∧ R ∉ F :=
  ((Ioi_infinite r).diff hF).nonempty

/-- **A skein triple can be moved into position.** -/
theorem SkeinAt.exists_position (h : SkeinAt S a b c d m μ κ ν P N O) :
    ∃ S' a' b' c' d' m' μ' ν' P' N' O', SkeinAt S' a' b' c' d' m' μ' κ ν' P' N' O' ∧
      Stand a' b' c' d' m' μ' ∧ (∀ e ∈ S', turn e.1 e.2 ≠ 0) ∧
      DeltaEquiv P P' ∧ DeltaEquiv N N' ∧ DeltaEquiv O O' := by
  obtain ⟨μ₁, h0, h1, hfree⟩ := h.exists_free
  obtain ⟨m₁, ν₁, N₁, h₁, eN⟩ := h.realign h0 h1
  obtain ⟨fX, fY, fZ, C, ⟨X1, Y1, Z1⟩, ⟨X2, Y2, Z2⟩, X3, Y3, Z3⟩ := h₁.cross.exists_chart
  have heq := h₁.cross.eq
  have ν0 := h₁.cross.ν0
  obtain ⟨l, hl, l0, l1⟩ := exists_movable (f := fY - fX) (h := fX + fY)
    (fun e => by have := LinearMap.congr_fun e (b - a); simp [X1, Y1] at this)
    (fun x e => by
      have e1 := LinearMap.congr_fun e (b - a)
      have e2 := LinearMap.congr_fun e (d - c)
      simp [X1, Y1, X2, Y2] at e1 e2; linarith)
  simp only [LinearMap.sub_apply, LinearMap.add_apply] at l0 l1
  -- a direction with no horizontal part is parallel to the line
  have hpar : ∀ v, l v 0 = 0 → l v 1 = 0 → v = fZ v • (m₁ - pt a b μ₁) := fun v g0 g1 => by
    rw [l0] at g0; rw [l1] at g1
    have := C.inj (v + pt a b μ₁) (fZ v • (m₁ - pt a b μ₁) + pt a b μ₁)
      (by rw [affAt_apply, affAt_apply]; simp only [add_sub_cancel_right, map_smul, X3]; simp; linarith)
      (by rw [affAt_apply, affAt_apply]; simp only [add_sub_cancel_right, map_smul, Y3]; simp; linarith)
      (by rw [affAt_apply, affAt_apply]; simp only [add_sub_cancel_right, map_smul, Z3]; simp)
    exact add_right_cancel this
  have hS : ∀ e ∈ S, l (e.2 - e.1) 0 ≠ 0 ∨ l (e.2 - e.1) 1 ≠ 0 := fun e he => by
    by_contra hc
    push_neg at hc
    refine hfree e he (fZ (e.2 - e.1) / ν₁) ((hpar _ hc.1 hc.2).trans ?_)
    have : pt c d κ - pt a b μ₁ = ν₁ • (m₁ - pt a b μ₁) := by rw [heq]; unfold pt; module
    rw [this, smul_smul, div_mul_cancel₀ _ ν0.ne']
  have fin := h.finite
  -- the translation
  obtain ⟨T, -, hT⟩ := exists_large (fin.image fun e =>
    turn (l e.1) (l e.2) / l (e.2 - e.1) 0) 0
  obtain ⟨R, hR, hR'⟩ := exists_large (fin.image fun e =>
    (T * l (e.2 - e.1) 0 - turn (l e.1) (l e.2)) / l (e.2 - e.1) 1)
      (|T| + |turn (l a) (l b)| + |turn (l c) (l d)|)
  set w : Fin 3 → ℝ := ![R, T, 0] with hw
  set g : (Fin 3 → ℝ) → Fin 3 → ℝ := fun v => l v + w with hg
  have ha : AffMap g := by intro a b u; simp only [hg, map_add, map_smul]; module
  have hi : Function.Injective g := fun x y e => l.injective (add_right_cancel e)
  have g0 : ∀ v, g v 0 = l v 0 + R := fun v => rfl
  have g1 : ∀ v, g v 1 = l v 1 + T := fun v => rfl
  have g2 : ∀ v, g v 2 = l v 2 := fun v => by show l v 2 + 0 = _; rw [add_zero]
  have tg : ∀ u v, turn (g u) (g v) = turn (l u) (l v) + R * l (v - u) 1 - T * l (v - u) 0 :=
    fun u v => by simp only [turn, g0, g1, map_sub, Pi.sub_apply]; ring
  have eqv : ∀ {L K}, Moved g L K → DeltaEquiv L K := fun {L K} hK => by
    obtain ⟨M, hM⟩ := exists_moved (aff_linear l) l.injective L
    refine Relation.EqvGen.trans _ _ _ (hl.deltaEquiv hM) (Moved.deltaEquiv_add (w := w) ?_)
    rw [Moved, hK, hM, ← image_comp]; rfl
  obtain ⟨P', hP⟩ := exists_moved ha hi P
  obtain ⟨N', hN⟩ := exists_moved ha hi N₁
  obtain ⟨O', hO⟩ := exists_moved ha hi O
  have b0 : l (b - a) 0 = -1 := by rw [l0, X1, Y1]; ring
  have b1 : l (b - a) 1 = 1 := by rw [l1, X1, Y1]; ring
  have d0 : l (d - c) 0 = 1 := by rw [l0, X2, Y2]; ring
  have d1 : l (d - c) 1 = 1 := by rw [l1, X2, Y2]; ring
  have m0 : l (m₁ - pt a b μ₁) 0 = 0 := by rw [l0, X3, Y3]; ring
  have m1 : l (m₁ - pt a b μ₁) 1 = 0 := by rw [l1, X3, Y3]; ring
  have hx : ∀ i, pt (g a) (g b) μ₁ i = g (pt a b μ₁) i := fun i => by rw [ha.map_pt]
  have t1 := le_abs_self T
  have t2 := neg_abs_le T
  have t3 := neg_abs_le (turn (l a) (l b))
  have t4 := neg_abs_le (turn (l c) (l d))
  have t5 := abs_nonneg (turn (l a) (l b))
  have t6 := abs_nonneg (turn (l c) (l d))
  refine ⟨_, _, _, _, _, _, μ₁, ν₁, P', N', O', h₁.moved l hl.det_pos w hg hP hN hO,
    ⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ?_, eqv hP, Relation.EqvGen.trans _ _ _ eN (eqv hN), eqv hO⟩
  · rw [hx, g0, g0]; rw [map_sub, Pi.sub_apply] at m0; linarith
  · rw [hx, g1, g1]; rw [map_sub, Pi.sub_apply] at m1; linarith
  · -- the orientation
    have k1 := h₁.cross.det_ne
    have k2 := det_map l.toLinearMap (b - a) (d - c) (m₁ - pt a b μ₁)
    simp only [LinearEquiv.coe_coe] at k2
    have k3 := mul_neg_of_pos_of_neg hl.det_pos k1
    rw [← k2] at k3
    have k4 : 0 < l (m₁ - pt a b μ₁) 2 := by
      simp only [det₃, b0, b1, d0, d1, m0, m1] at k3; linarith
    rw [hx, g2, g2]
    rw [map_sub, Pi.sub_apply] at k4; linarith
  · rw [tg, b0, b1]; linarith
  · rw [tg, d0, d1]; linarith
  · have e : ∀ x y, g x - g y = l (x - y) := fun x y => by simp only [hg, map_sub]; abel
    rw [e, e]; simp only [turn, b0, b1, d0, d1]; norm_num
  · rintro _ ⟨e, he, rfl⟩ h2
    simp only [Prod.map_fst, Prod.map_snd] at h2
    rw [tg] at h2
    by_cases h3 : l (e.2 - e.1) 1 = 0
    · refine hT ⟨e, he, ?_⟩
      rw [div_eq_iff ((hS e he).resolve_right (not_not.2 h3))]
      rw [h3] at h2; linarith
    · refine hR' ⟨e, he, ?_⟩
      rw [div_eq_iff h3]; linarith

end QOU.MathlibExt.PL
