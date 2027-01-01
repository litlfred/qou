import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:klein-bring-rational-j-disjointness-and-rank3-qdiff-slopes",
  lean: {
    ref: "qou:QOU.EightfoldWay.KleinBringRationalJDisjointnessAndRankThreeQDiffSlopes.klein_and_bring_elliptic_quotients_negative_rational_j",
    validation: "leanok",
  },
  title:
    "Negative rational $j$-invariants of the Klein and Bring elliptic quotients",
  uses: [
    "meqou-geometry-and-mass:thm:klein-and-bring-elliptic-quotient-j-invariants", "thm:bring-genus-adams-cabling-three-generations",
  ],
  cites: [
    "riera-rodriguez-1992",
    "tate1974",
    "klein1879",
    "elkies1999",
    "cremona1997",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/eightfold_way/sm_wall6_klein_rational_j_rank3_qdiff_probe.py",
    witness:
      "computations/eightfold_way/sm-wall6-klein-rational-j-rank3-qdiff.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  proofs: ["prf:klein-bring-rational-j-disjointness-and-rank3-qdiff-slopes"],
  tags: [
    "eightfold-way",
    "brings-surface",
    "klein-quartic",
    "elliptic-curves",
    "q-difference",
    "newton-polygon",
  ],
  authorNotes: [
    { kind: "caveat", date: "2026-12-29", body: "Split (RT-3 rank 3, owner card 2026-12-29; bean qou-da6d). The bundle stated three independent groups of results under one lean.ref to the conjunction `klein_bring_rational_j_disjointness_and_rank3_qdiff_slopes_statement`. This block keeps its label and now states only item 1, with lean.ref `klein_and_bring_elliptic_quotients_negative_rational_j`. The rest is one result per existing Lean lemma: prop:split-tate-colour-curve-negative-j-disjointness, prop:patch-variation-obstruction-aether-extension, prop:rank3-companion-cayley-hamilton, prop:rsz-three-slope-splitting, prop:palindromic-companion-slope-realizations and prop:unipotent-stokes-commutant-dichotomy. The bundled conjunction stays in Lean unchanged." },
    {
      kind: "status",
      date: "2026-12-17",
      body: "Machine-checked over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `0` `[Field]`, `0` `Matrix`, `0` `classical`, `0` `ℝ`/`ℂ` imports) in `QOU/EightfoldWay/KleinBringRationalJDisjointnessAndRankThreeQDiffSlopes.lean`: `klein_and_bring_elliptic_quotients_negative_rational_j`, `wall6ColourP4_times_32_sum_of_squares`, `split_tate_and_colour_curve_disjoint_from_negative_rational_j`, `patch_variation_obstruction_and_aether_quadratic_extension`, `companion3_char_poly_and_cayley_hamilton`, `rsz_newton_three_slope_sum_and_scalar_vs_companion_splitting`, `gluon_and_fig8_companion3_unimodular_and_stokes_dichotomy`, `hasLowestQOrder_unique`, `gluonCompanion3_laurent_valuations`, `fig8Companion3_laurent_valuations` (over nontrivial `[CommRing R]`, in `R[T;T⁻¹]`), and `aether_quadratic_factorisation`, with zero-instance premise carriers `ModularCurveJInvariantPinPremise` and `RankThreeQDiffStokesSlopePremise`. Certified at 85 decimal places (`q0Anchor = 'proton'`, `0` float64, `0` fitted parameters) in `computations/eightfold_way/sm-wall6-klein-rational-j-rank3-qdiff.witness.json` (audit: `docs/audits/2026-12-17-sm-wall6-klein-rational-j-rank3-qdiff.md`).",
    },
    {
      kind: "status",
      date: "2026-12-18",
      body: "Owner card 2026-12-18 (\"Prove them in Lean and the proof\"): the r = 1, 2, 4 realisations of the (0, -r, -r, 0) profile are machine-checked by `palindromic_companion_slope_realizations_r1_r2_r4` (explicit integer Laurent coefficient lists, evaluated at a unit q with q·qi = 1, with exact q-adic valuations), and the whole statement is bundled in `klein_bring_rational_j_disjointness_and_rank3_qdiff_slopes_statement` (lean.ref). The r = 1 operator is fixed as the unknot coloured-Jones colour-shift companion (X - 1)(X² - (q + q⁻¹)X + 1) (`jonesCompanion3`).",
    },
  ],
});
