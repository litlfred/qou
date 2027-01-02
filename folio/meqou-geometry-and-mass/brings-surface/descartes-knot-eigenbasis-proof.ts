import { proof } from "../../schema/builders";

export default proof({
  label: "prf:descartes-knot-eigenbasis",
  title: "Proof of knot eigenbasis completeness for a Descartes universe",
  uses: [
    "cor:descartes-knot-eigenbasis",
    "meqou-foundations:prop:knot-eigenbasis-complete",
    "cor:descartes-braid-structure",
    "meqou-foundations:thm:jones-markov-trace",
    "prop:markov-trace-recursive-reducer",
  ],
  cites: ["jimbo1986"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-23",
      body: "The Hecke relation of the braiding and the Markov property of the quantum trace are computed in the text instead of cited.",
    },
    { kind: "note", date: "2026-12-11", body: "Narrative of the Lean theorem `QOU.Archimedean.descartes_knot_eigenbasis_schurWeyl` (fill-lean, bean qou-qy9v). The earlier citation-only proof and its placeholder-Lean note are in fsh-guts at retired-blocks/brings-surface/2026-12-11-fill-lean-W2." },
  ],
});
