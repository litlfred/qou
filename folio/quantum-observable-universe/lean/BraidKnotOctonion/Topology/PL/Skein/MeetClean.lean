/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Skein.Meet

set_option autoImplicit false

/-!
# The other strands stay away from a crossing

Let the strands `s`, `t` cross on half-plane `0`.

* `Meets.corner_next`, `Meets.corner_prev`: the two strands themselves meet the convex hull of the crossing,
  after it and before it, only in its ends.
* `Meets.vertical`: the vertical segment through the crossing meets no other piece.
* `eventually_disjoint`: so a small hull meets no other piece either.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink Topology AngRead

variable {a b c e : Fin 3 → ℝ} {μ κ : ℝ} {n M : ℕ} {σ : Equiv.Perm (Fin (n + 1))} {d : ℕ → ℝ × ℝ}
  {D : Fin (n + 1) → ℕ → ℝ × ℝ} {s t : Fin (n + 1)}

/-- The turn from a fixed point, as a linear functional. -/
noncomputable def turnL (u : Fin 3 → ℝ) : (Fin 3 → ℝ) →ₗ[ℝ] ℝ :=
  u 0 • LinearMap.proj 1 - u 1 • LinearMap.proj 0

lemma turnL_apply (u z : Fin 3 → ℝ) : turnL u z = turn u z := by simp [turnL, turn]

lemma turn_mix (u x y : Fin 3 → ℝ) (r : ℝ) : turn u (pt x y r) = (1 - r) * turn u x + r * turn u y := by
  simp only [turn, pt, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]; ring

lemma turn_same (p q : Fin (n + 1)) (k : ℕ) : turn (angVert d D p k) (angVert d D q k) = 0 := by
  rw [turn_vert, det2]; ring

section Corner

variable (A : AngData M σ d D) (hX : Meets M σ D s t)
include A hX

omit A in
lemma Meets.turn_x₂ (u : Fin 3 → ℝ) : turn u (angVert d D t 0) = turn u (angVert d D s 0) := by
  unfold turn; rw [hX.same 0 (by decide), hX.same 1 (by decide)]

omit A in
lemma Meets.turn_apex (u : Fin 3 → ℝ) :
    turn u (apexPt (angVert d D s 0) (angVert d D t 0)) = turn u (angVert d D s 0) := by
  simp only [turn, apexPt, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, hX.same 0 (by decide),
    hX.same 1 (by decide)]; ring

variable (μ1 : μ < 1) (κ1 : κ < 1) (μ0 : 0 < μ) (κ0 : 0 < κ)
  (hb : b = angVert d D s 1) (he : e = angVert d D t 1)
  (ha : a = angVert d D (σ.symm s) (M - 1)) (hc : c = angVert d D (σ.symm t) (M - 1))
  (h₁ : pt a b μ = angVert d D s 0) (h₂ : pt c e κ = angVert d D t 0) (hM4 : 4 ≤ M)
include h₁ h₂ hb he ha hc hM4

omit ha hc in
include μ1 κ1 in
/-- After the crossing the strands leave its hull. -/
lemma Meets.corner_next {p : Fin (n + 1)} {z : Fin 3 → ℝ}
    (hz : z ∈ convexHull ℝ {a, b, c, e, apexPt (angVert d D s 0) (angVert d D t 0)})
    (hs : z ∈ segment ℝ (angVert d D p 1) (angVert d D p 2)) : z = angVert d D p 1 := by
  have pos := fun q k (hk : k < M) => inv_pos.2 (A.pos q k hk)
  have h01 : ∀ q, turn (angVert d D p 1) (angVert d D q 0) < 0 := fun q => by
    rw [turn_swap, turn_vert]
    exact neg_neg_of_pos (mul_pos (mul_pos (pos _ _ (by omega)) (pos _ _ (by omega))) (det_01 A))
  have b0 : turn (angVert d D p 1) b = 0 := by rw [hb, turn_same]
  have e0 : turn (angVert d D p 1) e = 0 := by rw [he, turn_same]
  refine eq_of_corner (turnL (angVert d D p 1)) ?_ (by rw [turnL_apply, turn_self]) ?_ hz hs
  · intro w hw
    rw [turnL_apply]
    simp only [mem_insert_iff, mem_singleton_iff] at hw
    rcases hw with rfl | rfl | rfl | rfl | rfl
    · have := h01 s
      rw [← h₁, turn_mix, b0, mul_zero, add_zero] at this
      exact (neg_of_mul_neg_right this (sub_pos.2 μ1).le).le
    · exact b0.le
    · have := h01 t
      rw [← h₂, turn_mix, e0, mul_zero, add_zero] at this
      exact (neg_of_mul_neg_right this (sub_pos.2 κ1).le).le
    · exact e0.le
    · rw [hX.turn_apex]; exact (h01 s).le
  · rw [turnL_apply, turn_vert]
    have := A.det 1 (by omega)
    unfold angDirNext at this; rw [if_pos (by omega)] at this
    exact mul_pos (mul_pos (pos _ _ (by omega)) (pos _ _ (by omega))) this

