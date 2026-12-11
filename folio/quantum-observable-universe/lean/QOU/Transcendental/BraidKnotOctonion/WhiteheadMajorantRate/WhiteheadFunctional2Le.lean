import QOU.Transcendental.BraidKnotOctonion.WhiteheadMajorantRate.WhiteheadPsi1DLe

/-!
# `WhiteheadMajorantRate`, step 8 of 14: `whiteheadFunctional2_le`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadMajorantRate` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadMajorantRate.lean`.

Archimedean step: T3 whiteheadFunctional2_le
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-! ## W6a capstone — the 2D functional and its max -/

/-- The van der Veen 2-variable functional in clausen coordinates:
    `g(u,v) = clausen u + 2·clausen v − 2·clausen(u+v)` — the continuum
    limit of `(2π/N)·log S_{n,k}` along `2πn/N → u`, `2πk/N → v`. -/
noncomputable def whiteheadFunctional2 (u v : ℝ) : ℝ :=
  clausen u + 2 * clausen v - 2 * clausen (u + v)

/-- **W6a — the 2D continuum max (sorry-free, no compactness).**  On the
    triangle `{u,v ≥ 0, u+v ≤ 2π}` the functional never exceeds its saddle
    value `4·clausen(π/2) = 4G`, attained at `(π, π/2)`. -/
theorem whiteheadFunctional2_le {u v : ℝ} (hu : 0 ≤ u) (hv : 0 ≤ v)
    (huv : u + v ≤ 2 * π) :
    whiteheadFunctional2 u v ≤ 4 * clausen (π / 2) := by
  have hpi := Real.pi_pos
  have hsp : 0 ≤ clausen (π / 2) :=
    QOU.Knot.WhiteheadSaddle.clausen_nonneg (by positivity) (by linarith)
  unfold whiteheadFunctional2
  rcases le_total u π with hA | hB
  · -- region A: freeze v with the sibling shift brick, then the ψ brick
    rcases eq_or_lt_of_le hu with hu0 | hu0
    · rw [← hu0]
      simp only [clausen_zero, zero_add]
      linarith
    · have hshift := QOU.Knot.WhiteheadSaddle.clausen_diff_le_shift
        (θ := v) (s := u) hu0 hA hv (by linarith)
      rw [show v + u = u + v by ring] at hshift
      have hψ := whiteheadPsi1D_le (le_of_lt hu0) hA
      linarith
  · -- region B: reflect by antisymmetry, then the pair and ρ bricks
    set c : ℝ := 2 * π - u with hcdef
    have hc0 : 0 ≤ c := by simp only [hcdef]; linarith
    have hcπ : c ≤ π := by simp only [hcdef]; linarith
    have hvc : v ≤ c := by simp only [hcdef]; linarith
    have h1 : clausen u = -clausen c := by
      have h := clausen_two_pi_sub_eq (x := c) hc0 (by linarith)
      rw [show 2 * π - c = u by simp only [hcdef]; ring] at h
      linarith [h]
    have h2 : clausen (u + v) = -clausen (c - v) := by
      have h := clausen_two_pi_sub_eq (x := c - v) (by linarith)
        (by linarith)
      rw [show 2 * π - (c - v) = u + v by simp only [hcdef]; ring] at h
      linarith [h]
    have hpair := clausen_pair_le hcπ hv hvc
    have hρ := whiteheadRho_le hc0 hcπ
    rw [h1, h2]
    linarith

end QOU.Knot.FigureEightVolume
