import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (owner, 2026-12-04:
 * "condtional needs conjecture in a paper and llinked in things like accuracy dashboard").
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default conjecture({
  label: "conj:neutron-outer-radiative-dressing",
  title: "Outer radiative dressing of the neutron-decay electron",
  lean: { ref: "qou:QOU.StandardModel.NeutronOuterRadiativeCorrection.OuterRadiativeDressingClass" },
  tags: ["beta-decay"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): Lean: class `OuterRadiativeDressingClass` in [`NeutronOuterRadiativeCorrection.lean`](../../quantum-observable-universe/lean/QOU/Transcendental/StandardModel/NeutronOuterRadiativeCorrection.lean)." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-lpih: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
