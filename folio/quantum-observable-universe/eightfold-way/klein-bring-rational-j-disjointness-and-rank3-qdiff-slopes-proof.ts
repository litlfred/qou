import { proof } from "../../schema/builders";

export default proof({
  label: "prf:klein-bring-rational-j-disjointness-and-rank3-qdiff-slopes",
  of: "thm:klein-bring-rational-j-disjointness-and-rank3-qdiff-slopes",
  title:
    "Division-free Tate Weierstrass syzygy, quartic sum-of-squares positivity, three-point quadratic root bound, $3 \\times 3$ companion polynomial algebra, and Newton-polygon convex-hull differences",
  uses: [
    "thm:klein-bring-rational-j-disjointness-and-rank3-qdiff-slopes",
    "thm:bring-genus-adams-cabling-three-generations",
    "rem:colour-tower-ladder",
  ],
  lean: {
    ref: "qou:QOU.EightfoldWay.KleinBringRationalJDisjointnessAndRankThreeQDiffSlopes.rsz_newton_three_slope_sum_and_scalar_vs_companion_splitting",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-17",
      body: "Machine-checked clause-by-clause in `QOU/EightfoldWay/KleinBringRationalJDisjointnessAndRankThreeQDiffSlopes.lean`: Clause 1 via `WeierstrassCurve.c4_cubed_sub_c6_sq` and `klein_and_bring_elliptic_quotients_negative_rational_j`; Clause 2 via `wall6ColourP4_times_32_sum_of_squares`, `split_tate_and_colour_curve_disjoint_from_negative_rational_j`, and `patch_variation_obstruction_and_aether_quadratic_extension`; Clause 3 via `companion3_char_poly_and_cayley_hamilton`, `rsz_newton_three_slope_sum_and_scalar_vs_companion_splitting`, and `gluon_and_fig8_companion3_unimodular_and_stokes_dichotomy`; the r = 1, 2, 4 realisations via `palindromic_companion_slope_realizations_r1_r2_r4` (2026-12-18).",
    },
  ],
});
