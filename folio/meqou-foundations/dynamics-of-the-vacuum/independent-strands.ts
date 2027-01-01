import { definition } from "../../schema/builders";

export default definition({
  label: "def:independent-strands",
  title: "Independent strands",
  defines: ["independent-strands"],
  tags: ["sector", "duals", "pre-transcription"],
  cites: ["mueger2003-modular", "dgno2010"],
  lean: { ref: "qou:MathlibExt.StrandsSplit.Separated", validation: "leanok" },
  uses: ["def:strand-sector", "meqou-annexes:rem:glossary-monoidal-category", "def:rigid-monoidal-category", "cor:vacuum-ring", "def:strand-degree"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29, 15:28 UTC: \"how do we say categorically with out letters... that we can split the strands alayws (e.g. agreoss Homs and duals?)\", and on the card \"Require the fundamental strands to be independent?\" his tap \"Prove it, don't require it yet\". The condition is a hypothesis; no axiom or definition of a universe changes. Pre-transcription. Epic qou-x2v3." },
  ],
});
