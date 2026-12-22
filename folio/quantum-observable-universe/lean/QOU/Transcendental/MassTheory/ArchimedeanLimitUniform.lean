import Mathlib.Topology.UniformSpace.HeineCantor
import QOU.Transcendental.MassTheory.ArchimedeanLimitUniform.ContinuousOnLiTwo
import QOU.Transcendental.MassTheory.ArchimedeanLimitUniform.CuspUpperBound
import QOU.Transcendental.MassTheory.ArchimedeanLimitUniform.MonotoneOnLiTwo
import QOU.Transcendental.MathlibExt.DilogPartAConvergence.ArchimedeanLimitIoo

/-!
# The dilogarithm limit is uniform in `x`, up to the cusp `x = 1`

Bean `qou-03lh`; the "cross-cusp uniformity" of `thm:dilogarithm-archimedean-limit`. As
`q → 1⁻` and `n (1 - q) → ∞`, `(1 - q) log Φ_n(x; q) → Li₂(x)` with one rate for all
`0 ≤ x ≤ 1 - η (1 - q)`. The distance from the cusp may shrink as fast as `q` tends to `1`;
at `x = 1` itself the first factor of the product is zero.

Why it holds. For each `x < 1` the limit is known (`archimedeanLimit_Ioo`). Both sides
increase with `x`, and `Li₂` is continuous on `[0, 1]`, so convergence at finitely many
points controls everything between them (the argument of G. Pólya, 1920, for distribution
functions). The last interval, next to the cusp, has no right end point where the limit is
known; there `cusp_upper_bound` takes its place.
-/

set_option autoImplicit false

namespace QOU.Archimedean

open _root_.QPochhammer _root_.DilogPartAConvergence

