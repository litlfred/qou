import { proof } from "../../schema/builders";

export default proof({
  label: "prf:b1-figure-8-row-theorem",
  of: "conj:b1-figure-8-row-theorem",
  title: "Argument for the depth correspondence at the figure-8 row (Bloch--Suslin + Murakami--Murakami)",
  uses: ["conj:b1-figure-8-row-theorem", "conj:depth-2-identification-bloch-suslin", "prop:borel-partial-resolution"],
  cites: [
    "murakami-murakami2001",
    "andersen-hansen2006",
    "murakami2008-acta-vietnam",
    "borel1974",
    "thurston1978",
    "milnor1982",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from reader prose during Tranche 12 voice drain (qou-6dtd): The Lean declaration records only the depth index $2$ and the non-vanishing of the Bloch--Wigner value as fields of a context record, not the generation statement." },
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «Borel's theorem (cited \\cite[§12.2]{borel1974}; Lean statement pending) gives» | «each of volume $D(\\zeta_6)$, cited \\cite{milnor1982}; Lean statement pending.»" },
  ],
});
