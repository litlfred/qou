import { proposition } from "../../schema/builders";

/**
 * CO₂: the bond orders are (2, 2), and the strand order does not separate
 * O C O from C O O.
 */
export default proposition({
  label: "prop:co2-lp-dual-binding",
  proofs: ["prf:co2-lp-dual-binding"],
  renamedFrom: ["conj:co2-lp-dual-binding"],
  lean: {
    ref: "qou:QOU.Molecular.SelectionStatements.co2_bond_orders_and_tie",
    validation: "not_checked",
  },
  title: "$CO_2$ has two double bonds, and its strand order does not fix its shape",
  uses: ["def:co2-molecular-braid", "prop:co-lp-dual-binding"],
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
    {
      kind: "status",
      date: "2026-12-27",
      body:
        "Replaces the conjecture that the strand order selects the straight molecule (bean `qou-j1of`, `docs/audits/2026-12-27-molecular-ordering-selection.md`). " +
        "Owner card 2026-12-27: \"Change all five, merge when green\".",
    },
  ],
});
