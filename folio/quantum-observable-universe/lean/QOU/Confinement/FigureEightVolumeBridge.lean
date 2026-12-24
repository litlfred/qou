/-
  The figure-eight knot, through the volume bridge — EXACTLY, and with positivity.

  Bean `qou-hq3m` / `qou-8mtd`.

  Keys the figure-eight statement on the exact constant `VOL_4_1`:

  * `vol_eq_VOL_4_1_of_realises` — a manifold realised by the 4₁ triangulation has
    volume exactly `VOL_4_1`. Composes the bridge's transport with the corpus's proved
    `figureEightTriangulation_volume`.
  * `vol_pos_of_realises` — positivity, derived from `Cl_2_pi_div_three_pos`.
  * `vol_ne_zero_of_realises` — non-degeneracy of the 4₁ volume.

  The explicit Clausen-at-`π/3` spelling (`vol_eq_two_clausen_of_realises`) lives in
  `QOU.Transcendental.Confinement.FigureEightVolumeBridgeReal` (`epic qou-dk7p`).

  -- Ref: [thurston1978] Ch. 4 (the 4₁ complement as two regular ideal tetrahedra)
  -- Ref: [milnor1982] (the Lobachevsky/Clausen evaluation of the regular tetrahedron)
-/
import QOU.Transcendental.BraidKnotOctonion.ManifoldVolumeBridge
import QOU.Transcendental.BraidKnotOctonion.FigureEightTriangulation
import QOU.Transcendental.BraidKnotOctonion.FigureEightTriangulation.FigureEightTriangulationVolume

set_option autoImplicit false

namespace QOU.Encounter.FigureEightVolumeBridge

open QOU.MathlibExt QOU.Knot.FigureEightTri

variable {M : Type*} [HyperbolicVolumeBridge M]

/-- **A manifold realised by the 4₁ triangulation has volume exactly `VOL_4_1`.**

Composes the bridge's transport with the corpus's sorry-free
`figureEightTriangulation_volume`. -/
theorem vol_eq_VOL_4_1_of_realises (m : M)
    (h : HyperbolicVolumeBridge.Realises figureEightTriangulation m) :
    HyperbolicVolumeBridge.vol m = QOU.Knot.FigureEightVolume.VOL_4_1 := by
  rw [HyperbolicVolumeBridge.vol_eq_of_realises figureEightTriangulation m h,
    figureEightTriangulation_volume]

/-- **Positivity — derived, not assumed.**

`ManifoldVolumeBridge` deliberately declines to carry positivity as a class field,
because `0 < D(z)` on the upper half plane was not assumed. At the figure-eight
`Cl_2_pi_div_three_pos` supplies it directly. -/
theorem vol_pos_of_realises (m : M)
    (h : HyperbolicVolumeBridge.Realises figureEightTriangulation m) :
    0 < HyperbolicVolumeBridge.vol m := by
  rw [vol_eq_VOL_4_1_of_realises m h, QOU.Knot.FigureEightVolume.VOL_4_1]
  have := QOU.Knot.Cl_2_pi_div_three_pos
  linarith

/-- **The 4₁ volume is not zero**, hence the triangulation is not degenerate. -/
theorem vol_ne_zero_of_realises (m : M)
    (h : HyperbolicVolumeBridge.Realises figureEightTriangulation m) :
    HyperbolicVolumeBridge.vol m ≠ 0 :=
  ne_of_gt (vol_pos_of_realises m h)

end QOU.Encounter.FigureEightVolumeBridge
