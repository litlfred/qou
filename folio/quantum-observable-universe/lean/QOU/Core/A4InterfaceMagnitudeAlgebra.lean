import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

/-!
# Algebraic half of `QOU.Transcendental.MassTheory.A4InterfaceMagnitude`

Per-theorem strangler (shard S2): the declarations below are algebraic (no limit, no
analytic function, no completion) and were moved out of `QOU.Transcendental.MassTheory.A4InterfaceMagnitude`
unchanged, in the same namespace, so every downstream name still resolves.
-/

namespace QOU.MassTheory.A4InterfaceMagnitude

/-- The determinant `det(I + G)` for the ⁴He `[1⁴]` complete-graph exchange matrix `G`
whose EXACT spectrum is `{±√5, ±1}` (derived in #3924, probe
`b4-slater-antisymmetrizer-exchange-sign`): with per-pair bond magnitude `m`, the
eigenvalues of `G` are `{±m√5, ±m}` and

  `det(I + G) = (1 + m√5)(1 − m√5)(1 + m)(1 − m) = (1 − 5m²)(1 − m²)`. -/
noncomputable def detG (m : ℝ) : ℝ := (1 - 5 * m ^ 2) * (1 - m ^ 2)

/-- Polynomial normal form `det(I + G) = 1 − 6m² + 5m⁴`. -/
theorem detG_expand (m : ℝ) : detG m = 1 - 6 * m ^ 2 + 5 * m ^ 4 := by
  unfold detG; ring

/-! ### Positivity region and the derived ceiling `m < 1/√5` -/
/-- **Physical region.**  For `0 < m` with `5m² < 1` (i.e. `m < 1/√5`), the determinant is
strictly between `0` and `1`.  `0 < det` is physicality; `det < 1` makes `b₄ = −ln det`
strictly positive (an attractive/binding contribution). -/
theorem detG_mem_Ioo (m : ℝ) (hm : 0 < m) (hceil : 5 * m ^ 2 < 1) :
    0 < detG m ∧ detG m < 1 := by
  have hm2 : 0 < m ^ 2 := by positivity
  have h1 : 0 < 1 - 5 * m ^ 2 := by linarith
  have hlt1 : m ^ 2 < 1 := by nlinarith
  have h2 : 0 < 1 - m ^ 2 := by linarith
  refine ⟨by unfold detG; positivity, ?_⟩
  unfold detG
  nlinarith [hm2, h1, h2, mul_pos h1 h2]

/-- **The derived ceiling structurally excludes `m ≥ 1/√5` (within the framing `m < 1`).**
If `1/5 < m²` and `m² < 1`, then `det(I + G) < 0`: the first factor `1 − 5m²` is negative
while `1 − m²` is positive.  Cited invariant: the exchange spectrum `{±√5, ±1}` fixes the
most-negative scaled eigenvalue at `−m√5`, giving `det = (1 − 5m²)(1 − m²)`.  This is a
**scope-(b)** exclusion of any per-pair magnitude at or above the writhe cap `1/√5`. -/
theorem detG_neg_of_above_ceiling (m : ℝ) (hlo : 1 / 5 < m ^ 2) (hhi : m ^ 2 < 1) :
    detG m < 0 := by
  have h1 : 1 - 5 * m ^ 2 < 0 := by linarith
  have h2 : 0 < 1 - m ^ 2 := by linarith
  unfold detG
  exact mul_neg_of_neg_of_pos h1 h2

/-- **The naive uniform per-pair magnitude `z ≈ 0.499` is UNPHYSICAL (scope-(b)).**  The
framework's naive bond factor `z = 0.499320334` (probe
`b4-1four-complete-graph-writhe-signs`, constant `z_bond_factor`) satisfies `5z² > 1`
(`z` exceeds the writhe cap `1/√5 ≈ 0.447` by ~12%), so `det(I + G)(z) < 0` and the
attractive `−ln det` branch does not exist there.  Direct analog of the #4526 geometric
OVERSHOOT: the naive categorical value runs PAST the physical window. -/
theorem naive_z_unphysical : detG (4993 / 10000) < 0 := by
  apply detG_neg_of_above_ceiling <;> norm_num

/-! ### Convention-D naive magnitude is unphysical across the whole physical q-window -/
/-- The **canonical convention-D** naive per-pair (Markov) bond magnitude
`z_D(q) = q³/(q²+1)` (owner ruling 2026-08-15 R1: convention D is canonical, C
excised).  The `naive_z_unphysical` theorem above used the *excised* convention-C
value `z_C(q₀) ≈ 0.499` as a bare rational; this is its canonical-convention
replacement, stated symbolically in `q` and proved on the whole window rather
than at a point. -/
noncomputable def zD (q : ℝ) : ℝ := q ^ 3 / (q ^ 2 + 1)

/-- `z_D(q)² = q⁶/(q²+1)²`. -/
theorem zD_sq (q : ℝ) : zD q ^ 2 = q ^ 6 / (q ^ 2 + 1) ^ 2 := by
  unfold zD; rw [div_pow]; ring_nf

