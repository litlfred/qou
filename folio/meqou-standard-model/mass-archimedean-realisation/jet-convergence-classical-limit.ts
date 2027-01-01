import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:jet-convergence-classical-limit",
  renamedFrom: ["conj:jet-convergence-classical-limit"],
  title: "A bound for the share of the standard channel",
  lean: { ref: "qou:QOU.BraidKnot.ClassicalShare.standard_channel_bound", validation: "leanok" },
  uses: ["meqou-foundations:prop:standard-channel-share-upper-bound", ],
  cites: ["feray-meliot2012"],
  tags: ["convergence", "classical-limit", "branching-rule", "wedderburn", "symmetric-group"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Was the conjecture that the share of a channel tends to its share of the q-dimensions; false for every q > 1. Restated and proved on owner card 2026-12-27; the corrected limit is prop:classical-share-limit. The former text is in the Recycle Bin, fsh-guts/retired-blocks/six-conjecture-classes." },
    { kind: "caveat", date: "2026-12-04", body: "Fitted input (owner ruling 2026-12-04, \"Label as fitted; derive later\"): the constant C_q ≈ 0.088 in the SkewSYT `ConvergenceBound` docstring, and the cumulative 2.83 × C_q ≈ 0.25 MeV that follows from it, are sized to data, not derived. Derivation or retirement of C_q for the d_q²/[k]_q! weight is tracked in bean `qou-alds`." },
  ],
});
