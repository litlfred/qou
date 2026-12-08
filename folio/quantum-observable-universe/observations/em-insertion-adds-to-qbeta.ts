import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind the labelled "with EM insertion" comparison column of the m_n row
 * (owner, 2026-12-06: "Wire conditional"). Axiomatised as a content-bearing Lean class with
 * no instance; a comparison arm, never a derived row.
 */
export default conjecture({
  label: "conj:em-insertion-adds-to-qbeta",
  title: "The raw all-pairs charge insertion adds to $Q_\\beta$",
  lean: { ref: "qou:QOU.Nuclear.EMInsertionNeutronMass.EMInsertionAddsToQ" },
  tags: ["beta-decay", "neutron-mass"],
  uses: ["conj:decay-energy-scale"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-6g8w: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
