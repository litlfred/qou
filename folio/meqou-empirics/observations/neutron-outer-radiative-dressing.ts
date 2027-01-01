import { remark } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (owner, 2026-12-04:
 * "condtional needs conjecture in a paper and llinked in things like accuracy dashboard").
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default remark({
  label: "rem:neutron-outer-radiative-dressing",
  renamedFrom: ["conj:neutron-outer-radiative-dressing"],
  title: "Reading: the outer radiative dressing of the neutron-decay electron is Sirlin's function",
  uses: ["prop:sirlin-outer-dressing-endpoint"],
  lean: { ref: "qou:QOU.StandardModel.NeutronOuterRadiativeCorrection.OuterRadiativeDressingClass" },
  tags: ["beta-decay"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 16:52:05Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM74SCekX9hU3DFztbkaTRYE), option \"Yes, all five, one PR each\", applying the one-rule ruling of 2027-01-01 (a proved fact plus a reading becomes a proposition plus a remark marked as a reading). Was conj:neutron-outer-radiative-dressing. The proved facts (the factor turns negative near the endpoint; the endpoint coefficient is an emission integral) are now prop:sirlin-outer-dressing-endpoint. The identification with Sirlin's function is a reading; the Lean class OuterRadiativeDressingClass is kept as its formal shape, and the neutron-lifetime accuracy rows stay conditional on it. Old text in fsh-guts/retired-blocks/one-rule-2027-01-01-dtg4/ (1da5dc12d4). Bean qou-lpih. No number changes." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): Lean: class `OuterRadiativeDressingClass` in [`NeutronOuterRadiativeCorrection.lean`](../../quantum-observable-universe/lean/QOU/Transcendental/StandardModel/NeutronOuterRadiativeCorrection.lean)." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-lpih: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
