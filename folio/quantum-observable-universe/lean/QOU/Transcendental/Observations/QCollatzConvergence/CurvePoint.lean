import QOU.Observations.QCollatzCurve
import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-!
# The curve and its weight

For `|u| = 1` let `q(u) + 1 = (420 u + 159 - 134 u⁻¹ - 45 u⁻²) / 400`. The parameter here is
`v = u⁻¹`, and `q + 1 = phi v / v`. With `x = Re u`, the sign of `d = (1 - x)(x + 3/5)` says whether the
point lies in the outer or the inner region (`curve_sides`). The weight `wt` has modulus `4 |d|`.

Archimedean step: T3 `curve_facts`.
-/

open Complex

namespace QOU.Transcendental.Observations.QCollatz

/-- `v` times the curve. -/
noncomputable def phi (v : ℂ) : ℂ := (420 + 159 * v - 134 * v ^ 2 - 45 * v ^ 3) / 400

/-- The weight that vanishes where the curve crosses from one region to the other. -/
noncomputable def wt (v : ℂ) : ℂ := (1 - v) ^ 2 * (1 + 6 / 5 * v + v ^ 2)

/-- What the later steps need to know about a point of the curve. -/
theorem curve_facts (v : ℂ) (hv : ‖v‖ = 1) : ∃ (q : ℂ) (r s d : ℝ), q = phi v / v - 1 ∧
    r = ‖q + 1‖ ∧ s = ‖q ^ 2 + q + 1‖ ∧ ‖wt v‖ = 4 * |d| ∧
    d ≤ 16 / 25 ∧ -(4 / 5) ≤ d ∧ r ^ 2 ≤ 4 ∧ (0 < d → 1 + d ≤ r ^ 2 ∧ s ^ 2 + d ≤ r ^ 2) ∧
      (d < 0 → r ^ 2 + -d ≤ 1 ∧ r ^ 2 + -d ≤ s ^ 2) := by
  obtain ⟨x, y⟩ := v
  have hxy : x ^ 2 + y ^ 2 = 1 := by
    have : ‖(⟨x, y⟩ : ℂ)‖ ^ 2 = 1 := by rw [hv]; norm_num
    rw [← normSq_eq_norm_sq, normSq_apply] at this; simp at this; nlinarith
  have phi_div : phi ⟨x, y⟩ / ⟨x, y⟩
      = ⟨(102 + 143 * x - 45 * x ^ 2) / 200, -(y * (277 + 45 * x) / 200)⟩ := by
    have h0 : (⟨x, y⟩ : ℂ) ≠ 0 := by
      intro e; have := congrArg normSq e; simp [normSq_apply] at this; nlinarith
    have hy : y ^ 2 = 1 - x ^ 2 := by linarith
    have h1 : (⟨x, y⟩ : ℂ) = x + y * I := by apply Complex.ext <;> simp
    have h2 : (⟨(102 + 143 * x - 45 * x ^ 2) / 200, -(y * (277 + 45 * x) / 200)⟩ : ℂ)
        = ((102 + 143 * x - 45 * x ^ 2) / 200 : ℂ) - (y * (277 + 45 * x) / 200 : ℂ) * I := by
      have : ((102 + 143 * x - 45 * x ^ 2) / 200 : ℂ) - (y * (277 + 45 * x) / 200 : ℂ) * I
          = (((102 + 143 * x - 45 * x ^ 2) / 200 : ℝ) : ℂ)
            + ((-(y * (277 + 45 * x) / 200) : ℝ) : ℂ) * I := by push_cast; ring
      rw [this]; apply Complex.ext <;> simp [pow_two]
    rw [div_eq_iff h0, h2, h1, phi]
    have hy' : (y : ℂ) ^ 2 = 1 - (x : ℂ) ^ 2 := by exact_mod_cast hy
    have hy3 : (y : ℂ) ^ 3 = (1 - (x : ℂ) ^ 2) * y := by rw [← hy']; ring
    have hI3 : I ^ 3 = -I := by rw [pow_succ, I_sq]; ring
    ring_nf
    simp only [I_sq, hI3, hy', hy3]
    ring
  have norm_wt : ‖wt ⟨x, y⟩‖ = 4 * |(1 - x) * (x + 3 / 5)| := by
    have hy : y ^ 2 = 1 - x ^ 2 := by linarith
    have a : ‖(1 - ⟨x, y⟩ : ℂ)‖ ^ 2 = 2 * (1 - x) := by
      rw [← normSq_eq_norm_sq, normSq_apply]; simp; nlinarith
    have b : ‖(1 + 6 / 5 * ⟨x, y⟩ + ⟨x, y⟩ ^ 2 : ℂ)‖ = 2 * |x + 3 / 5| := by
      have e : (1 + 6 / 5 * ⟨x, y⟩ + ⟨x, y⟩ ^ 2 : ℂ) = ⟨x, y⟩ * ((2 * (x + 3 / 5) : ℝ) : ℂ) := by
        apply Complex.ext
        · simp [pow_two]; nlinarith
        · simp [pow_two]; ring
      have n1 : ‖(⟨x, y⟩ : ℂ)‖ = 1 := by
        have : ‖(⟨x, y⟩ : ℂ)‖ ^ 2 = 1 := by
          rw [← normSq_eq_norm_sq, normSq_apply]; simp; nlinarith
        exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero).1 this
      rw [e, norm_mul, n1, one_mul, norm_real, Real.norm_eq_abs, abs_mul, abs_two]
    have hx : 0 ≤ 1 - x := by nlinarith [sq_nonneg y]
    rw [wt, norm_mul, norm_pow, a, b, abs_mul, abs_of_nonneg hx]; ring
  obtain ⟨a, ha⟩ : ∃ a, a = (102 + 143 * x - 45 * x ^ 2) / 200 := ⟨_, rfl⟩
  obtain ⟨b, hb⟩ : ∃ b, b = y * (277 + 45 * x) / 200 := ⟨_, rfl⟩
  have e : phi ⟨x, y⟩ / ⟨x, y⟩ = ⟨a, -b⟩ := by rw [phi_div, ha, hb]
  have r2 : ‖(⟨a, -b⟩ - 1 + 1 : ℂ)‖ ^ 2 = a ^ 2 + b ^ 2 := by
    rw [sub_add_cancel, ← normSq_eq_norm_sq, normSq_apply]; ring
  have s2 : ‖((⟨a, -b⟩ - 1) ^ 2 + (⟨a, -b⟩ - 1) + 1 : ℂ)‖ ^ 2
      = (a ^ 2 - b ^ 2 - a + 1) ^ 2 + (2 * a * b - b) ^ 2 := by
    rw [← normSq_eq_norm_sq, normSq_apply]; simp [pow_two]; ring
  obtain ⟨c1, c2, c3, c4, c5⟩ := QOU.Observations.QCollatz.curve_sides x y (200 * a) (200 * b)
    (40000 * (a ^ 2 + b ^ 2))
    (1600000000 * ((a ^ 2 - b ^ 2 - a + 1) ^ 2 + (2 * a * b - b) ^ 2)) (5 * ((1 - x) * (x + 3 / 5)))
    hxy (by rw [ha]; ring) (by rw [hb]; ring) (by ring) (by ring) (by ring)
  refine ⟨⟨a, -b⟩ - 1, _, _, (1 - x) * (x + 3 / 5), by rw [e], rfl, rfl, norm_wt, ?_⟩
  rw [r2, s2]
  refine ⟨by linarith, by linarith, by linarith, fun h0 => ?_, fun h0 => ?_⟩
  · obtain ⟨k1, k2⟩ := c4 (by linarith)
    constructor <;> linarith
  · obtain ⟨k1, k2⟩ := c5 (by linarith)
    constructor <;> linarith

end QOU.Transcendental.Observations.QCollatz
