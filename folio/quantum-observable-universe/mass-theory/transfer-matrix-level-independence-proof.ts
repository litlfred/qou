import { remark } from "../../schema/builders";

export default remark({
  label: "rem:transfer-matrix-level-independence-argument",
  renamedFrom: ["prf:transfer-matrix-level-independence"],
  interprets: "conj:transfer-matrix-level-independence",
  uses: [
    "conj:transfer-matrix-level-independence",
    "lem:tmli-constituent-composite-agreement",
    "conj:vertex-is-exceptional-divisor",
    "thm:markov-trace-ring-level",
    "thm:markov-trace-product",
    "prop:writhe-normalised-markov-invariance",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Was the proof of the former prop:transfer-matrix-level-independence. The block is now conj:transfer-matrix-level-independence (bean qou-8nrb), so this text is the argument towards it, not a proof." },
  ],
});
