import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:two-bridge-shell-volume",
  title: "Shell-averaged volume of two-bridge links with fixed numerator",
  uses: ["meqou-geometry-and-mass:prop:stern-brocot-located-cuts"],
  cites: ["gueritaud2006", "marche2024-two-bridge-volume"],
  tags: ["tier:speculative", "continued-fractions", "two-bridge-links", "hyperbolic-volume"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-02",
      body: "Recorded on owner instruction from a pasted discussion (issue #10849 thread). The order-of-magnitude statement follows from the Guéritaud–Futer volume bounds and Porter's theorem on mean continued-fraction length; existence of the limit is the open part. No numerical check was run (SnapPy not available in the container). No Lean; no empirical inputs.",
    },
  ],
});
