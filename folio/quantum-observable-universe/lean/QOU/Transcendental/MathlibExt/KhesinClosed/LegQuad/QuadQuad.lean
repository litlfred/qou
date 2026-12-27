import QOU.Transcendental.MathlibExt.KhesinClosed.LegQuad.BdNonneg

/-!
# Linking numbers with the quadrilaterals of the end loops: `quad_quad`

One step towards `leg_quad`; see `LegQuad.lean`.

Archimedean step: T2 quad_quad
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [MeasurableSpace M]
  [BorelSpace M] {ν : Measure M} {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M}
  {μ : ThreeForm I M}

section quads

variable (hμ : IsVolumeForm μ) (hk : SmoothChart I k) (hρ : Legs I ν k ρ)

omit [BorelSpace M] in
include hμ hk hρ in
/-- **The linking numbers of two quadrilaterals** are bounded. -/
theorem quad_quad (A B z z' : R3) (x' x y' y : M) (n : ℤ) (hn : Link μ
    (bdry (quad k ρ A B z x' x 0) (quad k ρ A B z x' x 1) (quad k ρ A B z x' x 2)
      (quad k ρ A B z x' x 3))
    (bdry (quad k ρ A B z' y' y 0) (quad k ρ A B z' y' y 1) (quad k ρ A B z' y' y 2)
      (quad k ρ A B z' y' y 3)) n) : ENNReal.ofReal |(n : ℝ)| ≤ 64 := by
  have hq := quad_smooth (ρ := ρ) hk A B z x' x
  have h1 := link_cell_gauss (ρ := bd A B z') (E := 2 * bd A B z') hμ hk
    (mul_nonneg zero_le_two (bd_nonneg A B z')) (lt_add_one _)
    (isLoop_bdry (quad_ends A B z x' x) (hq 0) (hq 1) (hq 2) (hq 3))
    (e := quad k ρ A B z' y' y) (quad_ends A B z' y' y) (quad_smooth hk A B z' y' y)
    (fun i => (quad_in hk hρ A B z' y' y i).1) (fun i => (quad_in hk hρ A B z' y' y i).2) hn
  refine h1.trans ?_
  have h2 : ∀ i j, absGauss k (bd A B z' + 4 * (2 * bd A B z') + 1) (quad k ρ A B z x' x j)
      (quad k ρ A B z' y' y i) ≤ 1 := fun i j => by
    obtain ⟨p, q, -, -, h1⟩ := quad_seg hρ A B z' y' y i
    obtain ⟨p', q', -, -, h2⟩ := quad_seg hρ A B z x' x j
    rw [h1, h2]
    refine (absGauss_cseg_le hk.target _ _ _ _ _).trans ?_
    rw [ENNReal.ofReal_le_one]; norm_num
  calc _ ≤ 4 * ∑ _i : Fin 4, (4 : ℝ≥0∞) := by
        refine mul_le_mul_left' (Finset.sum_le_sum fun i _ => ?_) _
        rw [bdry, absGauss_jn_left, absGauss_jn_left, absGauss_jn_left, absGauss_rev_left,
          absGauss_rev_left]
        refine (add_le_add (add_le_add (h2 i 0) (h2 i 1)) (add_le_add (h2 i 2) (h2 i 3))).trans ?_
        norm_num
    _ = _ := by simp; norm_num

end quads

end

end MathlibExt.KhesinClosed
