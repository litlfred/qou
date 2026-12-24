import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind the conditional row binding_projector_bond_share (owner taps 2026-12-18 14:39Z, 14:40Z).
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default conjecture({
  label: "conj:bond-share-is-projector-trace",
  title: "A bond's share is the trace of its channel projector",
  lean: { ref: "qou:QOU.Nuclear.ProjectorBondShare.BondShareIsProjectorTrace" },
  uses: ["conj:closed-edge-carries-turnback"],
  tags: ["nuclear-binding", "edge-share"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-18",
      body: "Tracked by bean qou-h1e0: what proves, refutes or supersedes this conjecture. Audit `docs/audits/2026-12-18-projector-bond-share.md`; probe `computations/probes/projector_bond_share/` (preregistered).",
    },
  ],
});
