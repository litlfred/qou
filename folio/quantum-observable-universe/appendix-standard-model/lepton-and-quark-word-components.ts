import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:lepton-and-quark-word-components",
  title: "The electron word closes to two components and loses its bare strand to leave the neutrino word, while the Borromean quark strands are framing-zero unknots",
  lean: { ref: "qou:QOU.StandardModel.StrandComponentLedger.minimal_chiral_two_strand_closure_iff" },
  uses: ["prop:pure-braids-and-independent-labels"],
  tags: ["braid-closure", "linking-number", "framing", "lepton-words"],
  proofs: ["prf:lepton-and-quark-word-components"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster I part 2). Covers StrandComponentLedger. Exact combinatorics on explicit words, decided by decide. Sorry-free, no measured value." },
  ],
});
