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
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): (`shift_eq`, `shift_eq_flavour`) | Lean: class `EMInsertionAddsToQ` in [`EMInsertionNeutronMass.lean`](../lean/QOU/Nuclear/EMInsertionNeutronMass.lean). Decomposition: [`docs/audits/2026-12-06-neutron-mass-offset-decomposition.md`](../../../docs/audits/2026-12-06-neutron-mass-offset-decomposition.md)." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-6g8w: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
