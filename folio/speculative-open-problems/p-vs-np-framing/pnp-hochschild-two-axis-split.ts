import { remark } from "../../schema/builders";

export default remark({
  label: "rem:pnp-hochschild-two-axis-split",
  title: "The two-axis Hochschild obstruction: $HH_0$ cocenter trace blindness versus $HH^1$ root-of-unity outer derivations",
  interprets: "conj:p-vs-np-boundary",
  lean: {
    ref: "qou:QOU.InformationTheory.CocenterTraceFactor",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-16",
      body: "Wires QOU.InformationTheory.CocenterTraceFactor (commutatorSubmodule_le_ker_of_trace, not_trace_of_separates_commutator), QOU.InformationTheory.MagnitudeAxisBoundary (census_blind_to_decision; bean qou-15pq), QOU.InformationTheory.OuterDerivationResidue (trace_comp_innerDerivation_eq_zero; bean qcz20), QOU.InformationTheory.ObstructionGenericity (obstruction_vanishing_locus_finite), and QOU.Core.TauComplexity (wilk_hard vs card_roots_qPoch_le; audits 2026-08-01-pneqnp-in-qou-two-axis-wall-inventory.md, 2026-08-29-pneqnp-gap-inventory-refresh.md).",
    },
  ],
  uses: [
    "conj:p-vs-np-boundary",
    "quantum-observable-universe:prop:block-rigidity",
    "quantum-observable-universe:prop:cocenter-trace-and-outer-derivation-wall",
  ],
  cites: ["geckpfeiffer2000"],
  tags: ["P-vs-NP", "hochschild", "cocenter", "outer-derivations", "roots-of-unity", "rung-1b"],
});