omit hb he in
include μ0 κ0 in
/-- Before the crossing the strands are outside its hull. -/
lemma Meets.corner_prev {p : Fin (n + 1)} {z : Fin 3 → ℝ}
    (hz : z ∈ convexHull ℝ {a, b, c, e, apexPt (angVert d D s 0) (angVert d D t 0)})
    (hs : z ∈ segment ℝ (angVert d D p (M - 2)) (angVert d D p (M - 1))) :
    z = angVert d D p (M - 1) := by
  have pos := fun q k (hk : k < M) => inv_pos.2 (A.pos q k hk)
  have h01 : ∀ q, 0 < turn (angVert d D p (M - 1)) (angVert d D q 0) := fun q => by
    rw [turn_vert]
    exact mul_pos (mul_pos (pos _ _ (by omega)) (pos _ _ (by omega))) (det_l0 A)
  have a0 : turn (angVert d D p (M - 1)) a = 0 := by rw [ha, turn_same]
  have c0 : turn (angVert d D p (M - 1)) c = 0 := by rw [hc, turn_same]
  rw [segment_symm] at hs
  refine eq_of_corner (-turnL (angVert d D p (M - 1))) ?_
    (by rw [LinearMap.neg_apply, turnL_apply, turn_self, neg_zero]) ?_ hz hs
  · intro w hw
    rw [LinearMap.neg_apply, turnL_apply, neg_nonpos]
    simp only [mem_insert_iff, mem_singleton_iff] at hw
    rcases hw with rfl | rfl | rfl | rfl | rfl
    · exact a0.ge
    · have := h01 s
      rw [← h₁, turn_mix, a0, mul_zero, zero_add] at this
      exact ((pos_iff_pos_of_mul_pos this).1 μ0).le
    · exact c0.ge
    · have := h01 t
      rw [← h₂, turn_mix, c0, mul_zero, zero_add] at this
      exact ((pos_iff_pos_of_mul_pos this).1 κ0).le
    · rw [hX.turn_apex]; exact (h01 s).le
  · rw [LinearMap.neg_apply, turnL_apply, ← turn_swap, turn_vert]
    have := A.det (M - 2) (by omega)
    unfold angDirNext at this; rw [if_pos (by omega), show M - 2 + 1 = M - 1 by omega] at this
    exact mul_pos (mul_pos (pos _ _ (by omega)) (pos _ _ (by omega))) this

end Corner

