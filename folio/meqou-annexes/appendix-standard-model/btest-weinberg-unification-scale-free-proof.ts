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
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Former wording: so it holds in any commutative ring; in the Lean proof `ring` checks the expanded form directly. | The Lean proof is the single certificate `linear_combination (-1) * hEM`. | The Lean check is `btest_triplet_lr_sin2_reading`, which takes $c$, $d$ and $30 t_R = \\ell_R$ as hypotheses over the same commutative ring and closes with one `linear_combination` built on item 3." },
    {
      kind: "status",
      date: "2026-12-18",
      body:
        "Item 1 via `btest_two_stage_projective` (`ring`), item 2 via `btest_two_stage_uv_log` (`ring`), item 3 via `btest_triplet_lr_over_sm_nh2` (`linear_combination (-1) * hEM`); the reading via `btest_triplet_lr_sin2_reading` (`linear_combination`); bundled in `btest_weinberg_package`, `QOU/StandardModel/BTestWeinbergRG.lean`.",
    },
  ],
});
