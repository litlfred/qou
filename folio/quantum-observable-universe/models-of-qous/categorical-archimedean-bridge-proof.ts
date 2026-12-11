import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-archimedean-bridge",
  of: "prop:categorical-archimedean-bridge",
  authorNotes: [
    {
      kind: "caveat",
      date: "2026-12-11",
      body: "Moved from the prose (voice-leak ratchet). The Lean declaration QOU.categorical_archimedean_bridge returns a structure field bridge asserting tau(pi_V o d) = contactOp for an otherwise unconstrained morphism contactOp; it assumes the square itself, which is more than the compatibility hypothesis of the statement, and does not compute the bottom arrow. Its proj_V >> d_classical composes pi_V before d in diagrammatic order, the reverse of pi_V o d.",
    },
  ],
});
