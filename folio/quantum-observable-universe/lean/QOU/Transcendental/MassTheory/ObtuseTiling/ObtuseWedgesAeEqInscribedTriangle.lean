import QOU.Transcendental.MassTheory.ObtuseTiling.ObtuseWedgesSubsetInscribedTriangleOfNe

/-!
# `ObtuseTiling`, step 11 of 20: `obtuseWedges_ae_eq_inscribedTriangle`

Split from `QOU.Transcendental.MassTheory.ObtuseTiling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ObtuseTiling.lean`.

Archimedean step: T3 obtuseWedges_ae_eq_inscribedTriangle
-/

namespace QOU.Archimedean.HyperbolicVolume
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open Real Set MeasureTheory

/-- **THE OBTUSE TILING.**  Milnor's obtuse figure is the inscribed triangle, up
to a null set — the counterpart of `milnorWedges_ae_eq_inscribedTriangle`.

The two directions are controlled by two *different* null sets, and neither is
avoidable:

* `obtuseWedges \ T` sits in the `γ`-chord **line**, an AFFINE line (it does not
  pass through the circumcentre, since `R cos γ ≠ 0`), killed by
  `volume_chordLine`.  `volume_perpLine` cannot reach it.
* `T \ obtuseWedges` sits in the single edge line `perp_{t+2γ+2α} = 0`, through
  the origin, killed by `volume_perpLine`.  The acute statement needs three such
  lines here; the obtuse covering needs one.

`T ∩ W_sub = ∅` is strict (`notMem_sub_of_mem_inscribedTriangle`), so the
subtraction costs no null set of its own. -/
theorem obtuseWedges_ae_eq_inscribedTriangle {R t α β γ : ℝ}
    (hα0 : 0 < α) (hβ0 : 0 < β) (hγ : π / 2 < γ) (hsum : α + β + γ = π) :
    obtuseWedges R t α β γ
      =ᵐ[(volume : Measure (ℝ × ℝ))] inscribedTriangle R t α β γ := by
  rw [ae_eq_set]
  constructor
  · refine measure_mono_null ?_ (volume_chordLine (t + γ) (R * Real.cos γ))
    intro w hw
    by_contra hcon
    simp only [Set.mem_setOf_eq] at hcon
    exact hw.2 (obtuseWedges_subset_inscribedTriangle_of_ne hα0 hβ0 hγ hsum hw.1 hcon)
  · refine measure_mono_null ?_ (volume_perpLine (t + (2 * γ + 2 * α)))
    intro w hw
    by_contra hcon
    simp only [Set.mem_setOf_eq] at hcon
    exact hw.2 ⟨inscribedTriangle_subset_obtuseWedges_of_ne hα0 hβ0 hγ.le hsum hw.1 hcon,
      notMem_sub_of_mem_inscribedTriangle hw.1⟩

end QOU.Archimedean.HyperbolicVolume
