import { proof } from "../../schema/builders";

export default proof({
  label: "prf:two-port-transfer-channel-calculus",
  of: "prop:two-port-transfer-channel-calculus",
  uses: [
    "prop:two-port-transfer-channel-calculus",
    "meqou-foundations:prop:kron-reduction",
  ],
  tags: ["appendix", "standard-model", "transfer-matrix", "kron-reduction"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «verified in the Lean module by ring normalisation,»" },
  ],
});
