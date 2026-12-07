/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Tactic
import Mathlib.Data.Complex.Basic
import QOU.QuantumGroup.FormalProjectiveCayleyTower

/-!
# Branch cuts in the formal projective Cayley chart

Owner, 2026-12-07: *"See if we can do all the branch cuts etc."* Audit:
`docs/audits/2026-12-07-podles-bring-galois-connection.md` §2.

A real point of the arctan chart is a pair `p = (a, b)`, read as the complex number
`b + i a` (`toC`). The arctan law `mulC` of `FormalProjectiveCayleyTower` is complex
multiplication in this reading (`toC_mulC`), so its **first coordinate is the imaginary part of
the product**. That turns every "argument on a cut" statement into a sign condition on a
polynomial in the pair coordinates.

## Results (ring and order arithmetic; the `arg` statements are in
`QOU/Transcendental/QuantumGroup/CayleyArgWrap.lean`)

* `toC_mulC`, `mulC_fst_eq_im`: the arctan law is complex multiplication, first coordinate =
  imaginary part of the product.
* `perp_sq`: the square map `p ↦ mulC p p` (half-angle / `sqrt`) takes the same projective value
  on `p` and on its quarter turn `p⊥ = (−b, a)`; `perp_independent` shows `p, p⊥` are
  projectively distinct whenever `a² + b² ≠ 0`. So `sqrt` on the real chart is an unbranched
  two-sheeted choice; its branch points are the zeros of `a² + b²`, the Cayley poles `u = 0`,
  `v = 0` (`t = ±i`), which are also the branch points of complex `arctan` and `log`.
* `klein_vertex_two_fold`, `klein_vertex_rotation`, `klein_vertex_swap`: Klein's icosahedral
  vertex form `F(u, v) = u v (u¹⁰ + 11 u⁵ v⁵ − v¹⁰)` is fixed by the half turn `[u:v] ↦ [−v:u]`
  and picks up `ζ` under `u ↦ ζ u`, `ζ⁵ = 1`. The q-involution `u ↔ v` (`cayley_bar`) is **not**
  a symmetry: it sends `F(u, v)` to `F(u, −v)`, the other icosahedron of the compound of two.
* `klein_vertex_ne_zero_on_chart`: on every real pair `(a, b) ≠ 0`, `F(b + i a, b − i a) ≠ 0`.
  With the icosahedron oriented so that two opposite vertices sit at the Cayley poles, the real
  arctan chart meets **none** of the twelve branch points of Bring's degree-3 projection: that
  cover is unbranched over the chart. The orientation is a choice (Reading).

Ring and order arithmetic over `ℝ`, `ℂ` and a commutative ring. No measured value enters.
-/

namespace QOU.QuantumGroup.CayleyBranchCuts

open Complex QOU.QuantumGroup.FormalProjectiveCayley

/-- The pair `(a, b)` read as the complex number `b + i a`. -/
def toC (p : ℝ × ℝ) : ℂ := ⟨p.2, p.1⟩

theorem toC_mulC (p p' : ℝ × ℝ) : toC (mulC p p') = toC p * toC p' := by
  apply Complex.ext <;> simp [toC, mulC] <;> ring

