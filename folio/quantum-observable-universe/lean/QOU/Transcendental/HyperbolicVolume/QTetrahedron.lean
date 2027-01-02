import QOU.Transcendental.HyperbolicVolume.QTetrahedron.IdealQTetrahedron
import QOU.Transcendental.HyperbolicVolume.QTetrahedron.SixCells
import QOU.Transcendental.HyperbolicVolume.QTetrahedron.FigureEightGluing
import QOU.Transcendental.HyperbolicVolume.QTetrahedron.FigureEightMeridian

set_option autoImplicit false

/-!
# The ideal q-tetrahedron and the figure-eight knot

The ideal tetrahedron whose angles have cotangents in the ratio `1 : q : q⁻¹`, and the ideal
tetrahedra of the figure-eight complement whose meridian holonomy is `q`. The algebra is in
`QOU.Core.QTetrahedronShape` and `QOU.Core.FigureEightStretchedPair`, over commutative rings.
The statements, one per module:

* `ideal_q_tetrahedron` (`IdealQTetrahedron`): shape, angles and mirror image, from
  `qShapePair` (`Shape`), `arg_qShape` (`Angles`) and `arctan_angles_sum` (`ArctanSum`);
* `six_cells_iff` (`SixCells`): six cells around an edge, from `valence_eq_two` (`ValenceSix`);
* `figure_eight_only_at_one` (`FigureEightGluing`): the figure-eight gluing holds, and the volume
  is largest, only at `q = 1`, from `eq_one_of_glues` (`FigureEightOnlyAtOne`) and
  `blochD_qShape_lt_iff` (`VolumeMaxOnlyAtOne`);
* `figure_eight_meridian` (`FigureEightMeridian`): the pair of tetrahedra with meridian holonomy
  `q`, from `stretched_pair` (`StretchedPair`) and `edge_angle_sums` (`EdgeAngleSum`).
-/
