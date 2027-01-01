import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cleared-algebraic-ellipse-chain",
  title: "Cleared algebraic ellipse factorisations and the strict chain $0 < x_1 < x_2 < x_3$",
  lean: {
    ref: "qou:QOU.StandardModel.WeinbergOperatorRgAndChiralQuarkRatio.kaplan_manohar_ellipse_statement",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:cleared-algebraic-ellipse-chain"],
  cites: ["kaplan-manohar1986"],
  tags: ["algebraic-ellipse", "ordered-ring", "ring-first"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Promoted from Annex C (`prop:kaplan-manohar-ellipse-chain`) under bean `qou-axp1` Tranche A5a; particle-free `[CommRing R]` / strictly ordered ring statement backed directly by `QOU.StandardModel.WeinbergOperatorRgAndChiralQuarkRatio.kaplan_manohar_ellipse_statement`.",
    },
  ],
});
