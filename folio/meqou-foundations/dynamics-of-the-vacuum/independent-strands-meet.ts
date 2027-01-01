import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:independent-strands-meet",
  title: "Independent strands share only the vacuum and exert no force",
  tags: ["sector", "force", "pre-transcription"],
  proofs: ["prf:independent-strands-meet"],
  lean: { ref: "qou:MathlibExt.StrandsSplit.separated_strands", validation: "leanok" },
  uses: ["def:independent-strands", "prop:strands-split", "def:strand-sector", "def:strand-force", "prop:phase-or-force", "prop:sector-independence"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29, 15:28 UTC: \"how do we say categorically with out letters... that we can split the strands alayws (e.g. agreoss Homs and duals?)\", and on the card \"Require the fundamental strands to be independent?\" his tap \"Prove it, don't require it yet\". The condition is a hypothesis; no axiom or definition of a universe changes. Pre-transcription. Epic qou-x2v3." },
  ],
});
