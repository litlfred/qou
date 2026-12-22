import { proof } from "../../schema/builders";

export default proof({
  label: "prf:btest-weinberg-unification-scale-free",
  of: "prop:btest-weinberg-unification-scale-free",
  title:
    "Proof of the two-stage B-test: the Weinberg ratio without the unification scale or the unified coupling",
  uses: [
    "prop:btest-weinberg-unification-scale-free",
  ],
  lean: {
    ref: "qou:QOU.StandardModel.BTestWeinbergRG.btest_weinberg_package",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-18",
      body:
        "Item 1 via `btest_two_stage_projective` (`ring`), item 2 via `btest_two_stage_uv_log` (`ring`), item 3 via `btest_triplet_lr_over_sm_nh2` (`linear_combination (-1) * hEM`); the reading via `btest_triplet_lr_sin2_reading` (`linear_combination`); bundled in `btest_weinberg_package`, `QOU/StandardModel/BTestWeinbergRG.lean`.",
    },
  ],
});
