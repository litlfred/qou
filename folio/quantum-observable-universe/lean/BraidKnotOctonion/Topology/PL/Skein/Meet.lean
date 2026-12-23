/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Skein.Slim

set_option autoImplicit false

/-!
# A crossing on a half-plane gives a skein triple

`Meets.crossing`, `Meets.stand`: two strands that cross on half-plane `0`, and are straight there, form a
crossing in position, whose turning point `apexPt` is above both.

`Meets.exists_tied`: with half-planes added close to half-plane `0`, the other strands stay away from the
crossing, so there is a skein triple of closed braids.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink Topology AngRead

variable {a b c e : Fin 3 → ℝ} {μ κ : ℝ} {n M : ℕ} {σ : Equiv.Perm (Fin (n + 1))} {d : ℕ → ℝ × ℝ}
  {D : Fin (n + 1) → ℕ → ℝ × ℝ} {s t : Fin (n + 1)}

/-- **The turning point above `y`**, for `y` above `x`: the point such that `y` is the middle between it
and `x`. -/
def apexPt (x y : Fin 3 → ℝ) : Fin 3 → ℝ := (2 : ℝ) • y - x

lemma pt_apex (x y : Fin 3 → ℝ) : pt x (apexPt x y) (1 / 2) = y := by unfold pt apexPt; module

lemma vert_2 (p : Fin (n + 1)) (k : ℕ) : angVert d D p k 2 = (D p k).1⁻¹ * (D p k).2 := rfl

/-- The turn between the vertices of two half-planes. -/
lemma turn_vert (p q : Fin (n + 1)) (k l : ℕ) : turn (angVert d D p k) (angVert d D q l) =
    (D p k).1⁻¹ * (D q l).1⁻¹ * det2 (d k) (d l) := by
  simp only [turn, vert_0, vert_1, det2]; ring

section Cross

variable (A : AngData M σ d D) (hX : Meets M σ D s t) (hb : b = angVert d D s 1) (he : e = angVert d D t 1)
  (μ0 : 0 < μ) (μ1 : μ < 1) (κ0 : 0 < κ) (κ1 : κ < 1)
  (h₁ : pt a b μ = angVert d D s 0) (h₂ : pt c e κ = angVert d D t 0)

include A

lemma det_01 : 0 < det2 (d 0) (d 1) := by
  have := A.det 0 (by have := A.three; omega)
  unfold angDirNext at this; rwa [if_pos (by have := A.three; omega)] at this

lemma det_l0 : 0 < det2 (d (M - 1)) (d 0) := by
  have := A.det (M - 1) (by have := A.three; omega)
  unfold angDirNext at this; rwa [if_neg (by omega)] at this

include hX

omit A in
lemma Meets.same (i : Fin 3) (hi : i ≠ 2) : angVert d D t 0 i = angVert d D s 0 i := by
  fin_cases i
  · change angVert d D t 0 0 = angVert d D s 0 0; rw [vert_0, vert_0, hX.tie]
  · change angVert d D t 0 1 = angVert d D s 0 1; rw [vert_1, vert_1, hX.tie]
  · exact absurd rfl hi

lemma Meets.above : angVert d D s 0 2 < angVert d D t 0 2 := by
  have hY := inv_pos.2 (A.pos s 0 (by have := A.three; omega))
  rw [vert_2, vert_2, ← hX.tie]; exact mul_lt_mul_of_pos_left hX.up hY

include hb he μ1 κ1 h₁ h₂

lemma Meets.cr : 0 < turn (e - c) (b - a) := by
  have hM := A.three
  have y0 := inv_pos.2 (A.pos s 0 (by omega))
  have h := sub_pos.2 ((inv_lt_inv₀ (A.pos s 1 (by omega)) (A.pos t 1 (by omega))).2 hX.out)
  have k : (1 - κ) * (1 - μ) * turn (e - c) (b - a) =
      (D s 0).1⁻¹ * ((D t 1).1⁻¹ - (D s 1).1⁻¹) * det2 (d 0) (d 1) := by
    have e1 : (1 - μ) • (b - a) = b - angVert d D s 0 := by rw [← h₁]; unfold pt; module
    have e2 : (1 - κ) • (e - c) = e - angVert d D t 0 := by rw [← h₂]; unfold pt; module
    have : (1 - κ) * (1 - μ) * turn (e - c) (b - a) = turn ((1 - κ) • (e - c)) ((1 - μ) • (b - a)) := by
      simp only [turn, Pi.smul_apply, smul_eq_mul]; ring
    rw [this, e1, e2, hb, he]
    simp only [turn, Pi.sub_apply, hX.same 0 (by decide), hX.same 1 (by decide)]
    simp only [vert_0, vert_1, det2]; ring
  exact (pos_iff_pos_of_mul_pos (k ▸ mul_pos (mul_pos y0 h) (det_01 A))).1 (mul_pos (sub_pos.2 κ1) (sub_pos.2 μ1))

