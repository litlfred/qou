import { conjecture } from "../../schema/builders";

/**
 * Reading L for the quartet cell (owner tap 2026-12-18 15:57Z, "Both, half first"). Axiomatised as a
 * content-bearing Lean class with no instance.
 */
export default conjecture({
  label: "conj:quartet-bonds-close-loop",
  title: "A complete quartet closes its bonds' cup–caps into loops",
  lean: { ref: "qou:QOU.Nuclear.QuartetLoopHalf.QuartetBondsCloseLoop" },
  uses: ["conj:bond-energy-counts-both-ends", "conj:bond-share-is-projector-trace", "meqou-geometry-and-mass:prop:sl4-fundamental-quartet-zero-weight-closure"],
  tags: ["nuclear-binding", "edge-share", "wigner-quartet"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-18",
      body: "Tracked by bean qou-h1e0: what proves, refutes or supersedes this conjecture. Preregistered computations/probes/quartet_count_shape/PREREGISTRATION-loop-half.md (commit 38992a6721); results RESULTS-loop-half.md. Audit docs/audits/2026-12-18-quartet-loop-half.md.",
    },
  ],
});