/-- On the physical window `1 ≤ q ≤ 7/5` the convention-D naive magnitude sits
strictly **above** the writhe ceiling and **below** `1`: `1/5 < z_D² < 1`.  Both
bounds are polynomial (`q⁴ + 2q² + 1 ≤ 4q⁶ < 5q⁶` for the lower; `q⁶ < q⁴+2q²+1`
on the window for the upper).  The window comfortably contains the substrate
`q₀ ≈ 1.110`. -/
theorem zD_sq_mem (q : ℝ) (hlo : 1 ≤ q) (hhi : q ≤ 7 / 5) :
    1 / 5 < zD q ^ 2 ∧ zD q ^ 2 < 1 := by
  have hq1 : 1 ≤ q ^ 2 := by nlinarith
  have hqm1 : (0 : ℝ) ≤ q ^ 2 - 1 := by linarith
  have hq2 : (0 : ℝ) ≤ q ^ 2 := by positivity
  have hq4 : (0 : ℝ) ≤ q ^ 4 := by positivity
  have hq6_ge_q4 : q ^ 4 ≤ q ^ 6 := by nlinarith [mul_nonneg hq4 hqm1]
  have hq6_ge_q2 : q ^ 2 ≤ q ^ 6 := by nlinarith [mul_nonneg hq2 hqm1, mul_nonneg hq4 hqm1]
  have hq6_ge_1 : (1 : ℝ) ≤ q ^ 6 := by nlinarith [hq1, mul_nonneg hq2 hqm1, mul_nonneg hq4 hqm1]
  have hd2 : (0 : ℝ) < (q ^ 2 + 1) ^ 2 := by positivity
  rw [zD_sq]
  constructor
  · rw [lt_div_iff₀ hd2]
    nlinarith [hq6_ge_q4, hq6_ge_q2, hq6_ge_1]
  · rw [div_lt_one hd2]
    have hq2u : q ^ 2 ≤ 49 / 25 := by nlinarith [hhi, hlo]
    nlinarith [hq1, hq2u,
      mul_nonneg (by linarith : (0 : ℝ) ≤ 49 / 25 - q ^ 2) hq4,
      mul_nonneg (by linarith : (0 : ℝ) ≤ 49 / 25 - q ^ 2) hq2]

/-- **(SCOPE-(b), convention-D, whole q-window) The canonical convention-D naive
per-pair magnitude `z_D = q³/(q²+1)` is unphysical for EVERY `q ∈ [1, 7/5]`.**
`det(I + G)(z_D) < 0`, because `5·z_D² > 1` (above the writhe ceiling `1/√5`)
while `z_D² < 1`.  This is the convention-D analog of `naive_z_unphysical` (which
cited the *excised* convention-C value `0.499`): under the CANONICAL Markov
convention the overshoot is *larger* — `z_D(q₀) ≈ 0.613 > z_C(q₀) ≈ 0.499` — so
the exclusion is strengthened, and it now holds across the entire `|q| > 1`
physical window, not just at the substrate point.  Cited invariant: the exchange
spectrum `{±√5, ±1}` fixing `det = (1 − 5m²)(1 − m²)` (`detG_eq_spectral_product`).
The surviving mechanism must therefore fix `m` strictly BELOW the naive braiding
overlap under **either** Markov convention. -/
theorem zD_unphysical (q : ℝ) (hlo : 1 ≤ q) (hhi : q ≤ 7 / 5) : detG (zD q) < 0 := by
  obtain ⟨h1, h2⟩ := zD_sq_mem q hlo hhi
  exact detG_neg_of_above_ceiling (zD q) h1 h2

/-! ### The magnitude functional `b₄(m) = −ln det(I + G)` -/
/-- **`det(I + G)` is strictly DECREASING on the physical region.**  For
`0 < m₁ < m₂` with `5m₂² < 1`, `det(m₁) > det(m₂) > 0`.  Purely algebraic:
`det(m₁) − det(m₂) = (m₂² − m₁²)·(6 − 5(m₁² + m₂²))`, and both factors are positive since
`m₁² + m₂² < 2/5 < 6/5`. -/
theorem detG_strictAnti (m₁ m₂ : ℝ) (h1 : 0 < m₁) (h12 : m₁ < m₂)
    (hceil : 5 * m₂ ^ 2 < 1) : detG m₂ < detG m₁ ∧ 0 < detG m₂ := by
  have hm2pos : 0 < m₂ := lt_trans h1 h12
  have hsq : m₁ ^ 2 < m₂ ^ 2 := by nlinarith
  have hsum : 5 * (m₁ ^ 2 + m₂ ^ 2) < 6 := by nlinarith
  have hpos2 : 0 < detG m₂ := (detG_mem_Ioo m₂ hm2pos hceil).1
  refine ⟨?_, hpos2⟩
  rw [detG_expand, detG_expand]
  nlinarith [hsq, hsum, sq_nonneg (m₂ ^ 2 - m₁ ^ 2)]

/-! ### Surjectivity: the derived form reaches EVERY positive magnitude (⇒ not scope-(b)) -/
/-! ### Documented AME targets are all positive ⇒ all reachable (each match is a fit) -/
/-! ### Capstone: WALL(scope-(a)) with the surviving mechanism pinned to one scalar -/
/-! ### Parity, roots, and exact difference factorization (`qou-0qmr`) -/
/-- **Even parity and unit roots (`qou-0qmr`).** `detG` is an even function of `m`,
takes value `1` at `m = 0`, and vanishes at `m = ±1`. -/
theorem detG_even_and_unit_roots (m : ℝ) :
    detG (-m) = detG m ∧
      detG 0 = 1 ∧
      detG 1 = 0 ∧
      detG (-1) = 0 := by
  refine ⟨by unfold detG; ring,
    by unfold detG; norm_num,
    by unfold detG; norm_num,
    by unfold detG; norm_num⟩

/-- **Exact difference factorization (`qou-0qmr`).** For any two per-pair bond magnitudes
`m₁, m₂ : ℝ`, the determinant gap factors as
`detG m₁ - detG m₂ = (m₂² - m₁²) * (6 - 5 * (m₁² + m₂²))`. -/
theorem detG_difference_factorization (m₁ m₂ : ℝ) :
    detG m₁ - detG m₂ = (m₂ ^ 2 - m₁ ^ 2) * (6 - 5 * (m₁ ^ 2 + m₂ ^ 2)) := by
  unfold detG
  ring

end QOU.MassTheory.A4InterfaceMagnitude

