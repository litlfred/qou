import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:split-bundle-cross-symmetry-single-norm",
  title: "One cross-block permutation on a $(3, 2)$ split bundle fixes a single bilinear norm and the $3/8$ split norm ratio",
  lean: {
    ref: "qou:QOU.StandardModel.OneMoreSymmetry.one_more_symmetry",
    validation: "leanok",
  },
  uses: ["prop:split-bundle-five-unique"],
  proofs: ["prf:split-bundle-cross-symmetry-single-norm"],
  tags: ["split-bundle", "levi-grading", "bilinear-form", "ring-first"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Promoted from Annex C (`prop:one-more-strand-symmetry`) under bean `qou-axp1` Tranche A4; particle-free `[CommRing R]` bilinear-form statement backed directly by `QOU.StandardModel.OneMoreSymmetry.one_more_symmetry`.",
    },
  ],
});
