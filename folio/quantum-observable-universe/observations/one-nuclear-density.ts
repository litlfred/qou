import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind the Conditional scorecard row `binding_one_density` (owner card 2026-12-07
 * 02:12Z, "Record + one-density column"). Axiomatised as a content-bearing Lean class with no
 * instance. Audit: docs/audits/2026-12-07-one-density-three-radii.md (issue #12686).
 */
export default conjecture({
  label: "conj:one-nuclear-density",
  title: "Coulomb, shell term and Pauli ladder read one nuclear density",
  lean: { ref: "qou:QOU.Nuclear.OneDensityThreeReadings.OneDensity" },
  tags: ["coulomb", "nuclear-radius", "binding", "shell-term", "pauli-ladder"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-djv9: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
