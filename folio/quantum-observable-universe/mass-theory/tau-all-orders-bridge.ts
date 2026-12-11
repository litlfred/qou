import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:tau-all-orders-bridge",
  title:
    "Order-mixing map versus distinct invariants for the fibre functor $\\tau$ across the $h$-expansion",
  lean: {
    ref: "qou:QOU.MassTheory.tau_all_orders_bridge",
    validation: "not_checked",
  },
  uses: [
    "prop:crossed-module-euler-characteristic",
    "conj:geom-universality",
    "rem:geom-bridge-status",
  ],
  cites: ["yekutieli2015", "neumann-zagier1985"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Conjecture audit M2 (docs/audits/2026-11-28-conjecture-audit-M2.md): verdict OK. The dichotomy is decided by support: if alpha is eventually zero and kappa is not, hypothesis (2) holds (theorem tau_all_orders_bridge_of_finite_support); open only for the actual Borromean supports.",
    },
  ],
  tags: [
    "tier:S",
    "geom",
    "non-abelian-stokes",
    "open-problem",
    "fibre-functor",
    "h-expansion",
    "order-mixing",
    "bring-surface",
  ],
});
