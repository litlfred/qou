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
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"(owner card 2026-12-04)\" after \"not the standard one\"." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): Lean: class `NeutronLifetimeWeakBridgeClass` and theorem `neutron_lifetime_weak_bridge_derived` in [`WeakDecayKMSPassivityAndCouplings.lean`](../../quantum-observable-universe/lean/QOU/StandardModel/WeakDecayKMSPassivityAndCouplings.lean)." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-4uqv: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
