import QOU.Nuclear.FiveTwoUnitCubic

/-!
# The 5₂ envelope instance: the algebra of the unit cubic's pair

**Algebraic part, moved out of `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance`**
(per-theorem transcendental strangler, milestone `qou-tnz0`; `skills/local/qou-lean-rules.md`
§7e). Every declaration keeps its old name and namespace.

In the source file these were stated along the arc, at `t = realRootPath φ`,
`c = cos φ`, `β = pairBeta φ = t − 2c`, `γ = pairGamma φ = t² − 2ct + 2c + 1` and
`pairDisc φ = β² − 4γ`. None of them uses anything about the arc beyond
`unitCubic c t = 0`, `0 < t < 1`, `c ≤ 1`, and (at the endpoint `φ = π`) `c = −1`. So each
is stated here for a root `t` of the unit cubic at a parameter `c`, with `β`, `γ` and the
discriminant written out. The Transcendental file applies them at the arc; since
`pairBeta`, `pairGamma` and `pairDisc` unfold to exactly these expressions, the application
needs no rewriting.

* `pairGamma_pos`, `pairBeta_pos` — `γ > 0` always, `β > 0` once the discriminant is
  non-negative;
* `pairDisc_mul_eq_collQuartic`, `strictMonoOn_collQuartic` — the discriminant times
  `t²(t−1)²` is the collision quartic `E t = t⁴ − 2t³ + 7t² − 6t + 1`, and `E` is strictly
  increasing on `[1/2, ∞)`. The monotonicity was proved by the derivative; here it is the
  factorisation `E = w² + 6w + 1`, `w = t² − t`, with `w` increasing above `1/2`;
* `realRootPath_pi_cubic`, `realRootPath_pi_gt`, `pairBeta_pi`, `pairGamma_pi_rel`,
  `pairDisc_pi_pos` — the endpoint `c = −1`: the pair is real there. No numeric value of
  `t` is used;
* `one_sub_ne_zero_of_mem_notCut` — `1 − w ≠ 0` off the cut `{Im w ≠ 0 ∨ Re w < 1}`.

-- Ref: [leitner2026] bean qou-trns
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle

open Set

/-- `w ∈ notCut → 1 − w ≠ 0`. `notCut = {w | w.im ≠ 0 ∨ w.re < 1}` excludes `w = 1` — that
point has `Im = 0` and `Re = 1`, failing both disjuncts. -/
theorem one_sub_ne_zero_of_mem_notCut {w : ℂ} (h : w.im ≠ 0 ∨ w.re < 1) : (1 : ℂ) - w ≠ 0 := by
  intro hz
  have hw : w = 1 := by linear_combination -hz
  rw [hw] at h
  rcases h with h | h <;> simp at h

/-- **`γ > 0`**: `t·γ = 1` (`gamma_rel`) with `t > 0`. -/
theorem pairGamma_pos {c t : ℝ} (ht0 : 0 < t) (hp : unitCubic c t = 0) :
    0 < t ^ 2 - 2 * c * t + 2 * c + 1 := by
  have hγ := gamma_rel hp
  nlinarith [hγ, ht0]

/-- **`β > 0` once the discriminant is non-negative**, hence both real roots negative.

If `β ≤ 0` then `2c ≥ t > 0`, so `β² = (2c−t)² ≤ (2−t)²` using `c ≤ 1`; and
`4γ = 4/t > 4 > (2−t)²` for `t ∈ (0,1)`. So `β² − 4γ < 0`, against the hypothesis. -/
theorem pairBeta_pos {c t : ℝ} (hc : c ≤ 1) (ht0 : 0 < t) (ht1 : t < 1)
    (hp : unitCubic c t = 0)
    (h : 0 ≤ (t - 2 * c) ^ 2 - 4 * (t ^ 2 - 2 * c * t + 2 * c + 1)) :
    0 < t - 2 * c := by
  by_contra hb
  push_neg at hb
  have hγ := gamma_rel hp
  nlinarith [hγ, ht0, ht1, hc, hb, sq_nonneg (t - 1)]

/-! ### The collision quartic -/

/-- `E t = t⁴ − 2t³ + 7t² − 6t + 1`, the quartic the discriminant reduces to. -/
noncomputable def collQuartic (t : ℝ) : ℝ := t ^ 4 - 2 * t ^ 3 + 7 * t ^ 2 - 6 * t + 1

