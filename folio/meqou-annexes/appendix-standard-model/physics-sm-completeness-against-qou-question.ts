import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:physics-sm-completeness-against-qou",
  title:
    "No balanced-writhe neutral state on four or more strands",
  conjectureKind: "formal",
  lean: {
    ref: "qou:QOU.StandardModel.NeutralStateHigherStrands.NoNeutralStateFourOrMore",
  },
  uses: [
    "meqou-standard-model:def:standard-model",
    "meqou-foundations:prop:hecke-braid-three-faithful",
    "thm:qou-operator-exhaustion-vs-physics-sm",
    "meqou-foundations:conj:groupoid-hecke-realization",
    "prop:balanced-writhe-neutral-state-low-strands",
  ],
  cites: [
    "bharathram-birman-brendle2026-burau4",
  ],
  tags: [
    "appendix",
    "standard-model",
    "open-problem",
    "operator-completeness",
    "dark-sector",
    "hecke-kernel",
    "key-result",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Restated under the owner's card tap of 2027-01-01 19:55:52Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQM7i4tTQWFrcaxQJYDjdHaW8, option \"Yes, all twelve\"). The question of three blocks is now one precise conjecture: no balanced-writhe neutral state on n >= 4 strands. The two branches are in the Recycle Bin. The part about operators from non-Markov averages is a reading in the text, because surviving at low energy is not defined. Lean: `NoNeutralStateFourOrMore` and the proved implication `noNeutralState_of_injective`. In the Lean statement the predicate \"the closure is split\" is a parameter, because link closures are not in the library; that a neutral braid is pure is argued in the text only. The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-sm-annex-eightfold/`." },
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Tracked by bean qou-w8a4: packages the zero-instance primary formal-question class `QOU.StandardModel.StandardModelCompletenessAndObstructions.PhysicsSmCompletenessAgainstQouQuestion` together with the conditional dichotomy `physics_sm_ir_completeness_exclusive_dichotomy` and constructive consistency proof `physicsSmCompletenessAgainstQouQuestion_both_branches_consistent` (`(27, 0, 0)` infrared-complete vs `(28, 1, 0)` `ker rho_{G_SM}`-incomplete) in `QOU/StandardModel/StandardModelCompletenessAndObstructions.lean`, paired with 85-dps dimensionless suppression evaluations (`selected = none`, `0` float64) in `computations/standard_model/sm-completeness-and-obstructions.witness.json`.",
    },
  ],
});
