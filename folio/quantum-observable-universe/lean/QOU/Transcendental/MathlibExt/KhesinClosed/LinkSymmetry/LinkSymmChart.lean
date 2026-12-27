import QOU.Transcendental.MathlibExt.KhesinClosed.LinkSymmetry.GaussIntSymm

/-!
# The linking number is symmetric: `Link.symm_chart`

One step towards `Link.symm`; see `LinkSymmetry.lean`.

Archimedean step: T2 Link.symm_chart
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]

/-- Loops in one chart. -/
lemma Link.symm_chart {μ : ThreeForm I M} {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k)
    {σ : SignType} (hσ0 : σ ≠ 0) (hσ : ∀ z, SignType.sign (chartDensity μ k z) = σ)
    {a b : ℝ → M} (ha : IsLoop I a) (hb : IsLoop I b) (hak : ∀ t ∈ Icc (0 : ℝ) 1, a t ∈ k.source)
    (hbk : ∀ t ∈ Icc (0 : ℝ) 1, b t ∈ k.source) {n n' : ℤ} (hn : Link μ a b n)
    (hn' : Link μ b a n') : n = n' := by
  obtain ⟨cb, h1⟩ := hn.eq_windingNo hk hσ0 hσ hb hbk
  obtain ⟨ca, h2⟩ := hn'.eq_windingNo hk hσ0 hσ ha hak
  have hd : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, k (a s) ≠ k (b t) := fun s hs t ht h =>
    hn.1 s hs t ht (k.injOn (hak s hs) (hbk t ht) h)
  rw [windingNo_eq_gaussInt ca cb hd hk.target fun s hs => (k.left_inv (hak s hs)).symm] at h1
  rw [windingNo_eq_gaussInt cb ca (fun s hs t ht => (hd t ht s hs).symm) hk.target
    fun s hs => (k.left_inv (hbk s hs)).symm, gaussInt_symm, ← h1] at h2
  exact_mod_cast h2.symm

end MathlibExt.KhesinClosed
