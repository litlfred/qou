import QOU.Transcendental.MassTheory.SnapPyAxioms.SnappyL6a4VolumePos

/-
  # QOU.Archimedean.SnapPyAxioms

  Symbolic definitional bridges for canonical hyperbolic-volume constants
  cross-checked against SnapPy (Goerner-Hoffman-Weeks).

  ## Zero-axiom symbolic architecture

  Historically this module proposed introducing one `axiom` per manifold to
  keep Lean free of truncated decimal literals (`7.327724…`, `2.029883…`).
  All such axioms have been superseded by exact symbolic `noncomputable def`s
  and machine-checked positivity theorems (`0` `axiom`, `0` `sorry`):

  - `snappy_L6a4_volume := 8 * catalan_G` (Borromean rings `L6a4 = 𝓑₃`, Adams 1985);
  - `snappy_figure_eight_volume := 2 * Cl_2 (π / 3)` (figure-eight knot `m004 = 4₁`,
    Thurston 1978 / Milnor 1982);
  - For the three-twist knot `m015 = 5₂`, the exact algebraic-shape Bloch–Wigner /
    dilogarithm constant `VOL_5_2` lives in
    `QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant`.

  ## Witnesses cross-checking these constants

  | Lean definition | Producer / verification witness |
  |---|---|
  | `snappy_L6a4_volume` | `computations/snappy_borromean_volume.py` (`snappy-borromean-volume.witness.json`) |
  | `snappy_figure_eight_volume` | `computations/snappy_census_volume_verification.py` (`snappy-census-volume-verification.witness.json`) |
  | `FiveTwoVolumeConstant.VOL_5_2` | `computations/snappy_census_volume_verification.py` (`snappy-census-volume-verification.witness.json`) |

  Ref: [adams1985hyperbolic] Adams, C.C. (1985), Proc. Amer. Math. Soc.
       100, 601-606.
  Ref: [milnor1982] Milnor, J. (1982), Bull. Amer. Math. Soc. 6, 9-24.
  Ref: [culler2024] Goerner-Hoffman-Weeks SnapPy manifold census.

The earlier steps of this file are a chain of modules under `SnapPyAxioms/`, one
archimedean step each (issue #12834).

Archimedean step: T3 snappy_figure_eight_volume_pos
-/

namespace QOU.Archimedean.SnapPyAxioms
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.ConstantOffOnePoint

/-- Exact symbolic hyperbolic volume of the figure-eight knot complement
    (`m004 = 4₁`): `Vol(4₁) = 2 · Cl₂(π/3)`, cross-checked against SnapPy in
    `computations/snappy-census-volume-verification.witness.json` and matching
    `QOU.Knot.FigureEightVolume.VOL_4_1`.

    -- Ref: [milnor1982] Bull. Amer. Math. Soc. 6 (1982), 9-24.
    -- Ref: [culler2024] snappy-census-volume-verification.witness.json -/
noncomputable def snappy_figure_eight_volume : ℝ :=
  2 * ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3)

/-- The symbolic figure-eight volume `2 · Cl₂(π/3)` is strictly positive,
    via `QOU.Knot.Cl_2_pi_div_three_pos`. -/
-- Ref: [milnor1982] Bull. Amer. Math. Soc. 6 (1982), 9-24.
theorem snappy_figure_eight_volume_pos : 0 < snappy_figure_eight_volume := by
  unfold snappy_figure_eight_volume
  have h := QOU.Knot.Cl_2_pi_div_three_pos
  linarith

end QOU.Archimedean.SnapPyAxioms
