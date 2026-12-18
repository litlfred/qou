import { proof } from "../../schema/builders";

export default proof({
  label: "prf:knot-eigenbasis-complete",
  title: "Proof of Completeness of the knot-type eigenbasis",
  of: "prop:knot-eigenbasis-complete",
  uses: ["prop:knot-eigenbasis-complete"],
  cites: ["geckpfeiffer2000", "jimbo1986", "wenzl1988", "chari1994guide"],
  lean: { ref: "qou:QOU.Braiding.two_strand_decomposition",
    validation: "not_checked",
  },
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "The Lean sibling checks n = 2 outright; the general case is cited (moved from prose)." },
  ],
});
