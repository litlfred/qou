import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume
import QOU.Transcendental.MathlibExt.RootsOfUnityProduct

/-!
# `whiteheadDen_sq`

One link of `QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpConstant`:
WhiteheadSharpConstant.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 whiteheadDen_sq
-/
namespace QOU.Knot.FigureEightVolume

open Real

/-- **The half-product squares to `N`.** For `N = 2M + 1`,
`(∏_{j=1}^{M} 2 sin(jπ/N))² = N`. -/
theorem whiteheadDen_sq (M : ℕ) :
    whiteheadDen (2 * M + 1) M ^ 2 = ((2 * M + 1 : ℕ) : ℝ) := by
  set N := 2 * M + 1 with hNdef
  have hN : N ≠ 0 := by omega
  have hNpos : (0:ℝ) < N := by exact_mod_cast Nat.pos_of_ne_zero hN
  have hfull := MathlibExt.prod_two_sin_pi_div N hN
  have hsplit := Finset.prod_Ico_consecutive
    (fun j : ℕ => 2 * Real.sin ((j : ℝ) * Real.pi / N)) (show 1 ≤ M + 1 by omega)
    (show M + 1 ≤ N by omega)
  have hlow : ∏ j ∈ Finset.Ico 1 (M + 1), (2 * Real.sin ((j : ℝ) * Real.pi / N))
      = whiteheadDen N M := by
    unfold whiteheadDen
    rw [show Finset.Ico 1 (M + 1) = Finset.Icc 1 M from rfl]
    refine Finset.prod_congr rfl fun j _ => ?_
    rw [mul_div_assoc]
  have hhigh : ∏ j ∈ Finset.Ico (M + 1) N, (2 * Real.sin ((j : ℝ) * Real.pi / N))
      = whiteheadDen N M := by
    rw [← hlow]
    refine Finset.prod_nbij' (fun j => N - j) (fun j => N - j) ?_ ?_ ?_ ?_ ?_
    · intro j hj; simp only [Finset.mem_Ico] at hj ⊢; omega
    · intro j hj; simp only [Finset.mem_Ico] at hj ⊢; omega
    · intro j hj; simp only [Finset.mem_Ico] at hj; dsimp only; omega
    · intro j hj; simp only [Finset.mem_Ico] at hj; dsimp only; omega
    · intro j hj
      simp only [Finset.mem_Ico] at hj
      have hcast : ((N - j : ℕ) : ℝ) = (N : ℝ) - j := by
        rw [Nat.cast_sub (by omega)]
      rw [hcast]
      have harg : ((N : ℝ) - j) * Real.pi / N = Real.pi - (j : ℝ) * Real.pi / N := by
        field_simp
      rw [harg, Real.sin_pi_sub]
  rw [hlow, hhigh] at hsplit
  rw [sq, hsplit, hfull]

end QOU.Knot.FigureEightVolume
