import { definition } from "../../schema/builders";

export default definition({
  label: "def:fixed-strand-q-ilp",
  defines: ["fixed-strand-q-ilp", "inactive-pair"],
  lean: { ref: "qou:QOU.StandardModel.FixedStrandQILP.cost" },
  title: "The q-ILP with a fixed number of strands",
  uses: ["def:confinement-ilp", "meqou-standard-model:def:confined-particle", "meqou-standard-model:def:labelled-mass-trace"],
  tags: ["ilp", "confinement", "strand-count", "inactive-pair", "gluon", "beta-decay"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body:
        "Owner, 2026-12-27 12:04Z, 12:18Z and card tap 12:30Z (\"Yes, both changes\"): the number of strands is conserved, some strands may be inactive, and the updated q-ILP is used. The label sentence (quark or lepton pairs) follows def:labelled-mass-trace, which lists no colour-only strand. Results and open points: docs/audits/2026-12-27-q-ilp-with-a-fixed-number-of-strands.md. The confined-link condition and the same-generation sentence were added on the owner card tap of 14:01Z (\"Add both, then merge\"): without the first the empty braid is the minimum. The Lean file counts strands and orders the cost; the constraints are not encoded there. Two nucleons do not bind in this problem: side by side costs 12 crossings, a joined neutral state at least 16 (hand proof in the audit).",
    },
  ],
});
