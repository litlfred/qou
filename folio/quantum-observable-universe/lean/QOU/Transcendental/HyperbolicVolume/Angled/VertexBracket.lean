import QOU.Core.AngledGluingWalk
import QOU.Transcendental.HyperbolicVolume.Angled.Statement

/-!
# Shapes from the ideal vertices

For two vectors `u, v` let `bracket u v = u₀ v₁ - u₁ v₀`. The brackets of the ideal vertices of a
placed ideal tetrahedron are not `0`, and their cross ratios are the shape parameters.

Archimedean step: T3 shape_bracket
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Archimedean.IdealPoincare
open QOU.Core.MobiusDivisionRing QOU.Core.QuaternionPoincare

/-- The area form on the plane. -/
def bracket {R : Type*} [CommRing R] (u v : Fin 2 → R) : R := u 0 * v 1 - u 1 * v 0

/-- **The brackets of the vertices give the shape**: with `a, b` the vertices that follow `k` in
the link of `v`, the shape at the edge `{v, b}` is `-[b, k][v, a] / ([a, b][v, k])`. -/
theorem shape_bracket {n : ℕ} {p : Fin n × Fin 3 → ℝ} {i : Fin n} (h0 : ∀ c, 0 < p (i, c))
    (hs : p (i, 0) + p (i, 1) + p (i, 2) = Real.pi) (g : SL2C) (t : ℝ) :
    let W := fun m m' => bracket (stdVertexOf g t (p (i, 0)) (p (i, 2)) m)
      (stdVertexOf g t (p (i, 0)) (p (i, 2)) m')
    (∀ m m', m ≠ m' → W m m' ≠ 0) ∧ ∀ v k, v ≠ k →
      shape p (i, edgeLabel v (rotFace v (rotFace v k))) *
        (W (rotFace v k) (rotFace v (rotFace v k)) * W v k) =
        -(W (rotFace v (rotFace v k)) k * W v (rotFace v k)) := by
  intro W
  let x : Fin 4 → Fin 2 → ℂ := fun m => if m = 0 then ![1, 0] else
    ![Complex.exp ((![0, t, t + 2 * p (i, 2), t + 2 * p (i, 2) + 2 * p (i, 0)] m : ℝ) *
      Complex.I), 1]
  have hW : ∀ m m', W m m' = bracket (x m) (x m') := fun m m' => by
    have hd := sl_det g
    simp only [W, bracket, stdVertexOf, sl_mulVec_zero, sl_mulVec_one]
    linear_combination (x m 0 * x m' 1 - x m 1 * x m' 0) * hd
  set A := Complex.exp (p (i, 0) * Complex.I) with hA
  set C := Complex.exp (p (i, 2) * Complex.I) with hC
  set T := Complex.exp (t * Complex.I) with hT
  have A0 : A ≠ 0 := Complex.exp_ne_zero _
  have C0 : C ≠ 0 := Complex.exp_ne_zero _
  have T0 : T ≠ 0 := Complex.exp_ne_zero _
  have hB : Complex.exp (p (i, 1) * Complex.I) = -(A * C)⁻¹ := by
    rw [eq_neg_iff_add_eq_zero, hA, hC, ← Complex.exp_add, ← Complex.exp_neg]
    have : (p (i, 1) : ℂ) * Complex.I =
        Real.pi * Complex.I + -(p (i, 0) * Complex.I + p (i, 2) * Complex.I) := by
      rw [← hs]
      push_cast
      ring
    rw [this, Complex.exp_add, Complex.exp_pi_mul_I]
    ring
  have hsin : ∀ c, (Real.sin (p (i, c)) : ℂ) = ((Complex.exp (p (i, c) * Complex.I))⁻¹ -
      Complex.exp (p (i, c) * Complex.I)) * Complex.I / 2 := fun c => by
    rw [Complex.ofReal_sin, Complex.sin, ← Complex.exp_neg, neg_mul]
  have hpos : ∀ c, (Real.sin (p (i, c)) : ℂ) ≠ 0 := fun c => by
    have h1 := h0 0
    have h2 := h0 1
    have h3 := h0 2
    exact_mod_cast (Real.sin_pos_of_pos_of_lt_pi (h0 c) (by
      fin_cases c <;> simp <;> linarith)).ne'
  have s0 := hsin 0
  have s1 := hsin 1
  have s2 := hsin 2
  rw [← hA] at s0
  rw [hB] at s1
  rw [← hC] at s2
  have a1 : A ^ 2 - 1 ≠ 0 := fun h => hpos 0 (by
    rw [s0]
    field_simp
    linear_combination -Complex.I * h)
  have c1 : C ^ 2 - 1 ≠ 0 := fun h => hpos 2 (by
    rw [s2]
    field_simp
    linear_combination -Complex.I * h)
  have b1 : A ^ 2 * C ^ 2 - 1 ≠ 0 := fun h => hpos 1 (by
    rw [s1]
    field_simp
    linear_combination -Complex.I * h)
  have z0 : shape p (i, 0) * (C ^ 2 - 1) = A ^ 2 * C ^ 2 - 1 := by
    change ((Real.sin (p (i, 1)) / Real.sin (p (i, 2)) : ℝ) : ℂ) * A * _ = _
    rw [Complex.ofReal_div, s1, s2]
    have : 1 - C ^ 2 ≠ 0 := fun h => c1 (by linear_combination -h)
    field_simp
    ring
  have z1 : shape p (i, 1) * (C ^ 2 * (A ^ 2 - 1)) = -(C ^ 2 - 1) := by
    change ((Real.sin (p (i, 2)) / Real.sin (p (i, 0)) : ℝ) : ℂ) *
      Complex.exp (p (i, 1) * Complex.I) * _ = _
    rw [Complex.ofReal_div, s2, s0, hB]
    have : 1 - A ^ 2 ≠ 0 := fun h => a1 (by linear_combination -h)
    field_simp
    ring
  have z2 : shape p (i, 2) * (A ^ 2 * C ^ 2 - 1) = C ^ 2 * (A ^ 2 - 1) := by
    change ((Real.sin (p (i, 0)) / Real.sin (p (i, 1)) : ℝ) : ℂ) * C * _ = _
    rw [Complex.ofReal_div, s0, s1]
    have h2 : (-(A * C)⁻¹)⁻¹ - -(A * C)⁻¹ = -((A ^ 2 * C ^ 2 - 1) / (A * C)) := by
      field_simp
      ring
    rw [h2]
    field_simp
    ring
  have x0 : x 0 = ![1, 0] := rfl
  have x1 : x 1 = ![T, 1] := rfl
  have x2 : x 2 = ![T * C ^ 2, 1] := by
    have : Complex.exp ((t + 2 * p (i, 2) : ℝ) * Complex.I) = T * C ^ 2 := by
      rw [hT, hC, ← Complex.exp_nat_mul, ← Complex.exp_add]
      push_cast
      ring_nf
    rw [← this]
    rfl
  have x3 : x 3 = ![T * C ^ 2 * A ^ 2, 1] := by
    have : Complex.exp ((t + 2 * p (i, 2) + 2 * p (i, 0) : ℝ) * Complex.I) =
        T * C ^ 2 * A ^ 2 := by
      rw [hT, hC, hA, ← Complex.exp_nat_mul, ← Complex.exp_nat_mul, ← Complex.exp_add,
        ← Complex.exp_add]
      push_cast
      ring_nf
    rw [← this]
    rfl
  have w : ∀ j k, W (Fin.succ j) (Fin.succ k) = x (Fin.succ j) 0 - x (Fin.succ k) 0 := by
    intro j k
    rw [hW]
    fin_cases j <;> fin_cases k <;> simp [bracket, x1, x2, x3]
  have w0 : ∀ j : Fin 3, W 0 (Fin.succ j) = 1 ∧ W (Fin.succ j) 0 = -1 := fun j => by
    rw [hW, hW, x0]
    fin_cases j <;> simp [bracket, x1, x2, x3]
  have e1 : x 1 0 = T := by rw [x1]; rfl
  have e2 : x 2 0 = T * C ^ 2 := by rw [x2]; rfl
  have e3 : x 3 0 = T * C ^ 2 * A ^ 2 := by rw [x3]; rfl
  have w12 : W 1 2 = -(T * (C ^ 2 - 1)) := (w 0 1).trans (by simp [e1, e2]; ring)
  have w21 : W 2 1 = T * (C ^ 2 - 1) := (w 1 0).trans (by simp [e1, e2]; ring)
  have w13 : W 1 3 = -(T * (A ^ 2 * C ^ 2 - 1)) := (w 0 2).trans (by simp [e1, e3]; ring)
  have w31 : W 3 1 = T * (A ^ 2 * C ^ 2 - 1) := (w 2 0).trans (by simp [e1, e3]; ring)
  have w23 : W 2 3 = -(T * C ^ 2 * (A ^ 2 - 1)) := (w 1 2).trans (by simp [e2, e3]; ring)
  have w32 : W 3 2 = T * C ^ 2 * (A ^ 2 - 1) := (w 2 1).trans (by simp [e2, e3]; ring)
  have w01 : W 0 1 = 1 := (w0 0).1
  have w02 : W 0 2 = 1 := (w0 1).1
  have w03 : W 0 3 = 1 := (w0 2).1
  have w10 : W 1 0 = -1 := (w0 0).2
  have w20 : W 2 0 = -1 := (w0 1).2
  have w30 : W 3 0 = -1 := (w0 2).2
  clear_value W
  constructor
  · intro m m' h
    fin_cases m <;> fin_cases m' <;> first
      | exact absurd rfl h
      | simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, w01, w02, w03, w10, w20, w30, w12,
          w21, w13, w31, w23, w32]
        simp [T0, C0, a1, b1, c1]
  · intro v k h
    fin_cases v <;> fin_cases k <;> first
      | exact absurd rfl h
      | simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, rotFace, edgeLabel,
          Matrix.cons_val]
        simp only [w01, w02, w03, w10, w20, w30, w12, w21, w13, w31, w23, w32]
        first
          | linear_combination T * z0
          | linear_combination -T * z0
          | linear_combination T * z1
          | linear_combination -T * z1
          | linear_combination T * z2
          | linear_combination -T * z2

end QOU.HyperbolicVolume.Angled
