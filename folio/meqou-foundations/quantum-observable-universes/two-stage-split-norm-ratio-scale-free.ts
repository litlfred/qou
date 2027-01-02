import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:two-stage-split-norm-ratio-scale-free",
  renamedFrom: ["prop:btest-weinberg-unification-scale-free"],
  title: "Two-stage affine elimination: the split norm ratio without the upper scale or unified norm",
  lean: {
    ref: "qou:QOU.StandardModel.BTestWeinbergRG.btest_weinberg_package",
  },
  uses: ["prop:split-bundle-cross-symmetry-single-norm"],
  proofs: ["prf:two-stage-split-norm-ratio-scale-free"],
  cites: [
    "giveon-hall-sarid1991",
    "giunti-kim-lee1991",
    "langacker-polonsky1993",
    "deshpande-keith-pal1993",
    "lindner-weiser1996",
    "bertolini-diluzio-malinsky2009",
    "chang-mohapatra-parida1984",
    "mohapatra-senjanovic1980",
    "georgi-quinn-weinberg1974",
  ],
  tags: ["split-bundle", "affine-elimination", "split-norm-ratio", "renormalization-group", "ring-first"],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Proved over arbitrary `[CommRing R]` (`0` `sorry`, `0` custom axioms, `0` `[Field]`, `0` `ℝ`) in `QOU/StandardModel/BTestWeinbergRG.lean`: `btest_two_stage_projective`, `btest_two_stage_uv_log`, `btest_triplet_lr_over_sm_nh2`, bundled as `btest_weinberg_package`; reading `btest_triplet_lr_sin2_reading`." },
  ],
});
