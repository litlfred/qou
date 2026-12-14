import { proof } from "../../schema/builders";

export default proof({
  label: "prf:euler-char-stability",
  title: "Proof of Stability of the Euler characteristic",
  uses: ["prop:euler-char-stability", "prop:jet-prolongation"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from the block prose by the jargon/voice drain (2026-12-14): The Lean declaration `QOU.Torsion.trace_id_tower` checks part (1) in the module model ... Additivity of the quantum dimension in a general pivotal category is the cited fact \\cite{egno2015} and is not formalised." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([trace ledger](#rem:trace-ledger))" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): , which is handled in the [archimedean proof](#prf:euler-char-stability-C)" },
  ],
});
