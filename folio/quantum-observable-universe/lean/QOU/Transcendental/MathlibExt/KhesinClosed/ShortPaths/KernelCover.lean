import QOU.Transcendental.MathlibExt.KhesinClosed.ShortPaths.ChartKernel
import QOU.Transcendental.MathlibExt.KhesinClosed.ChartSign.ExistsInChart

/-!
# The inverse-square bound on a closed manifold

On a compact manifold without boundary, finitely many chart balls cover `M`. Summing the bound in
each chart (`exists_enorm_kernel_le`) gives one bound for a kernel with the bound `1/r²` everywhere
off the diagonal: `|K x y v w|` is at most a constant times `|v| · |w|` times the sum of the chart
Gauss kernels `kap` plus `1` (`exists_kernel_cover`).

Archimedean step: T1 the length of a curve
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [T2Space M]
  [CompactSpace M] {G : Metric2 I M}

/-- **The inverse-square bound on a closed manifold**, by a finite cover of chart balls. -/
theorem exists_kernel_cover (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hG : IsMetric G) {K : Kernel I M} (hK : HasInverseSquareBound G K) :
    ∃ (s : Finset M) (k : M → OpenPartialHomeomorph M R3) (R : M → ℝ) (C : ℝ), 0 ≤ C ∧
      (∀ i, SmoothChart I (k i)) ∧ (∀ i, ∃ x₀, InChart I (k i) x₀) ∧
      ∀ x y : M, x ≠ y → ∀ (v : TangentSpace I x) (w : TangentSpace I y),
        ‖K x y v w‖ₑ ≤
          ENNReal.ofReal (C * (len G x v * len G y w)) * (∑ i ∈ s, kap (k i) (R i) x y + 1) := by
  have h1 := fun x : M => exists_inChart (hI x) (univ_mem (f := 𝓝 x))
  choose k hk hxs _ hin using h1
  have h2 := fun x : M => exists_enorm_kernel_le hG (hk x) (hin x) (nrm (k x x) + 1) hK
  choose C hC0 hCb using h2
  let U : M → Set M := fun x => (k x).source ∩ (k x) ⁻¹' {z | nrm z < nrm (k x x) + 1}
  have hUo : ∀ x, IsOpen (U x) := fun x =>
    (k x).isOpen_inter_preimage (isOpen_lt continuous_nrm continuous_const)
  have hxU : ∀ x, x ∈ U x := fun x => ⟨hxs x, show nrm (k x x) < nrm (k x x) + 1 by linarith⟩
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover U hUo
    (fun x _ => mem_iUnion.2 ⟨x, hxU x⟩)
  refine ⟨s, k, fun x => nrm (k x x) + 1 + 1, ∑ i ∈ s, C i,
    Finset.sum_nonneg fun i _ => hC0 i, hk, fun i => ⟨i, hin i⟩, fun x y hxy v w => ?_⟩
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (hs (mem_univ x))
  have hl : 0 ≤ len G x v * len G y w := mul_nonneg (Real.sqrt_nonneg _) (Real.sqrt_nonneg _)
  refine (hCb i x y ⟨hxi.1, show nrm (k i x) ≤ nrm (k i i) + 1 from le_of_lt hxi.2⟩
    hxy v w).trans ?_
  gcongr
  · exact Finset.single_le_sum (f := C) (fun j _ => hC0 j) hi
  · exact Finset.single_le_sum (f := fun j => kap (k j) (nrm (k j j) + 1 + 1) x y)
      (fun _ _ => zero_le _) hi

end

end MathlibExt.KhesinClosed
