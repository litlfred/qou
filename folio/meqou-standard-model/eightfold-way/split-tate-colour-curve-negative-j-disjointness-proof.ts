import { proof } from "../../schema/builders";

export default proof({
  label: "prf:split-tate-colour-curve-negative-j-disjointness",
  of: "prop:split-tate-colour-curve-negative-j-disjointness",
  title: "Proof of real split-nome Tate curves and the colour spectral curve are disjoint from every negative rational $j$-invariant",
  uses: ["prop:split-tate-colour-curve-negative-j-disjointness"],
  lean: {
    ref: "qou:QOU.EightfoldWay.KleinBringRationalJDisjointnessAndRankThreeQDiffSlopes.split_tate_and_colour_curve_disjoint_from_negative_rational_j",
    validation: "not_checked",
  },
});
