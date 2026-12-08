import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (PR #10883 reworked as
 * Conditional, owner card 2026-12-07 "Rework it as Conditional").
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default conjecture({
  label: "conj:fcc-discrete-poisson-coulomb",
  title: "FCC discrete Poisson Coulomb for the helium-3 to tritium split",
  lean: { ref: "qou:QOU.Nuclear.FccDiscretePoissonCoulomb.FccDiscretePoissonCoulombClass" },
  tags: ["coulomb", "fcc-lattice", "mirror-nuclei"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-nkm8: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
