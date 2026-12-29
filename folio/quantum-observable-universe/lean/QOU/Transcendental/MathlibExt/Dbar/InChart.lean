import Mathlib.Geometry.Manifold.PartitionOfUnity
import QOU.Transcendental.MathlibExt.Dbar.Solve

/-!
# The Cauchy–Riemann equation in a chart

`dbarIn e f x` is `dbar` of the expression of `f` in the chart `e`, at `x`. For a `C¹` right side on a
neighbourhood of a compact set `K` inside the chart, `dbarIn e u = t` has a solution on `K`: cut `t` off
and solve on `ℂ`.

Archimedean step: T3 exists_dbarIn_eq

## References
- [leitner2026] lifting-and-descent/yekutieli-archimedean-band
-/

set_option autoImplicit false

open Set Filter Topology
open scoped Manifold ContDiff

namespace MathlibExt.Dbar

variable {M : Type*} [TopologicalSpace M]

/-- The Cauchy–Riemann operator read in the chart `e`. -/
noncomputable def dbarIn (e : OpenPartialHomeomorph M ℂ) (f : M → ℂ) (x : M) : ℂ :=
  dbar (fun z => f (e.symm z)) (e x)

/-- **Local solution of `dbar u = t`** on a compact set inside a chart. -/
theorem exists_dbarIn_eq (e : OpenPartialHomeomorph M ℂ) {K O : Set M} (hK : IsCompact K)
    (hO : IsOpen O) (hKO : K ⊆ O) (hOe : O ⊆ e.source) {t : M → ℂ}
    (ht : ∀ x ∈ O, ContDiffAt ℝ 1 (fun z => t (e.symm z)) (e x)) :
    ∃ u : M → ℂ, (∀ x ∈ e.source, ContDiffAt ℝ 1 (fun z => u (e.symm z)) (e x)) ∧
      ∀ x ∈ K, dbarIn e u x = t x := by
  have hK1 : IsCompact (e '' K) := hK.image_of_continuousOn (e.continuousOn.mono (hKO.trans hOe))
  have hO1 : IsOpen (e '' O) := e.isOpen_image_of_subset_source hO hOe
  obtain ⟨C, hC, hKC, hCO⟩ := exists_compact_between hK1 hO1 (image_mono hKO)
  obtain ⟨χ, hχ, -, h0, h1⟩ := exists_contMDiff_zero_iff_one_iff_of_isClosed (I := 𝓘(ℝ, ℂ)) (n := ⊤)
    (isOpen_interior (s := C)).isClosed_compl hK1.isClosed
    (disjoint_compl_left_iff_subset.mpr hKC)
  have hχ' : ContDiff ℝ 1 χ := hχ.contDiff.of_le (by exact_mod_cast le_top)
  have hsupp : tsupport χ ⊆ C := by
    refine closure_minimal (fun z hz => ?_) hC.isClosed
    by_contra hzC
    exact hz ((h0 z).1 fun h => hzC (interior_subset h))
  let g : ℂ → ℂ := fun z => (χ z : ℂ) * t (e.symm z)
  have hsub : tsupport g ⊆ tsupport χ := by
    refine closure_mono fun z hz h => hz ?_
    simp [g, show χ z = 0 from h]
  have hgc : HasCompactSupport g := hC.of_isClosed_subset (isClosed_tsupport _) (hsub.trans hsupp)
  have hg : ContDiff ℝ 1 g := by
    refine contDiff_iff_contDiffAt.2 fun z => ?_
    by_cases hz : z ∈ tsupport χ
    · obtain ⟨x, hx, rfl⟩ := hCO (hsupp hz)
      exact (Complex.ofRealCLM.contDiff.contDiffAt.comp _ hχ'.contDiffAt).mul (ht x hx)
    · refine (contDiffAt_const (c := (0 : ℂ))).congr_of_eventuallyEq ?_
      filter_upwards [(isClosed_tsupport χ).isOpen_compl.mem_nhds hz] with w hw
      simp [g, image_eq_zero_of_notMem_tsupport hw]
  obtain ⟨u, hu, hdu⟩ := exists_dbar_eq hg hgc
  have hloc : ∀ x ∈ e.source, (fun z => u (e (e.symm z))) =ᶠ[𝓝 (e x)] u := fun x hx => by
    filter_upwards [e.open_target.mem_nhds (e.map_source hx)] with z hz
    rw [e.right_inv hz]
  refine ⟨fun x => u (e x), fun x hx => hu.contDiffAt.congr_of_eventuallyEq (hloc x hx),
    fun x hx => ?_⟩
  have hxe : x ∈ e.source := hOe (hKO hx)
  have h2 : dbarIn e (fun x => u (e x)) x = dbar u (e x) := by
    rw [dbarIn, dbar, dbar, (hloc x hxe).fderiv_eq]
  rw [h2, hdu]
  simp [g, (h1 (e x)).1 (mem_image_of_mem e hx), e.left_inv hxe]

end MathlibExt.Dbar
