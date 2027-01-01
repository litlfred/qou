import { proof } from "../../schema/builders";

export default proof({
  of: "prop:elementary-strand-force",
  label: "prf:elementary-strand-force",
  title: "Proof: Elementary strands act on themselves",
  lean: { ref: "qou:MathlibExt.StrandsSplit.elementary_strand", validation: "leanok" },
  uses: ["prop:elementary-strand-force", "def:elementary-strand", "prop:phase-or-force"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29: 16:05 UTC \"can we make that a part of DEFINTION of say easier. combersume statement in S0\", and at 16:06 UTC his tap \"Yes, and test it for W3\" on the card \"Define 'elementary strand' in Volume I and use it in S0?\". A name, not an axiom: no axiom of a universe changes. Epic qou-x2v3." },
  ],
});
