import { proof } from "../../schema/builders";

export default proof({
  label: "prf:b1-soft-sharpness-theorem",
  title: "Argument for non-vanishing of the depth-2 Borel regulator for non-real shape parameters",
  uses: ["conj:b1-soft-sharpness-theorem", "conj:depth-2-identification-bloch-suslin", "prop:borel-partial-resolution", "thm:borel-rank-theorem", "thm:ideal-tetrahedron-volume"],
  cites: ["borel1986", "suslin1991", "bloch2000"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from reader prose during Tranche 12 voice drain (qou-6dtd): The Lean declaration does not prove the non-vanishing: its context record carries a regulator value, a field asserting that the value is non-zero, and a field asserting that non-vanishing implies $\\mathrm{depth}_{\\mathrm{Mik}} \\le \\mathrm{depth}_{\\mathrm{Gon}}$, and the theorem combines the two fields." },
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «Borel's theorem (cited \\cite[§12.2]{borel1974}; Lean statement pending) computes» | «with vertices $0, 1, \\infty, z$, cited \\cite{milnor1982}; Lean statement pending.»" },
  ],
});
