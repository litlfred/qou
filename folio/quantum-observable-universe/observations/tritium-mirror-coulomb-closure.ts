import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (owner, 2026-12-04:
 * "condtional needs conjecture in a paper and llinked in things like accuracy dashboard").
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default conjecture({
  label: "conj:tritium-mirror-coulomb-closure",
  title: "Strong charge symmetry $\\chi_{pp} = \\chi_{nn}$ on the three-nucleon triangle",
  lean: { ref: "qou:QOU.Nuclear.NineStrandConditionalDischarge.StrongChargeSymmetryK3" },
  tags: ["beta-decay", "tritium", "mirror-nuclei"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-af5p: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
