import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cleared-algebraic-ellipse-chain",
  renamedFrom: ["prop:kaplan-manohar-ellipse-chain"],
  title: "Cleared algebraic ellipse factorisations and the strict chain $0 < x_1 < x_2 < x_3$",
  lean: {
    ref: "qou:QOU.StandardModel.WeinbergOperatorRgAndChiralQuarkRatio.kaplan_manohar_ellipse_statement",
    validation: "trivial",
  },
  uses: [],
  proofs: ["prf:cleared-algebraic-ellipse-chain"],
  cites: ["kaplan-manohar1986"],
  tags: ["algebraic-ellipse", "ordered-ring", "ring-first"],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-01",
      body: "Moved from Annex C (`prop:kaplan-manohar-ellipse-chain`) under bean `qou-axp1` Tranche A5a (owner move-not-copy ruling, 2027-01-01); kind (`proposition`) and `validation: \"trivial\"` (owner card 2026-12-29, RT-3 rank 3, bean qou-da6d) preserved from source.",
    },
  ],
});
