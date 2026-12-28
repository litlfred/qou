import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:jvw-tractable-orders",
  title: "Orders of the Jones-tractable points",
  lean: { ref: "qou:QOU.Information.JonesTractable.jvw_tractable_orders_every_item" },
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Information.JonesTractable.jvw_tractable_orders_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21264." },
    { kind: "note", date: "2026-12-07", body: "Lean ref moved from jvw_orders to QOU.Information.JonesTractable.jvw_tractable_orders: the six points have orders 1, 2, 4, 4, 3, 3 in ℚ(ζ₁₂), none is a primitive 6th root, and 4 ∤ 6. Not formalised: the closing sentence that with t = q^{±2} the orders of q form {1, 2, 3, 4, 6, 8}. The #P-hardness is cited [jaeger1990]." },
    {
      kind: "note",
      date: "2026-11-28",
      body:
        "Lean: `QOU/InformationTheory/JonesTractableOrders.lean` — `jvw_orders`, `jvw_no_order_six`, `four_not_dvd_six`. The hardness theorem itself is cited (`jaeger1990`). The `t = q^{±2}` sentence is a direct computation (square roots of the six points) and is not formalised. This corrects the earlier `n ∣ 6` statement in `conj:qou-p-neq-np`, whose own list of points included `±i` (order 4) and `e^{±iπ/3}` (order 6, not a JVW point).",
    },
  ],
  tags: ["Jones-polynomial", "roots-of-unity", "cyclotomic"],
  uses: [],
  cites: ["jaeger1990"],
});
