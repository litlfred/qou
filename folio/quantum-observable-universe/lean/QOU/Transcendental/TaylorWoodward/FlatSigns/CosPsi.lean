/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.EdgeMove
import QOU.Transcendental.TaylorWoodward.FlatTurning

set_option autoImplicit false

/-!
# The sign of the oscillation

The phase measured from the turning point differs from the phase of the tetrahedron by a multiple of `π`, given by the
labels.
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt TurningPoint EdgeSpace

noncomputable section

variable {p q r σ : ℝ}

/-- the phase at the `n`-th step -/
theorem cos_psi (hp : p = 1 ∨ p = -1) (hq : q = 1 ∨ q = -1) (hr : r = 1 ∨ r = -1) (ne : ¬(p = 1 ∧ q = 1 ∧ r = 1)) {x f a b c d m : ℕ}
    (hm : foldTwice p q r ((x : ℝ), (f : ℝ), (a : ℝ), (b : ℝ), (c : ℝ), (d : ℝ)) = 4 * m) {h : ℝ} (h0 : 0 < h) (n : ℕ) :
    (-1) ^ m * p ^ n * Real.cos (phase (shift (Lab.pos h (x, f, a, b, c, d)) (-(q * r) * (n * (2 * h)))) / (2 * h) + Real.pi / 4) =
      Real.cos (psi p q r (-(q * r)) h (Lab.pos h (x, f, a, b, c, d)) (n * (2 * h)) - Real.pi / 4) := by
  set P := phase (shift (Lab.pos h (x, f, a, b, c, d)) (-(q * r) * (n * (2 * h)))) / (2 * h) with hP
  have hS : foldSum p q r (Lab.pos h (x, f, a, b, c, d)) / (2 * h) = m + foldTwice p q r (1, 1, 1, 1, 1, 1) / 4 := by
    have := foldTwice_pos (p := p) (q := q) (r := r) h x f a b c d
    rw [hm] at this
    rw [foldSum, show Lab.pos h (x, f, a, b, c, d) = (len h x, len h f, len h a, len h b, len h c, len h d) from rfl, this]
    have := h0.ne'
    field_simp
    ring
  have e1 : psi p q r (-(q * r)) h (Lab.pos h (x, f, a, b, c, d)) (n * (2 * h)) = -(p * (q * r)) * (P - Real.pi * (m + foldTwice p q r (1, 1, 1, 1, 1, 1) / 4)) + half p * Real.pi * n := by
    rw [psi, ← hP, mul_div_assoc Real.pi, hS]
    field_simp
  rw [e1]
  have pn : ∀ z : ℝ, p ^ n * Real.cos z = Real.cos (z + half p * Real.pi * n) := fun z => by
    rcases hp with rfl | rfl
    · simp [half]
    · rw [show half (-1 : ℝ) * Real.pi * n = n * Real.pi by norm_num [half]; ring, Real.cos_add_nat_mul_pi]
  have pn' : ∀ z : ℝ, p ^ n * Real.cos z = Real.cos (z - half p * Real.pi * n) := fun z => by
    rcases hp with rfl | rfl
    · simp [half]
    · rw [show half (-1 : ℝ) * Real.pi * n = n * Real.pi by norm_num [half]; ring, Real.cos_sub_nat_mul_pi]
  have mm : ∀ z : ℝ, (-1) ^ m * Real.cos z = Real.cos (z - m * Real.pi) := fun z => (Real.cos_sub_nat_mul_pi z m).symm
  rcases foldTwice_one hp hq hr ne with ⟨s, f1⟩ | ⟨s, f1⟩
  · rw [s, f1, mul_assoc, pn', mm, ← Real.cos_neg, ← Real.cos_add_two_pi]
    congr 1; ring
  · rw [s, f1, mul_assoc, pn, mm, ← Real.cos_sub_two_pi]
    congr 1; ring

end

end QOU.TaylorWoodward
