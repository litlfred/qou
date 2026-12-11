import { proof } from "../../schema/builders";

export default proof({
  label: "prf:descartes-knot-eigenbasis",
  title: "Proof of knot eigenbasis completeness for a Descartes universe",
  uses: [
    "cor:descartes-knot-eigenbasis",
    "prop:knot-eigenbasis-complete",
    "cor:descartes-braid-structure",
    "thm:jones-markov-trace",
  ],
  cites: ["jimbo1986", "jones1987"],
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "Narrative of the Lean theorem `QOU.Archimedean.descartes_knot_eigenbasis_schurWeyl` (fill-lean, bean qou-qy9v). The earlier citation-only proof and its placeholder-Lean note are in fsh-guts at retired-blocks/brings-surface/2026-12-11-fill-lean-W2." },
  ],
});