/-- **The reduction.** A consequence of `unitCubic c t = 0` alone. -/
theorem pairDisc_mul_eq_collQuartic {c t : ℝ} (hp : unitCubic c t = 0) :
    ((t - 2 * c) ^ 2 - 4 * (t ^ 2 - 2 * c * t + 2 * c + 1)) * t ^ 2 * (t - 1) ^ 2
      = collQuartic t := by
  unfold unitCubic at hp
  unfold collQuartic
  -- quotient of `LHS − RHS` by the cubic, computed rather than guessed
  linear_combination (-2 * c * t ^ 2 + 2 * c * t - 3 * t ^ 3 + 6 * t ^ 2 - 5 * t + 1) * hp

/-- **`E` is strictly increasing above `1/2`.** `E = w² + 6w + 1` with `w = t² − t`;
`w` is strictly increasing on `[1/2, ∞)` (`w b − w a = (b − a)(a + b − 1)`) and
`w ≥ −1/4 > −3`, where `w ↦ w² + 6w + 1` is increasing. -/
theorem strictMonoOn_collQuartic : StrictMonoOn collQuartic (Ici (1 / 2 : ℝ)) := by
  intro a ha b hb hab
  simp only [mem_Ici] at ha hb
  have hE : collQuartic b - collQuartic a
      = ((b ^ 2 - b) - (a ^ 2 - a)) * ((a ^ 2 - a) + (b ^ 2 - b) + 6) := by
    unfold collQuartic; ring
  have hw : (b ^ 2 - b) - (a ^ 2 - a) = (b - a) * (a + b - 1) := by ring
  have h2 : 0 < (b ^ 2 - b) - (a ^ 2 - a) := by
    rw [hw]; exact mul_pos (by linarith) (by linarith)
  have h3 : 0 < (a ^ 2 - a) + (b ^ 2 - b) + 6 := by
    nlinarith [sq_nonneg (a - 1 / 2), sq_nonneg (b - 1 / 2)]
  have := mul_pos h2 h3
  linarith

/-! ### The endpoint `c = −1` (`φ = π`), from the cubic alone

Everything needed at the endpoint follows from `t³ + 2t² − t − 1 = 0` and `0 < t < 1`
by pure algebra; no numeric value of `t = 2cos(π/7) − 1` is used. -/

theorem realRootPath_pi_cubic {c t : ℝ} (hc : c = -1) (hp : unitCubic c t = 0) :
    t ^ 3 + 2 * t ^ 2 - t - 1 = 0 := by
  unfold unitCubic at hp
  rw [hc] at hp
  linarith [hp]

/-- `t² + t − 1 > 0` at the endpoint, i.e. `t > (√5−1)/2`. If `t² ≤ 1 − t` then
`t³ ≤ t − t²`, while the cubic gives `t³ = 1 + t − 2t²`; together they force
`t² ≥ 1`, against `t < 1`. -/
theorem realRootPath_pi_gt {c t : ℝ} (hc : c = -1) (hp : unitCubic c t = 0)
    (ht0 : 0 < t) (ht1 : t < 1) : 0 < t ^ 2 + t - 1 := by
  have h := realRootPath_pi_cubic hc hp
  nlinarith [h, ht0, ht1]

theorem pairBeta_pi {c t : ℝ} (hc : c = -1) : t - 2 * c = t + 2 := by
  rw [hc]; ring

theorem pairGamma_pi_rel {c t : ℝ} (hp : unitCubic c t = 0) :
    t * (t ^ 2 - 2 * c * t + 2 * c + 1) = 1 := gamma_rel hp

/-- **The pair is real at the endpoint.** `t·(t+2)² − 4 = 2t² + 5t − 3` after
substituting the cubic, and that is positive for `t > 1/2`, which `realRootPath_pi_gt`
supplies. -/
theorem pairDisc_pi_pos {c t : ℝ} (hc : c = -1) (hp : unitCubic c t = 0)
    (ht0 : 0 < t) (ht1 : t < 1) :
    0 < (t - 2 * c) ^ 2 - 4 * (t ^ 2 - 2 * c * t + 2 * c + 1) := by
  have hcub := realRootPath_pi_cubic hc hp
  have hgt := realRootPath_pi_gt hc hp ht0 ht1
  have hγ := gamma_rel hp
  rw [hc] at hγ ⊢
  nlinarith [hcub, ht0, hgt, hγ]

end QOU.QBeta.FiveTwoDeformedSaddle
