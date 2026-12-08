import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (owner, 2026-12-04:
 * "condtional needs conjecture in a paper and llinked in things like accuracy dashboard").
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default conjecture({
  label: "conj:neutron-lifetime-weak-bridge",
  title: "Free-neutron lifetime from the Fermi golden rule on the model couplings",
  lean: { ref: "qou:QOU.StandardModel.NeutronLifetimeWeakBridgeClass" },
  tags: ["weak-interaction", "neutron-lifetime"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-4uqv: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