/-- **The Faddeev limit, uniformly up to the cusp.** -/
-- Ref: [leitner2026] thm:dilogarithm-archimedean-limit
theorem archimedeanLimit_uniform {η : ℝ} (hη : 0 < η) :
    ∀ ε > (0 : ℝ), ∃ δ > (0 : ℝ), ∀ (q x : ℝ) (n : ℕ),
      1 - δ < q → q < 1 → δ⁻¹ < n * (1 - q) → 0 ≤ x → η * (1 - q) ≤ 1 - x →
        |(1 - q) * Real.log (partialProductLocal q x n) - LiTwo x| < ε := by
  intro ε hε
  -- a grid `i / M` on which `Li₂` moves by less than `ε / 2` per step
  obtain ⟨ρ, hρ, hLi⟩ := Metric.uniformContinuousOn_iff.1
    (isCompact_Icc.uniformContinuousOn_of_continuous continuousOn_LiTwo) (ε / 2) (by positivity)
  obtain ⟨M₀, hM₀⟩ := exists_nat_one_div_lt hρ
  set M := M₀ + 1 with hM
  have hMpos : (0 : ℝ) < M := by rw [hM]; positivity
  have hM₀' : 1 / (M : ℝ) < ρ := by rw [hM]; exact_mod_cast hM₀
  -- one `δ` for all grid points in `(0, 1)`
  have grid : ∀ J : ℕ, ∃ δ > (0 : ℝ), ∀ i < J, 0 < i → i < M → ∀ (q : ℝ) (n : ℕ),
      1 - δ < q → q < 1 → δ⁻¹ < n * (1 - q) →
        |(1 - q) * Real.log (partialProductLocal q (i / M) n) - LiTwo (i / M)| < ε / 2 := by
    intro J
    induction J with
    | zero => exact ⟨1, one_pos, fun i hi => absurd hi (Nat.not_lt_zero i)⟩
    | succ J ih =>
      obtain ⟨δ, hδ, h⟩ := ih
      by_cases hJ : 0 < J ∧ J < M
      · have hJ0 : (0 : ℝ) < J / M := div_pos (by exact_mod_cast hJ.1) hMpos
        have hJ1 : (J : ℝ) / M < 1 := (div_lt_one hMpos).2 (by exact_mod_cast hJ.2)
        obtain ⟨δ', hδ', h'⟩ := (archimedeanLimit_Ioo hJ0 hJ1).faddeev_limit (ε / 2) (by positivity)
        refine ⟨min δ δ', lt_min hδ hδ', fun i hi hi0 hiM q n h1 h2 h3 => ?_⟩
        have le1 := min_le_left δ δ'
        have le2 := min_le_right δ δ'
        have li1 := inv_anti₀ (lt_min hδ hδ') le1
        have li2 := inv_anti₀ (lt_min hδ hδ') le2
        rcases Nat.lt_succ_iff_lt_or_eq.1 hi with h4 | rfl
        · exact h i h4 hi0 hiM q n (by linarith) h2 (by linarith)
        · exact h' q n ⟨by linarith, h2, by linarith⟩
      · refine ⟨δ, hδ, fun i hi hi0 hiM => ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.1 hi with h4 | rfl
        · exact h i h4 hi0 hiM
        · exact absurd ⟨hi0, hiM⟩ hJ
  obtain ⟨δ₁, hδ₁, hgrid⟩ := grid M
  obtain ⟨δ₂, hδ₂, hcusp⟩ := cusp_upper_bound hη (ε / 2) (by positivity)
  have hδ0 : 0 < min (min δ₁ δ₂) 1 := lt_min (lt_min hδ₁ hδ₂) one_pos
  refine ⟨min (min δ₁ δ₂) 1, hδ0, fun q x n hq hq1 hn hx0 hx => ?_⟩
  have le1 : min (min δ₁ δ₂) 1 ≤ δ₁ := (min_le_left _ _).trans (min_le_left _ _)
  have le2 : min (min δ₁ δ₂) 1 ≤ δ₂ := (min_le_left _ _).trans (min_le_right _ _)
  have le3 : min (min δ₁ δ₂) 1 ≤ 1 := min_le_right _ _
  have li1 := inv_anti₀ hδ0 le1
  have li2 := inv_anti₀ hδ0 le2
  have hq0 : 0 < q := by linarith
  have hs0 : 0 < 1 - q := by linarith
  have hx1 : x < 1 := by linarith [mul_pos hη hs0]
  have hxI : x ∈ Set.Icc (0 : ℝ) 1 := ⟨hx0, hx1.le⟩
  -- the grid cell of `x`
  set i := ⌊x * M⌋₊ with hi
  have hi1 : (i : ℝ) ≤ x * M := Nat.floor_le (by positivity)
  have hi2 : x * M < i + 1 := Nat.lt_floor_add_one _
  have hiM : i < M := by
    have h : x * M < M := by nlinarith
    exact_mod_cast hi1.trans_lt h
  have hlo : (i : ℝ) / M ≤ x := (div_le_iff₀ hMpos).2 hi1
  have hhi : x ≤ ((i + 1 : ℕ) : ℝ) / M := by
    rw [le_div_iff₀ hMpos]; push_cast; exact hi2.le
  have hstep : ((i + 1 : ℕ) : ℝ) / M - i / M = 1 / M := by push_cast; ring
  have hlo0 : (0 : ℝ) ≤ i / M := by positivity
  have hhi1 : ((i + 1 : ℕ) : ℝ) / M ≤ 1 := (div_le_one hMpos).2 (by exact_mod_cast hiM)
  have hloI : (i : ℝ) / M ∈ Set.Icc (0 : ℝ) 1 := ⟨hlo0, hlo.trans hx1.le⟩
  have hhiI : ((i + 1 : ℕ) : ℝ) / M ∈ Set.Icc (0 : ℝ) 1 := ⟨hx0.trans hhi, hhi1⟩
  have c1 := hLi x hxI _ hloI (by
    rw [Real.dist_eq, abs_of_nonneg (by linarith)]; linarith)
  have c2 := hLi _ hhiI x hxI (by
    rw [Real.dist_eq, abs_of_nonneg (by linarith)]; linarith)
  rw [Real.dist_eq, abs_lt] at c1 c2
  have m1 := mul_le_mul_of_nonneg_left
    (log_partialProductLocal_mono hq0.le hq1.le hlo0 hlo hx1 n) hs0.le
  rw [abs_lt]
  constructor
  · -- lower bound, from the left end of the cell
    rcases Nat.eq_zero_or_pos i with h0 | h0
    · have z : (i : ℝ) / M = 0 := by rw [h0]; simp
      have z1 : partialProductLocal q 0 n = 1 := by
        simp [partialProductLocal, denomPolyLocal_eq_prod]
      rw [z, z1, Real.log_one, mul_zero] at m1
      rw [z, LiTwo_zero] at c1
      linarith [c1.2]
    · have h := hgrid i hiM h0 hiM q n (by linarith) hq1 (by linarith)
      rw [abs_lt] at h
      linarith [h.1, c1.2]
  · -- upper bound, from the right end of the cell, or from the cusp
    rcases Nat.lt_or_ge (i + 1) M with h1 | h1
    · have hlt : ((i + 1 : ℕ) : ℝ) / M < 1 := (div_lt_one hMpos).2 (by exact_mod_cast h1)
      have m2 := mul_le_mul_of_nonneg_left
        (log_partialProductLocal_mono hq0.le hq1.le hx0 hhi hlt n) hs0.le
      have h := hgrid (i + 1) h1 (Nat.succ_pos i) h1 q n (by linarith) hq1 (by linarith)
      rw [abs_lt] at h
      linarith [h.2, c2.2]
    · have e : ((i + 1 : ℕ) : ℝ) / M = 1 := by
        rw [show i + 1 = M by omega]; exact div_self hMpos.ne'
      have h := hcusp q x n (by linarith) hq1 (by linarith) hx0 hx
      rw [e] at c2
      linarith [c2.2]

end QOU.Archimedean
