import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:btest-weinberg-unification-scale-free",
  lean: {
    ref: "qou:QOU.StandardModel.BTestWeinbergRG.btest_weinberg_package",
  },
  title:
    "Two-stage B-test: the Weinberg ratio without the unification scale or the unified coupling",
  uses: ["meqou-foundations:prop:two-stage-split-norm-ratio-scale-free", "thm:two-stage-weinberg-chiral-threshold-rg"],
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
  proofs: ["prf:btest-weinberg-unification-scale-free"],
  tags: [
    "appendix",
    "standard-model",
    "weinberg-angle",
    "renormalization-group",
    "left-right-symmetry",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-18",
      body:
        "Proved over arbitrary `[CommRing R]` (`0` `sorry`, `0` custom axioms, `0` `[Field]`, `0` `ℝ`) in `QOU/StandardModel/BTestWeinbergRG.lean`: `btest_two_stage_projective`, `btest_two_stage_uv_log`, `btest_triplet_lr_over_sm_nh2`, bundled as `btest_weinberg_package`; the `sin²θ_W` reading is `btest_triplet_lr_sin2_reading` (inverses of `4` and `3u_EM` as hypotheses, `30 t_R = ℓ_R`); the module also proves the single-stage, three-stage and other cleared instances. Compiled with lean-direct against the restored Mathlib cache (v4.24.0). Owner card 2026-12-18 \"Yes, plus Lean and prior art\". No measured value enters; the numerical reading (0.2298 at k_R = 14, -0.0030 per rung) lives in ACCURACY footnote [16] of Table 3.3a.",
    },
  ],
});
