/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.GeodesicHermitianForm

/-!
# QOU.Core.HermFormBoundary — a geodesic-plane form is fixed by its values at infinity

A geodesic-plane form `H = (A, β, D)` restricts to the sphere at infinity as the Hermitian
form `Q_H(u, v) = A N(u) + 2 Re(β̄ u v̄) + D N(v)` on pairs of horizontal quaternions
(`HermForm.evalPair`). This file proves:

* `evalPair_pull`: **the boundary transformation law**
  `Q_{g*Hg}(u, v) = Q_H(a u + b v, c u + d v)` for horizontal entries;
* `eval_smul_eq_smul_of_evalPair`: if `μ Q_{H'} = λ Q_H` on the boundary then
  `μ F_{H'} = λ F_H`
  on all of `H³`, over an ordered ring (where `2` cancels): the boundary circle together
  with its two sides determines the half-spaces.

Ring-first: a commutative ring, horizontality as a hypothesis.

-- Ref: [beardon1983] §4.3 (Hermitian matrices and circles in the extended plane)
-/

namespace QOU.Core.GeodesicHermitianForm

open Quaternion

variable {R : Type*} [CommRing R]

namespace HermForm

/-- **The boundary transformation law** `Q_{g*Hg}(u, v) = Q_H(a u + b v, c u + d v)`. -/
theorem evalPair_pull (H : HermForm R) {a b c d u v : ℍ[R]} (ha : Horiz a) (hb : Horiz b)
    (hc : Horiz c) (hd : Horiz d) (hβ : Horiz H.β) (hu : Horiz u) (hv : Horiz v) :
    (H.pull a b c d).evalPair u v = H.evalPair (a * u + b * v) (c * u + d * v) := by
  obtain ⟨A, β, D⟩ := H
  obtain ⟨a0, a1, a2, a3⟩ := a
  obtain ⟨b0, b1, b2, b3⟩ := b
  obtain ⟨c0, c1, c2, c3⟩ := c
  obtain ⟨d0, d1, d2, d3⟩ := d
  obtain ⟨β0, β1, β2, β3⟩ := β
  obtain ⟨u0, u1, u2, u3⟩ := u
  obtain ⟨v0, v1, v2, v3⟩ := v
  simp only [Horiz] at ha hb hc hd hβ hu hv
  obtain ⟨rfl, rfl⟩ := ha
  obtain ⟨rfl, rfl⟩ := hb
  obtain ⟨rfl, rfl⟩ := hc
  obtain ⟨rfl, rfl⟩ := hd
  obtain ⟨rfl, rfl⟩ := hβ
  obtain ⟨rfl, rfl⟩ := hu
  obtain ⟨rfl, rfl⟩ := hv
  simp only [evalPair, pull, normSq_def', re_mul, imI_mul, imJ_mul, imK_mul, re_add,
    imI_add, imJ_add, imK_add, re_star, imI_star, imJ_star, imK_star, re_smul, imI_smul,
    imJ_smul, imK_smul, smul_eq_mul]
  ring

/-- The horizontal unit `i`. -/
def unitI : ℍ[R] := ⟨0, 1, 0, 0⟩

theorem horiz_one : Horiz (1 : ℍ[R]) := ⟨rfl, rfl⟩
theorem horiz_zero : Horiz (0 : ℍ[R]) := ⟨rfl, rfl⟩
theorem horiz_unitI : Horiz (unitI : ℍ[R]) := ⟨rfl, rfl⟩

section Order

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **A geodesic-plane form is fixed by its boundary values**: if `μ Q_{H'} = λ Q_H` on
horizontal pairs then `μ F_{H'} = λ F_H` everywhere. -/
theorem eval_smul_eq_smul_of_evalPair {H H' : HermForm R} (hβ : Horiz H.β) (hβ' : Horiz H'.β)
    (μ l : R)
    (h : ∀ u v : ℍ[R], Horiz u → Horiz v → μ * H'.evalPair u v = l * H.evalPair u v)
    (w : ℍ[R]) : μ * H'.eval w = l * H.eval w := by
  obtain ⟨A, β, D⟩ := H
  obtain ⟨A', β', D'⟩ := H'
  obtain ⟨β0, β1, β2, β3⟩ := β
  obtain ⟨β0', β1', β2', β3'⟩ := β'
  simp only [Horiz] at hβ hβ'
  obtain ⟨rfl, rfl⟩ := hβ
  obtain ⟨rfl, rfl⟩ := hβ'
  have h10 := h 1 0 horiz_one horiz_zero
  have h01 := h 0 1 horiz_zero horiz_one
  have h11 := h 1 1 horiz_one horiz_one
  have hi1 := h unitI 1 horiz_unitI horiz_one
  simp only [evalPair, unitI, normSq_def', re_mul, re_star,
    imI_star, imJ_star, imK_star, re_one, imI_one, imJ_one, imK_one, re_zero, imI_zero,
    imJ_zero, imK_zero, star_one, star_zero, mul_one, mul_zero] at h10 h01 h11 hi1
  have e0 : μ * β0' = l * β0 := by
    have : (2 : R) * (μ * β0') = 2 * (l * β0) := by linear_combination h11 - h10 - h01
    exact mul_left_cancel₀ two_ne_zero this
  have e1 : μ * β1' = l * β1 := by
    have : (2 : R) * (μ * β1') = 2 * (l * β1) := by linear_combination hi1 - h10 - h01
    exact mul_left_cancel₀ two_ne_zero this
  simp only [eval, normSq_def', re_mul, re_star, imI_star, imJ_star, imK_star]
  linear_combination (w.re ^ 2 + w.imI ^ 2 + w.imJ ^ 2 + w.imK ^ 2) * h10 + h01 +
    2 * w.re * e0 + 2 * w.imI * e1

end Order

end HermForm

end QOU.Core.GeodesicHermitianForm
