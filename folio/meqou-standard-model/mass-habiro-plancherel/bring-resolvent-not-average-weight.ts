import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-resolvent-not-average-weight",
  title: "The Bring resolvent is not a normalised colour weight",
  lean: { ref: "qou:QOU.BraidKnot.resolvent_not_average_weight" },
  uses: ["def:bring-resolvent", "meqou-foundations:def:bar-involution", "meqou-geometry-and-mass:prop:colour-weighted-channel-collapse"],
  cites: [],
  proofs: ["prf:bring-resolvent-not-average-weight"],
  tags: ["bring-surface", "resolvent", "colour-weight", "provable"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Owner card tap 2026-12-27 10:59:48Z, option \"Correct text, add proofs\" on \"Correct the passage on the n = 10 colour weight?\". Lean proof in pn-averaging-uniqueness.lean. Weighting by the quark types is not excluded; only a weight that is the same for all nine pairs is." },
  ],
});
