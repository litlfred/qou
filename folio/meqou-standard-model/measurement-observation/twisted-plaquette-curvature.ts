import { proposition } from "../../schema/builders";

/**
 * A U(1) twist on a cell complex: phases on edges; the curvature on a face is the
 * holonomy minus one. Owner card 2026-12-15 (step C), bean qou-ktne.
 */
export default proposition({
  label: "prop:twisted-plaquette-curvature",
  title: "Curvature of a twisted face is the holonomy minus one",
  lean: {
    ref: "qou:QOU.Observations.TwistedCellDirac.plaquette_flat_iff",
    validation: "not_checked",
  },
  uses: ["prop:curved-hodge-dirac-square", "meqou-foundations:prop:cellular-dirac-bridge"],
  tags: ["dirac", "curvature", "holonomy", "peierls", "twist", "cell-complex"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Lean `QOU.Observations.TwistedCellDirac.plaquette_curvature`, `plaquette_flat_iff` (sorry-free). The twist is a unit phase per edge of the complex the whole particle moves on, not a phase on braid strands (owner ruling 2026-11-22: U(1) lines cannot sit on strands)." },
  ],
});
