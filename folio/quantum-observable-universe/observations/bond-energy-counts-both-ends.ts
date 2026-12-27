import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind the conditional row binding_two_ended_projector_share (owner tap 2026-12-18 14:55Z).
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default conjecture({
  label: "conj:bond-energy-counts-both-ends",
  title: "A bond's energy counts both of its ends",
  lean: { ref: "qou:QOU.Nuclear.TwoEndedProjectorShare.BondEnergyCountsBothEnds" },
  uses: ["conj:bond-share-is-projector-trace"],
  tags: ["nuclear-binding", "edge-share"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-18",
      body: "Tracked by bean qou-h1e0: what proves, refutes or supersedes this conjecture. Audit `docs/audits/2026-12-18-two-ended-projector-share.md`; probe `computations/probes/two_ended_projector_share/` (preregistered).",
    },
  ],
});
