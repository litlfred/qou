import QOU.Transcendental.MathlibExt.KhesinClosed.ShortPaths.PathOrbitStrip

/-!
# The absolute linking integral over a region, by a kernel bound

If the kernel is at most `C · |v| · |w| · F (x, y)` off the diagonal, the two curves stay apart on a
region `S`, and their speeds are at most `Ca` and `Cb` almost everywhere on `S`, then the integral
of `|K|` over `S` is at most `C · Ca · Cb` times the integral of `F` along the curves
(`absInt_le`). This is the step shared by every part of the linking integral.

Archimedean step: T1 the length of a curve
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] {G : Metric2 I M}

/-- **The absolute linking integral over a region**, by a kernel bound. -/
lemma absInt_le {K : Kernel I M} {F : M × M → ℝ≥0∞} {C : ℝ} (hC : 0 ≤ C)
    (hKF : ∀ x y : M, x ≠ y → ∀ (v : TangentSpace I x) (w : TangentSpace I y),
      ‖K x y v w‖ₑ ≤ ENNReal.ofReal (C * (len G x v * len G y w)) * F (x, y))
    {a b : ℝ → M} {S : Set (ℝ × ℝ)} (hS : MeasurableSet S) {Ca Cb : ℝ} (hCa : 0 ≤ Ca)
    (hne : ∀ q ∈ S, a q.1 ≠ b q.2)
    (ha : ∀ᵐ q : ℝ × ℝ, q ∈ S → len G (a q.1) (vel a q.1) ≤ Ca)
    (hb : ∀ᵐ q : ℝ × ℝ, q ∈ S → len G (b q.2) (vel b q.2) ≤ Cb) :
    absInt K a b S ≤ ENNReal.ofReal (C * (Ca * Cb)) * ∫⁻ q in S, F (a q.1, b q.2) := by
  rw [absInt, ← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  refine lintegral_mono_ae ?_
  rw [ae_restrict_iff' hS]
  filter_upwards [ha, hb] with q h1 h2 hq
  refine (hKF _ _ (hne q hq) _ _).trans (mul_le_mul' (ENNReal.ofReal_le_ofReal ?_) le_rfl)
  refine mul_le_mul_of_nonneg_left (mul_le_mul (h1 hq) (h2 hq) ?_ hCa) hC
  exact Real.sqrt_nonneg _

end

end MathlibExt.KhesinClosed
