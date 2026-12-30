/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.Steps
import BraidKnotOctonion.Topology.PL.Markov.Fan
import BraidKnotOctonion.Topology.PL.Markov.Subdivide

set_option autoImplicit false

/-!
# One crossing in space

A strand runs from `a` to `b` and another one from `c` to `d`, and the first can also go through a point
`m` on the other side of the second: the segment `[c, d]` meets the triangle `a, b, m` in an inner
point (`Crossing`). Write `x₁` for the point of `[a, b]` and `x₂` for the point of `[c, d]` on the line
through `m`. The determinant of `b - a`, `d - c`, `a - c` is positive, which says that the crossing
of `[a, b]` over `[c, d]` is positive.

Measured from `x₁` in the directions `b - a`, `d - c`, `m - x₁`, the points have the coordinates

  `a = (-μ, 0, 0)`, `b = (1 - μ, 0, 0)`, `x₁ = (0, 0, 0)`, `m = (0, 0, 1)`,
  `c = (0, -κ, ν)`, `d = (0, 1 - κ, ν)`, `x₂ = (0, 0, ν)`

(`Chart`). Statements about triangles between these points are then statements about signs.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

variable {a b c d m z : Fin 3 → ℝ} {μ κ ν : ℝ}

/-- **A crossing.** The point `x₂ = c + κ (d - c)` lies between `x₁ = a + μ (b - a)` and `m`. -/
structure Crossing (a b c d m : Fin 3 → ℝ) (μ κ ν : ℝ) : Prop where
  pos : 0 < det₃ (b - a) (d - c) (a - c)
  μ0 : 0 < μ
  μ1 : μ < 1
  κ0 : 0 < κ
  κ1 : κ < 1
  ν0 : 0 < ν
  ν1 : ν < 1
  eq : pt c d κ = pt (pt a b μ) m ν

/-- **The coordinates of a crossing.** -/
structure Chart (X Y Z : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ) (a b c d m : Fin 3 → ℝ) (μ κ ν : ℝ) : Prop where
  inj : ∀ z w, X z = X w → Y z = Y w → Z z = Z w → z = w
  Xa : X a = -μ
  Ya : Y a = 0
  Za : Z a = 0
  Xb : X b = 1 - μ
  Yb : Y b = 0
  Zb : Z b = 0
  Xc : X c = 0
  Yc : Y c = -κ
  Zc : Z c = ν
  Xd : X d = 0
  Yd : Y d = 1 - κ
  Zd : Z d = ν
  Xm : X m = 0
  Ym : Y m = 0
  Zm : Z m = 1

lemma det₃_expand (u v w : Fin 3 → ℝ) : det₃ u v w =
    u 0 * (v 1 * w 2 - v 2 * w 1) - u 1 * (v 0 * w 2 - v 2 * w 0) + u 2 * (v 0 * w 1 - v 1 * w 0) :=
  rfl

/-- Cramer's rule. -/
lemma chart_cramer (u v w z : Fin 3 → ℝ) :
    det₃ u v w • z = det₃ z v w • u + det₃ u z w • v + det₃ u v z • w := by
  ext i; fin_cases i <;> simp [det₃] <;> ring

/-- The determinant as a linear functional in one of its columns. -/
noncomputable def detL (u v : Fin 3 → ℝ) : (Fin 3 → ℝ) →ₗ[ℝ] ℝ where
  toFun w := det₃ u v w
  map_add' x y := by simp [det₃]; ring
  map_smul' r x := by simp [det₃]; ring

lemma detL_apply (u v w : Fin 3 → ℝ) : detL u v w = det₃ u v w := rfl

