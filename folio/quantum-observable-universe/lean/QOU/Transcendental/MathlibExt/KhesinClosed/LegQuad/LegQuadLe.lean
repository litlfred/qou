import QOU.Transcendental.MathlibExt.KhesinClosed.LegQuad.QuadQuad

/-!
# Linking numbers with the quadrilaterals of the end loops: `leg_quad_le`

One step towards `leg_quad`; see `LegQuad.lean`.

Archimedean step: T2 leg_quad_le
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
variable [CompactSpace M] (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
  (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) (hk : SmoothChart I k) (hρ : Legs I ν k ρ)

/-- The bound for a unit loop and a quadrilateral. -/
def legF (k : OpenPartialHomeomorph M R3) (R : ℝ) (b₁ b₂ : ℝ≥0∞) (g : ℝ → M → M) (ρ : M → ℝ → M)
    (e : ℝ → Fin 4 → M → ℝ → M) (p : ℝ) (T : ℝ) (w : M × M) : ℝ≥0∞ :=
  4 * ∑ i : Fin 4, (b₁ * dbl k R (orb g p w.1) (e T i w.2) +
    ((b₂ * dbl k R (ρ (g p w.1)) (e T i w.2) + 1) + (b₂ * dbl k R (ρ w.1) (e T i w.2) + 1)))

include hμ hk hρ in
omit [CompactSpace M] [BorelSpace M] in
/-- The bound at one pair of points. -/
lemma leg_quad_le {g : ℝ → M → M} (A B z z' : R3) {R : ℝ}
    (hR : bd A B z' + 4 * (2 * bd A B z') + 1 = R) {A₁ A₂ : ℝ} {p : ℝ} {x : M} (T : ℝ) (y : M)
    (hl : IsLoop I (legLoop g (cone k ρ z) p x)) (ho : PiecewiseC1 I (orb g p x) 1)
    (a1 : ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 →
      chartGauge (I := I) k R (orb g p x t) (vel (orb g p x) t) ≤ A₁)
    (a2 : ∀ x, ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 →
      chartGauge (I := I) k R (ρ x t) (vel (ρ x) t) ≤ A₂) {n : ℤ}
    (hn : Link μ (legLoop g (cone k ρ z) p x) (bdry (quad k ρ A B z' (g T y) y 0)
        (quad k ρ A B z' (g T y) y 1) (quad k ρ A B z' (g T y) y 2) (quad k ρ A B z' (g T y) y 3))
            n) :
    ENNReal.ofReal |(n : ℝ)| ≤ legF k R (ENNReal.ofReal (6 * (A₁ * (2 * bd A B z'))))
      (ENNReal.ofReal (6 * (A₂ * (2 * bd A B z')))) g ρ (fun T i y => quad k ρ A B z' (g T y) y i)
        p T (x, y) := by
  have hr := bd_nonneg A B z'
  have hin := fun i => (quad_in hk hρ A B z' (g T y) y i).1
  have hE := fun i => (quad_in hk hρ A B z' (g T y) y i).2
  have hinR : ∀ i, ∀ t ∈ Icc (0 : ℝ) 1, quad k ρ A B z' (g T y) y i t ∈ k.source ∧
      nrm (k (quad k ρ A B z' (g T y) y i t)) ≤ R :=
    fun i t ht => ⟨(hin i t ht).1, (hin i t ht).2.trans (by linarith)⟩
  have g2 := fun i x => absGauss_le_kap (continuousOn_of_piecewise (hρ.piecewise x))
      (chart_speed hk (hρ.piecewise x) (a2 x)) (hinR i) (hE i)
  have g3 : ∀ i x, absGauss k R (cone k ρ z x) (quad k ρ A B z' (g T y) y i) ≤
      ENNReal.ofReal (6 * (A₂ * (2 * bd A B z'))) * dbl k R (ρ x) (quad k ρ A B z' (g T y) y i) +
          1 :=
    fun i x => by
      rw [cone, absGauss_jn_left]
      refine add_le_add (g2 i x) ?_
      obtain ⟨p, q, -, -, h1⟩ := quad_seg hρ A B z' (g T y) y i
      rw [h1]
      refine (absGauss_cseg_le hk.target R _ _ _ _).trans ?_
      rw [ENNReal.ofReal_le_one]; norm_num
  refine (link_cell_gauss hμ hk (by positivity) (hR ▸ lt_add_one _ :
    bd A B z' + 4 * (2 * bd A B z') < R) hl (quad_ends A B z' (g T y) y)
      (quad_smooth hk A B z' (g T y) y) hin hE hn).trans
        (mul_le_mul_right (Finset.sum_le_sum fun i _ => ?_) _)
  rw [legLoop, absGauss_jn_left, absGauss_jn_left, absGauss_rev_left]
  exact add_le_add (absGauss_le_kap (continuousOn_of_piecewise ho) (chart_speed hk ho a1) (hinR i)
    (hE i)) (add_le_add (g3 i (g p x)) (g3 i x))

end

end MathlibExt.KhesinClosed