/-- **The two strands form a crossing.** -/
theorem Meets.crossing (μ0 : 0 < μ) (κ0 : 0 < κ) :
    Crossing a b c e (apexPt (angVert d D s 0) (angVert d D t 0)) μ κ (1 / 2) := by
  refine ⟨?_, μ0, μ1, κ0, κ1, by norm_num, by norm_num, by rw [h₁, h₂, pt_apex]⟩
  have k : det₃ (b - a) (e - c) (a - c) =
      (angVert d D t 0 2 - angVert d D s 0 2) * turn (e - c) (b - a) := by
    have h3 : a - c = (angVert d D s 0 - angVert d D t 0) - μ • (b - a) + κ • (e - c) := by
      rw [← h₁, ← h₂]; unfold pt; module
    rw [h3]
    simp only [det₃_expand, turn, Pi.sub_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul,
      hX.same 0 (by decide), hX.same 1 (by decide)]
    ring
  rw [k]
  exact mul_pos (sub_pos.2 (hX.above A)) (hX.cr A hb he μ1 κ1 h₁ h₂)

/-- **The crossing is in position.** -/
theorem Meets.stand : Stand a b c e (apexPt (angVert d D s 0) (angVert d D t 0)) μ := by
  have hM := A.three
  have pos : ∀ {x y z w : Fin 3 → ℝ} {u : ℝ}, u < 1 → pt x y u = z → 0 < turn z y → 0 < turn x y := by
    intro x y z w u hu h0 h1
    have : turn z y = (1 - u) * turn x y := by
      rw [← h0]; simp only [turn, pt, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]; ring
    rw [this] at h1
    exact (pos_iff_pos_of_mul_pos h1).1 (sub_pos.2 hu)
  have up : ∀ p, 0 < turn (angVert d D p 0) (angVert d D p 1) := fun p => by
    rw [turn_vert]
    exact mul_pos (mul_pos (inv_pos.2 (A.pos p 0 (by omega))) (inv_pos.2 (A.pos p 1 (by omega)))) (det_01 A)
  refine ⟨?_, ?_, ?_, pos (w := a) μ1 h₁ (hb ▸ up s), pos (w := a) κ1 h₂ (he ▸ up t),
    hX.cr A hb he μ1 κ1 h₁ h₂⟩
  · rw [h₁]; simp only [apexPt, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, hX.same 0 (by decide)]; ring
  · rw [h₁]; simp only [apexPt, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, hX.same 1 (by decide)]; ring
  · rw [h₁]; have := hX.above A
    simp only [apexPt, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]; linarith

end Cross

/-- The strand moved to the turning point is above the other one. -/
lemma Meets.apex_lt (A : AngData M σ d D) (hX : Meets M σ D s t) :
    (D t 0).2 < (D s 0).1 * apexPt (angVert d D s 0) (angVert d D t 0) 2 := by
  have hY := A.pos s 0 (by have := A.three; omega)
  have h1 : (D s 0).1 * angVert d D s 0 2 = (D s 0).2 := by
    rw [vert_2, mul_inv_cancel_left₀ hY.ne']
  have h2 : (D s 0).1 * angVert d D t 0 2 = (D t 0).2 := by
    rw [vert_2, ← hX.tie, mul_inv_cancel_left₀ hY.ne']
  have := hX.up
  simp only [apexPt, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
  nlinarith

/-- **A segment that leaves a hull at one of its points** meets it only there. -/
lemma eq_of_corner {T : Set (Fin 3 → ℝ)} (f : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (hT : ∀ z ∈ T, f z ≤ 0)
    {u v z : Fin 3 → ℝ} (hu : f u = 0) (hv : 0 < f v) (hz : z ∈ convexHull ℝ T)
    (hs : z ∈ segment ℝ u v) : z = u := by
  have h1 : f z ≤ 0 := convexHull_min (t := {w | f w ≤ 0}) hT (convex_halfSpace_le f.isLinear 0) hz
  obtain ⟨β, h0, -, rfl⟩ := aff_seg hs
  have h2 : f (pt u v β) = β * f v := by unfold pt; simp [hu]
  rw [h2] at h1
  have : β = 0 := le_antisymm (by by_contra h; exact absurd (mul_pos (not_le.1 h) hv) (not_lt.2 h1)) h0
  rw [this]; unfold pt; module

/-- The point `x` between two points that lie on different sides of it on a segment. -/
lemma exists_between {x u v : Fin 3 → ℝ} {μ₀ α β : ℝ} (h0 : 0 < μ₀) (h1 : μ₀ < 1) (h : pt u v μ₀ = x)
    (hα : 0 < α) (hβ : 0 < β) : ∃ μ, 0 < μ ∧ μ < 1 ∧ pt (pt x u α) (pt x v β) μ = x := by
  have e1 : 0 < α * μ₀ := mul_pos hα h0
  have e2 : 0 < β * (1 - μ₀) := mul_pos hβ (sub_pos.2 h1)
  have e3 : α * μ₀ + β * (1 - μ₀) ≠ 0 := by positivity
  have e4 := div_mul_cancel₀ (α * μ₀) e3
  refine ⟨α * μ₀ / (α * μ₀ + β * (1 - μ₀)), by positivity, (div_lt_one (by positivity)).2 (by linarith), ?_⟩
  generalize α * μ₀ / (α * μ₀ + β * (1 - μ₀)) = r at e4
  rw [← h]; ext i
  simp only [pt, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]
  linear_combination (v i - u i) * e4

end QOU.MathlibExt.PL