/-- **The vertical segment through the crossing meets no other piece.** -/
theorem Meets.vertical (A : AngData M σ d D) (hX : Meets M σ D s t)
    (hi : ∀ p q, (D p 0).1 = (D q 0).1 → p = q ∨ (p = s ∨ p = t) ∧ (q = s ∨ q = t))
    {p : Fin (n + 1)} {k : ℕ} (hk : k < M) (hn : ¬ NearPass M σ s t p k) :
    Disjoint (segment ℝ (angVert d D s 0) (apexPt (angVert d D s 0) (angVert d D t 0)))
      (segment ℝ (angVert d D p k) (passNext M σ (angVert d D) p k)) := by
  have hM := A.three
  refine Set.disjoint_left.2 fun z h1 h2 => ?_
  have hz : hor z = hor (angVert d D s 0) := by
    obtain ⟨β, -, -, rfl⟩ := aff_seg h1
    refine Prod.ext ?_ ?_
    · simp only [hor, pt, apexPt, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul, hX.same 0 (by decide)]
      ring
    · simp only [hor, pt, apexPt, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul, hX.same 1 (by decide)]
      ring
  -- the strand of a vertex on the vertical line
  have key : ∀ q, hor (angVert d D q 0) = hor (angVert d D s 0) → q = s ∨ q = t := fun q hq => by
    have h3 := congrArg (det2 · (d 1)) hq
    simp only [hor, det2, vert_0, vert_1] at h3
    have h4 := (det_01 A).ne'
    unfold det2 at h4
    have h5 : (D q 0).1 = (D s 0).1 := inv_injective (mul_right_cancel₀ h4 (by linear_combination h3))
    rcases hi q s h5 with h | h
    · exact Or.inl h
    · exact h.1
  obtain ⟨β, b0, b1, rfl⟩ := aff_seg h2
  rcases b1.eq_or_lt with rfl | b1
  · rw [pt_one] at hz
    unfold passNext at hz
    split_ifs at hz with h
    · exact absurd (vert_page A.pos A.sec h (by omega) hz) (by omega)
    · exact hn (Or.inr ⟨by omega, key _ hz⟩)
  · have e1 : ∀ q l, hor (angVert d D q l) = (D q l).1⁻¹ • d l := fun q l => rfl
    have e2 : ∃ r : ℝ, 0 < r ∧ hor (passNext M σ (angVert d D) p k) = r • angDirNext M d k := by
      unfold passNext angDirNext
      split_ifs with h
      · exact ⟨_, inv_pos.2 (A.pos p _ h), e1 _ _⟩
      · exact ⟨_, inv_pos.2 (A.pos (σ p) 0 (by omega)), e1 _ _⟩
    obtain ⟨r, r0, e2⟩ := e2
    have e3 : hor (pt (angVert d D p k) (passNext M σ (angVert d D) p k) β) =
        ((1 - β) * (D p k).1⁻¹) • d k + (β * r) • angDirNext M d k := by
      have : hor (pt (angVert d D p k) (passNext M σ (angVert d D) p k) β) =
          (1 - β) • hor (angVert d D p k) + β • hor (passNext M σ (angVert d D) p k) := by
        refine Prod.ext ?_ ?_ <;>
          simp only [hor, pt, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul, Prod.fst_add,
            Prod.snd_add, Prod.smul_fst, Prod.smul_snd] <;> ring
      rw [this, e1, e2, smul_smul, smul_smul]
    rw [e3, e1] at hz
    obtain rfl := A.sec k 0 hk (by omega) _ _ (D s 0).1⁻¹ 0
      (mul_pos (sub_pos.2 b1) (inv_pos.2 (A.pos p k hk))) (mul_nonneg b0 r0.le)
      (inv_pos.2 (A.pos s 0 (by omega))) le_rfl (by rw [hz, zero_smul, add_zero])
    have h3 := congrArg (det2 (d 0) ·) hz
    rw [show angDirNext M d 0 = d 1 by unfold angDirNext; rw [if_pos (by omega)]] at h3
    simp only [det2, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] at h3
    have h4 := (det_01 A).ne'
    unfold det2 at h4
    have h5 : β * r = 0 := mul_right_cancel₀ h4 (by linear_combination h3)
    have h6 := (mul_eq_zero.1 h5).resolve_right r0.ne'
    refine hn (Or.inl ⟨rfl, key p ?_⟩)
    rw [e1, e1, ← hz, h6]; simp

/-- **A hull whose points tend to a segment** is in the end disjoint from a segment that the first one does
not meet. -/
lemma eventually_disjoint {x m u v : Fin 3 → ℝ} (h : Disjoint (segment ℝ x m) (segment ℝ u v))
    {F : Fin 4 → ℝ → Fin 3 → ℝ} (hF : ∀ i, ContinuousAt (F i) 0) (h0 : ∀ i, F i 0 ∈ segment ℝ x m) :
    ∀ᶠ τ in 𝓝 (0 : ℝ), Disjoint (convexHull ℝ {F 0 τ, F 1 τ, F 2 τ, F 3 τ, m}) (segment ℝ u v) := by
  have cp : ∀ x y : Fin 3 → ℝ, segment ℝ x y = convexHull ℝ {x, y} := fun x y => (convexHull_pair x y).symm
  have k1 := (Set.toFinite {x, m}).isCompact_convexHull (𝕜 := ℝ)
  have k2 := (Set.toFinite {u, v}).isClosed_convexHull (𝕜 := ℝ)
  rw [← cp] at k1 k2
  obtain ⟨δ, hδ, hd⟩ := h.exists_thickenings k1 k2
  have hU : Convex ℝ (Metric.thickening δ (segment ℝ x m)) := (convex_segment x m).thickening δ
  have ho : IsOpen (Metric.thickening δ (segment ℝ x m)) := Metric.isOpen_thickening
  have hs : segment ℝ x m ⊆ Metric.thickening δ (segment ℝ x m) := Metric.self_subset_thickening hδ _
  have ev : ∀ᶠ τ in 𝓝 (0 : ℝ), ∀ i, F i τ ∈ Metric.thickening δ (segment ℝ x m) :=
    Filter.eventually_all.2 fun i => (hF i).eventually_mem (ho.mem_nhds (hs (h0 i)))
  refine ev.mono fun τ hτ => hd.mono (convexHull_min ?_ hU) (Metric.self_subset_thickening hδ _)
  intro w hw
  simp only [mem_insert_iff, mem_singleton_iff] at hw
  rcases hw with rfl | rfl | rfl | rfl | rfl
  exacts [hτ 0, hτ 1, hτ 2, hτ 3, hs (right_mem_segment ℝ x w)]

end QOU.MathlibExt.PL
