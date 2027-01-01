import { remark } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (owner, 2026-12-04:
 * "condtional needs conjecture in a paper and llinked in things like accuracy dashboard").
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default remark({
  label: "rem:neutron-lifetime-weak-bridge",
  renamedFrom: ["conj:neutron-lifetime-weak-bridge"],
  title: "Reading: the free-neutron lifetime follows the Fermi golden rule on the model couplings",
  uses: ["ident:electroweak-vev-fixed-point"],
  lean: { ref: "qou:QOU.StandardModel.NeutronLifetimeWeakBridgeClass" },
  tags: ["weak-interaction", "neutron-lifetime"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 16:52:05Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM74SCekX9hU3DFztbkaTRYE), option \"Yes, all five, one PR each\", applying the one-rule ruling of 2027-01-01 (a physical reading becomes a remark marked as a reading). Was conj:neutron-lifetime-weak-bridge. That the model couplings enter the standard rate law unchanged is a reading, not a statement the model can prove or refute. The Lean class NeutronLifetimeWeakBridgeClass is kept as its formal shape, and the neutron-lifetime accuracy rows stay conditional on it. Old text in fsh-guts/retired-blocks/one-rule-2027-01-01-dtg4/ (2c76ce4f1e). Bean qou-4uqv. No number changes." },
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"(owner card 2026-12-04)\" after \"not the standard one\"." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): Lean: class `NeutronLifetimeWeakBridgeClass` and theorem `neutron_lifetime_weak_bridge_derived` in [`WeakDecayKMSPassivityAndCouplings.lean`](../../quantum-observable-universe/lean/QOU/StandardModel/WeakDecayKMSPassivityAndCouplings.lean)." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-4uqv: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