/-- The first coordinate of the arctan law is the imaginary part of the product. -/
theorem mulC_fst_eq_im (p p' : ℝ × ℝ) : (mulC p p').1 = (toC p * toC p').im := by
  rw [← toC_mulC]; rfl

section Square

variable {R : Type*} [CommRing R]

/-- Quarter turn `(a, b) ↦ (−b, a)`. -/
def perp (p : R × R) : R × R := (-p.2, p.1)

/-- The square map takes `p⊥` to `−(p²)`: the same projective point. -/
theorem perp_sq (p : R × R) : mulC (perp p) (perp p) = -(mulC p p) := by
  simp only [mulC, perp, Prod.neg_mk, Prod.mk.injEq]; constructor <;> ring

/-- `p` and `p⊥` are projectively independent: their determinant is the norm `a² + b²`. -/
theorem perp_independent (p : R × R) : p.1 * (perp p).2 - p.2 * (perp p).1 = p.1 ^ 2 + p.2 ^ 2 := by
  simp only [perp]; ring

/-- On real pairs the norm vanishes only at `0`, so the square map is unbranched on the chart. -/
theorem real_norm_pos {p : ℝ × ℝ} (h : p ≠ 0) : 0 < p.1 ^ 2 + p.2 ^ 2 := by
  rcases p with ⟨a, b⟩
  by_contra hc; push_neg at hc
  have ha : a = 0 := by nlinarith [sq_nonneg a, sq_nonneg b]
  have hb : b = 0 := by nlinarith [sq_nonneg a, sq_nonneg b]
  exact h (by simp [ha, hb])

/-- Klein's icosahedral vertex form in the Cayley coordinates `[u : v]`. -/
def kleinVertex (u v : R) : R := u * v * (u ^ 10 + 11 * u ^ 5 * v ^ 5 - v ^ 10)

/-- The half turn `[u : v] ↦ [−v : u]` (`w ↦ −1/w`) is a symmetry of the vertex form. -/
theorem klein_vertex_two_fold (u v : R) : kleinVertex (-v) u = kleinVertex u v := by
  simp only [kleinVertex]; ring

/-- The q-involution `u ↔ v` carries the vertex form to its image under `v ↦ −v`
(`w ↦ −w`, the half turn about the pole axis): the other icosahedron of the compound, not a
symmetry of this one. -/
theorem klein_vertex_swap (u v : R) : kleinVertex v u = kleinVertex u (-v) := by
  simp only [kleinVertex]; ring

/-- The order-5 rotation `u ↦ ζ u` multiplies the vertex form by `ζ`. -/
theorem klein_vertex_rotation (ζ u v : R) (hζ : ζ ^ 5 = 1) :
    kleinVertex (ζ * u) v = ζ * kleinVertex u v := by
  have h10 : ζ ^ 10 = 1 := by rw [show (10 : ℕ) = 5 * 2 from rfl, pow_mul, hζ, one_pow]
  simp only [kleinVertex]
  linear_combination (u * v * u ^ 10 * ζ) * h10 + (11 * u * v * u ^ 5 * v ^ 5 * ζ) * hζ

end Square

/-- On the real chart the twelve icosahedral vertices are never hit: `F(b + i a, b − i a) ≠ 0`. -/
theorem klein_vertex_ne_zero_on_chart {p : ℝ × ℝ} (h : p ≠ 0) :
    kleinVertex (cayleyU I ((p.1 : ℂ), (p.2 : ℂ))) (cayleyV I ((p.1 : ℂ), (p.2 : ℂ))) ≠ 0 := by
  set u : ℂ := cayleyU I ((p.1 : ℂ), (p.2 : ℂ)) with hu
  have hv : cayleyV I ((p.1 : ℂ), (p.2 : ℂ)) = (starRingEnd ℂ) u := by
    simp only [hu, cayleyU, cayleyV, map_add, map_mul, Complex.conj_ofReal, Complex.conj_I]
    ring
  rw [hv]
  have hn := real_norm_pos h
  have hu0 : u ≠ 0 := by
    intro h0
    have : normSq u = p.1 ^ 2 + p.2 ^ 2 := by
      simp only [hu, cayleyU, normSq_apply, add_re, add_im, ofReal_re, ofReal_im, mul_re, mul_im,
        I_re, I_im]
      ring
    rw [h0, normSq_zero] at this; linarith
  have hcu : (starRingEnd ℂ) u ≠ 0 := (map_ne_zero _).2 hu0
  have key : ((u ^ 10 + 11 * u ^ 5 * (starRingEnd ℂ) u ^ 5 - (starRingEnd ℂ) u ^ 10)).re =
      11 * normSq u ^ 5 := by
    have e1 : u ^ 5 * (starRingEnd ℂ) u ^ 5 = ((normSq u ^ 5 : ℝ) : ℂ) := by
      rw [← mul_pow, mul_conj]; push_cast; ring
    have e2 : (starRingEnd ℂ) u ^ 10 = (starRingEnd ℂ) (u ^ 10) := by rw [map_pow]
    have e3 : (u ^ 10 - (starRingEnd ℂ) (u ^ 10)).re = 0 := by
      rw [Complex.sub_re, Complex.conj_re, sub_self]
    calc (u ^ 10 + 11 * u ^ 5 * (starRingEnd ℂ) u ^ 5 - (starRingEnd ℂ) u ^ 10).re
        = (u ^ 10 - (starRingEnd ℂ) (u ^ 10)).re + (11 * (u ^ 5 * (starRingEnd ℂ) u ^ 5)).re := by
          rw [e2]; simp only [sub_re, add_re, mul_assoc]; ring
      _ = 11 * normSq u ^ 5 := by
          rw [e3, e1, zero_add, show (11 : ℂ) = ((11 : ℝ) : ℂ) by norm_num, ← ofReal_mul,
            ofReal_re]
  have hpos : 0 < normSq u := normSq_pos.2 hu0
  have hne : (u ^ 10 + 11 * u ^ 5 * (starRingEnd ℂ) u ^ 5 - (starRingEnd ℂ) u ^ 10) ≠ 0 := by
    intro h0; rw [h0, zero_re] at key; nlinarith [pow_pos hpos 5]
  simp only [kleinVertex]
  exact mul_ne_zero (mul_ne_zero hu0 hcu) hne

end QOU.QuantumGroup.CayleyBranchCuts
