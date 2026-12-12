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
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean declaration does not formalise this argument. Its data fix $q$ real, positive and different from $1$, which supplies the root-of-unity hypothesis above, but the trace it exhibits is a placeholder that does not depend on the Hecke algebra, so the detection statement it proves carries no information about $V^{\\otimes n}$." },
  ],
});
