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
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): hypothesis class Co2SymmetricSelection (no instance)" },
    {
      kind: "status",
      date: "2026-12-07",
      body:
        "**Open conjecture, tracked by bean `qou-j1of`.** The selection claim is not proved; "+
        "the bean records what remains open.",
    },
  ],
});
