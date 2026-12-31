import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:split-bundle-reflection-single-norm",
  title: "One cross-block permutation with rank-$2$ reflection invariance collapses a full $R^5$ bilinear form to one norm",
  lean: {
    ref: "qou:QOU.StandardModel.LeftRightOneCoupling.left_right_one_coupling",
    validation: "leanok",
  },
  uses: ["prop:split-bundle-cross-symmetry-single-norm"],
  proofs: ["prf:split-bundle-reflection-single-norm"],
  tags: ["split-bundle", "levi-grading", "bilinear-form", "reflection", "ring-first"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Promoted from Annex C (`prop:left-right-one-coupling`) under bean `qou-axp1` Tranche A4; particle-free `[CommRing R]` full-$R^5$ bilinear-form statement backed directly by `QOU.StandardModel.LeftRightOneCoupling.left_right_one_coupling`.",
    },
  ],
});
