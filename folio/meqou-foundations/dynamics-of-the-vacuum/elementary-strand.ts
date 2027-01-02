import { definition } from "../../schema/builders";

export default definition({
  label: "def:elementary-strand",
  title: "Elementary strand",
  defines: ["elementary-strand"],
  tags: ["strand", "force", "pre-transcription"],
  lean: { ref: "qou:MathlibExt.StrandsSplit.Elementary", validation: "leanok" },
  uses: ["def:strand-force", "meqou-annexes:rem:glossary-braided-monoidal-category", "def:strand-degree", "cor:vacuum-ring"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29: 16:05 UTC \"can we make that a part of DEFINTION of say easier. combersume statement in S0\", and at 16:06 UTC his tap \"Yes, and test it for W3\" on the card \"Define 'elementary strand' in Volume I and use it in S0?\". A name, not an axiom: no axiom of a universe changes. Epic qou-x2v3." },
  ],
});
