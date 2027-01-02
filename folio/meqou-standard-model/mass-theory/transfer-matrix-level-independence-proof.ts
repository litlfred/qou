import { proof } from "../../schema/builders";

export default proof({
  label: "prf:transfer-matrix-level-independence",
  renamedFrom: ["prf:transfer-matrix-level-independence-sketch", "rem:transfer-matrix-level-independence-argument"],
  title: "Proof of the level independence of the Markov trace",
  uses: [
    "prop:transfer-matrix-level-independence",
    "prop:writhe-normalised-markov-invariance",
    "meqou-foundations:prop:markov-theorem",
    "meqou-foundations:prop:alexander-theorem",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Was the proof of the former prop:transfer-matrix-level-independence. The block is now conj:transfer-matrix-level-independence (bean qou-8nrb), so this text is the argument towards it, not a proof." },
    { kind: "status", date: "2026-12-27", body: "The block is a proposition again, and this text is its full proof." },
  ],
});
