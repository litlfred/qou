import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:simple-strands-split",
  title: "Strands made of simple objects, and a third strand",
  tags: ["sector", "simple-objects", "pre-transcription"],
  proofs: ["prf:simple-strands-split"],
  lean: { ref: "qou:MathlibExt.StrandsSplit.simple_strands_split", validation: "leanok" },
  uses: ["def:independent-strands", "prop:strands-split", "def:strand-sector"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29, 15:28 UTC: \"how do we say categorically with out letters... that we can split the strands alayws (e.g. agreoss Homs and duals?)\", and on the card \"Require the fundamental strands to be independent?\" his tap \"Prove it, don't require it yet\". The condition is a hypothesis; no axiom or definition of a universe changes. Pre-transcription. Epic qou-x2v3." },
  ],
});
