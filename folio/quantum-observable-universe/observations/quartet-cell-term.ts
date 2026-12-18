import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind the conditional rows binding_quartet_cell_law_h and binding_quartet_cell_law_l2
 * (owner tap 2026-12-18 15:45Z, "Derive W4 in Lean, then wire"). Axiomatised as a content-bearing
 * Lean class with no instance.
 */
export default conjecture({
  label: "conj:quartet-cell-term",
  title: "Each complete quartet carries half its bond energy as a cell term",
  lean: { ref: "qou:QOU.Nuclear.QuartetK4Share.QuartetCellTerm" },
  uses: ["prop:quartet-weight-not-port-share"],
  tags: ["nuclear-binding", "wigner-quartet"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-18",
      body: "Tracked by bean qou-h1e0: what proves, refutes or supersedes this conjecture. Probe computations/probes/quartet_count_shape/ (PREREGISTRATION-quartet-weight.md, commit 67daac2207, NOT blind: the level was seen before the candidate was written). Audit docs/audits/2026-12-18-quartet-k4-share.md.",
    },
  ],
});
