import { conjecture } from "../../schema/builders";

/**
 * LP dual binding for CO₂: linear geometry emerges from optimization.
 */
export default conjecture({
  label: "conj:co2-lp-dual-binding",
  renamedFrom: ["prop:co2-lp-dual-binding"],
  lean: { ref: "qou:QOU.Observations.co2_lp_dual_binding", validation: "not_checked" },
  title: "LP dual selects linear $O{=}C{=}O$ geometry",
  uses: [
    "conj:q-integer-mass-formula",
    "def:co2-molecular-braid",
    "prop:co-lp-dual-binding",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body:
        "**Demoted from prop: to conj: (owner card 2026-12-07, \"Draft all fixes as PRs\").** " +
        "The minimisation over strand orderings is the field `symmetric_minimises` of the Lean hypothesis class `Co2SymmetricSelection`, which has no instance. The bond orders (2,2) from the channel budget are unconditional and are stated after the conjecture.",
    },
  ],
  tags: ["CO2", "LP-dual", "linear", "geometry", "double-bond"],
  computation: {
    engine: "python",
    script: "computations/co_bond_order_active_set.py",
    witness: [
      "computations/co-bond-order-active-set.witness.json",
      "computations/molecular-experimental-refs.witness.json"
    ],
    status: "experimental",
  },
});
