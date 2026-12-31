import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:two-stage-split-norm-ratio-scale-free",
  title: "Two-stage affine elimination: the split norm ratio without the upper scale or unified norm",
  lean: {
    ref: "qou:QOU.StandardModel.BTestWeinbergRG.btest_weinberg_package",
    validation: "leanok",
  },
  uses: ["prop:split-bundle-cross-symmetry-single-norm"],
  proofs: ["prf:two-stage-split-norm-ratio-scale-free"],
  cites: ["giveon-hall-sarid1991", "giunti-kim-lee1991"],
  tags: ["split-bundle", "affine-elimination", "split-norm-ratio", "ring-first"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Promoted from Annex C (`prop:btest-weinberg-unification-scale-free`) under bean `qou-axp1` Tranche A4; particle-free `[CommRing R]` affine elimination identity backed directly by `QOU.StandardModel.BTestWeinbergRG.btest_weinberg_package`.",
    },
  ],
});