/-- The affine functional that is `0` at `o` and has the linear part `f`. -/
noncomputable def affAt (o : Fin 3 → ℝ) (f : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ :=
  f.toAffineMap - AffineMap.const ℝ _ (f o)

lemma affAt_apply (o : Fin 3 → ℝ) (f : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (z : Fin 3 → ℝ) :
    affAt o f z = f (z - o) := by simp [affAt]

namespace Crossing

variable (h : Crossing a b c d m μ κ ν)
include h

/-- The third direction. -/
lemma dir : ν • (m - pt a b μ) = (-1 : ℝ) • (a - c) - μ • (b - a) + κ • (d - c) := by
  have e := h.eq
  have e1 : pt (pt a b μ) m ν = pt a b μ + ν • (m - pt a b μ) := by unfold pt; module
  rw [e1] at e
  have : ν • (m - pt a b μ) = pt c d κ - pt a b μ := by rw [e]; module
  rw [this]; unfold pt; module

lemma det_ne : det₃ (b - a) (d - c) (m - pt a b μ) < 0 := by
  have h1 : ν * det₃ (b - a) (d - c) (m - pt a b μ) = -det₃ (b - a) (d - c) (a - c) := by
    have : ν * det₃ (b - a) (d - c) (m - pt a b μ) =
        det₃ (b - a) (d - c) (ν • (m - pt a b μ)) := by
      rw [← detL_apply, ← detL_apply, map_smul, smul_eq_mul]
    rw [this, h.dir]; simp only [det₃, Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]; ring
  have h2 := h.pos
  have h3 := h.ν0
  by_contra hc
  have := mul_nonneg h3.le (not_lt.1 hc)
  linarith

/-- **A crossing has coordinates.** The linear parts are given as well. -/
theorem exists_chart : ∃ fX fY fZ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ,
    Chart (affAt (pt a b μ) fX) (affAt (pt a b μ) fY) (affAt (pt a b μ) fZ) a b c d m μ κ ν ∧
      (fX (b - a) = 1 ∧ fY (b - a) = 0 ∧ fZ (b - a) = 0) ∧
      (fX (d - c) = 0 ∧ fY (d - c) = 1 ∧ fZ (d - c) = 0) ∧
      (fX (m - pt a b μ) = 0 ∧ fY (m - pt a b μ) = 0 ∧ fZ (m - pt a b μ) = 1) := by
  set u := b - a with hu
  set v := d - c with hv
  set w := m - pt a b μ with hw
  have hD : det₃ u v w ≠ 0 := h.det_ne.ne
  set D := det₃ u v w with hDd
  have cyc : ∀ x y z : Fin 3 → ℝ, det₃ x y z = det₃ y z x := fun x y z => by simp only [det₃]; ring
  have rep : ∀ x y : Fin 3 → ℝ, det₃ x y y = 0 := fun x y => by simp only [det₃]; ring
  have rep' : ∀ x y : Fin 3 → ℝ, det₃ x y x = 0 := fun x y => by simp only [det₃]; ring
  let fX := D⁻¹ • detL v w
  let fY := D⁻¹ • detL w u
  let fZ := D⁻¹ • detL u v
  have aX : ∀ z, fX z = D⁻¹ * det₃ v w z := fun z => rfl
  have aY : ∀ z, fY z = D⁻¹ * det₃ w u z := fun z => rfl
  have aZ : ∀ z, fZ z = D⁻¹ * det₃ u v z := fun z => rfl
  have Xu : fX u = 1 := by rw [aX, ← cyc u v w, ← hDd, inv_mul_cancel₀ hD]
  have Xv : fX v = 0 := by rw [aX, rep', mul_zero]
  have Xw : fX w = 0 := by rw [aX, rep, mul_zero]
  have Yu : fY u = 0 := by rw [aY, rep, mul_zero]
  have Yv : fY v = 1 := by rw [aY, cyc w u v, ← hDd, inv_mul_cancel₀ hD]
  have Yw : fY w = 0 := by rw [aY, rep', mul_zero]
  have Zu : fZ u = 0 := by rw [aZ, rep', mul_zero]
  have Zv : fZ v = 0 := by rw [aZ, rep, mul_zero]
  have Zw : fZ w = 1 := by rw [aZ, ← hDd, inv_mul_cancel₀ hD]
  have ea : a - pt a b μ = (-μ) • u := by rw [hu]; unfold pt; module
  have eb : b - pt a b μ = (1 - μ) • u := by rw [hu]; unfold pt; module
  have e1 : pt c d κ - pt a b μ = ν • w := by rw [h.eq, hw]; unfold pt; module
  have ec : c - pt a b μ = ν • w + (-κ) • v := by rw [← e1, hv]; unfold pt; module
  have ed : d - pt a b μ = ν • w + (1 - κ) • v := by rw [← e1, hv]; unfold pt; module
  refine ⟨fX, fY, fZ, ⟨fun z z' h1 h2 h3 => ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
    ?_⟩, ⟨Xu, Yu, Zu⟩, ⟨Xv, Yv, Zv⟩, Xw, Yw, Zw⟩
  · rw [affAt_apply, affAt_apply] at h1 h2 h3
    have g1 : fX (z - z') = 0 := by
      rw [show z - z' = (z - pt a b μ) - (z' - pt a b μ) by abel, map_sub, h1, sub_self]
    have g2 : fY (z - z') = 0 := by
      rw [show z - z' = (z - pt a b μ) - (z' - pt a b μ) by abel, map_sub, h2, sub_self]
    have g3 : fZ (z - z') = 0 := by
      rw [show z - z' = (z - pt a b μ) - (z' - pt a b μ) by abel, map_sub, h3, sub_self]
    have hi := inv_ne_zero hD
    rw [aX] at g1; rw [aY] at g2; rw [aZ] at g3
    have k := chart_cramer u v w (z - z')
    rw [← cyc (z - z') v w] at g1
    rw [cyc w u] at g2
    rw [(mul_eq_zero.1 g1).resolve_left hi, (mul_eq_zero.1 g2).resolve_left hi,
      (mul_eq_zero.1 g3).resolve_left hi, zero_smul, zero_smul, zero_smul] at k
    have := (eq_zero_or_eq_zero_of_smul_eq_zero (k.trans (by simp))).resolve_left hD
    exact sub_eq_zero.1 this
  all_goals
    rw [affAt_apply]
    first
      | exact Xw
      | exact Yw
      | exact Zw
      | rw [ea, map_smul, smul_eq_mul]
      | rw [eb, map_smul, smul_eq_mul]
      | rw [ec, map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul]
      | rw [ed, map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul]
    try simp only [Xu, Xv, Xw, Yu, Yv, Yw, Zu, Zv, Zw]
    try ring

end Crossing

/-! ## Convex hulls of few points -/

lemma aff_seg {u v : Fin 3 → ℝ} (hz : z ∈ segment ℝ u v) :
    ∃ β, 0 ≤ β ∧ β ≤ 1 ∧ z = pt u v β := by
  obtain ⟨α, β, h1, h2, h3, rfl⟩ := hz
  exact ⟨β, h2, by linarith, by unfold pt; rw [show α = 1 - β by linarith]; module⟩

lemma aff_pt (f : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ) (u v : Fin 3 → ℝ) (β : ℝ) :
    f (pt u v β) = (1 - β) * f u + β * f v := by
  have : pt u v β = AffineMap.lineMap u v β := by
    rw [AffineMap.lineMap_apply_module]; unfold pt; module
  rw [this, AffineMap.apply_lineMap, AffineMap.lineMap_apply_module]; simp

lemma aff_three (f : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ) (u v w : Fin 3 → ℝ) {α β γ : ℝ} (h : α + β + γ = 1) :
    f (α • u + β • v + γ • w) = α * f u + β * f v + γ * f w := by
  have e : ∀ z, f z = f.linear z + f 0 := fun z => by
    have := f.map_vadd 0 z; simpa using this
  rw [e (α • u + β • v + γ • w), e u, e v, e w]
  simp only [map_add, map_smul, smul_eq_mul]
  linear_combination -(f 0) * h

/-- The points of the hull of the five corners of a crossing. -/
lemma mem_five (hz : z ∈ convexHull ℝ {a, b, c, d, m}) : ∃ α β γ δ ε : ℝ, 0 ≤ α ∧ 0 ≤ β ∧ 0 ≤ γ ∧
    0 ≤ δ ∧ 0 ≤ ε ∧ α + β + γ + δ + ε = 1 ∧ z = α • a + β • b + γ • c + δ • d + ε • m := by
  let T : Set (Fin 3 → ℝ) := {z | ∃ α β γ δ ε : ℝ, 0 ≤ α ∧ 0 ≤ β ∧ 0 ≤ γ ∧
    0 ≤ δ ∧ 0 ≤ ε ∧ α + β + γ + δ + ε = 1 ∧ z = α • a + β • b + γ • c + δ • d + ε • m}
  suffices h : convexHull ℝ {a, b, c, d, m} ⊆ T from h hz
  refine convexHull_min ?_ ?_
  · rintro x (rfl | rfl | rfl | rfl | rfl)
    · exact ⟨1, 0, 0, 0, 0, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by module⟩
    · exact ⟨0, 1, 0, 0, 0, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by module⟩
    · exact ⟨0, 0, 1, 0, 0, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by module⟩
    · exact ⟨0, 0, 0, 1, 0, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by module⟩
    · exact ⟨0, 0, 0, 0, 1, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by module⟩
  · rintro _ ⟨α, β, γ, δ, ε, h1, h2, h3, h4, h5, h6, rfl⟩ _ ⟨α', β', γ', δ', ε', h1', h2', h3', h4', h5', h6', rfl⟩
      s t hs ht hst
    refine ⟨s * α + t * α', s * β + t * β', s * γ + t * γ', s * δ + t * δ', s * ε + t * ε',
      by positivity, by positivity, by positivity, by positivity, by positivity, ?_, by module⟩
    linear_combination s * h6 + t * h6' + hst

lemma aff_five (f : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ) {α β γ δ ε : ℝ} (h : α + β + γ + δ + ε = 1) :
    f (α • a + β • b + γ • c + δ • d + ε • m) =
      α * f a + β * f b + γ * f c + δ * f d + ε * f m := by
  have e : ∀ z, f z = f.linear z + f 0 := fun z => by
    have := f.map_vadd 0 z; simpa using this
  rw [e (α • a + β • b + γ • c + δ • d + ε • m), e a, e b, e c, e d, e m]
  simp only [map_add, map_smul, smul_eq_mul]
  linear_combination -(f 0) * h

end QOU.MathlibExt.PL
