import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind the labelled "one-sided weak vertex" comparison columns of the m_n row
 * (owner, 2026-12-06: a Conditional that beats the current values may be used if a framework exists).
 * Content-bearing Lean class with no instance; a comparison arm, never a derived row.
 */
export default conjecture({
  label: "conj:one-sided-vertex-normalisation",
  title: "A one-sided right-handed weight replaces the symmetric average at both weak vertices of $Q_\\beta$",
  lean: { ref: "qou:QOU.Nuclear.OneSidedVertexNormalisation.TwoVertexOneSided" },
  tags: ["beta-decay", "neutron-mass"],
  uses: ["conj:decay-energy-scale"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-k41e: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
