import { proof } from "../../schema/builders";

export default proof({
  label: "prf:b1-torus-knot-rows-theorem",
  of: "prop:b1-torus-knot-rows-theorem",
  title: "Proof of the period depths at the torus-knot rows",
  uses: ["prop:b1-torus-knot-rows-theorem", "meqou-geometry-and-mass:prop:torus-links-not-hyperbolic", "meqou-geometry-and-mass:prop:torus-link-simplicial-volume-zero", "meqou-geometry-and-mass:thm:torus-knot-kashaev-volume-zero"],
  cites: ["dubois-kashaev2007"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from reader prose during Tranche 12 voice drain (qou-6dtd): The Lean declaration takes a context record whose fields are the Bloch--Suslin input, the torus-knot volume-conjecture input (named after Garoufalidis--L\u00ea in Lean) and an implication from both to the row statement for every coprime pair; the theorem applies that implication, so the row statement enters Lean as an assumption." },
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «as exceptional fibres, cited \\cite{thurston1978}; Lean statement pending.» | «the input named in item 3, cited \\cite{kashaev-tirkkonen2014}; Lean statement pending.»" },
  ],
  citedSteps: [{ cite: "dubois-kashaev2007" }, { cite: "kashaev-tirkkonen2014" }],
});
