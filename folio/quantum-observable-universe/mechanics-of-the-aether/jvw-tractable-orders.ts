import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:jvw-tractable-orders",
  title: "Orders of the Jones-tractable points",
  lean: { ref: "qou:QOU.Information.JonesTractable.jvw_tractable_orders_every_item" },
  authorNotes: [
    { kind: "note", date: "2026-12-28", body: "Corrected against the source: section 6 of [jaeger1990] names eight easy points, not six. The two primitive 6th roots of unity were missing ((6-6), (6-7) there), so the order sets are {1, 2, 3, 4, 6} and {1, 2, 3, 4, 6, 8, 12}. The hardness statement (6-8) is a conjecture in [jaeger1990]; it follows from Theorem 5.1 of [vertigan2005] for planar graphs, through the Tutte polynomial of an alternating diagram on the curve xy = 1. Lean: QOU.Information.JonesTractable.jvw_tractable_orders_every_item (QOU/InformationTheory/JonesTractableOrdersSets.lean) proves the orders, the description by t^4 = 1 or t^6 = 1, and both order sets, in every integral domain with a primitive 24th root of unity." },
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
  cites: ["jaeger1990", "vertigan2005"],
});
