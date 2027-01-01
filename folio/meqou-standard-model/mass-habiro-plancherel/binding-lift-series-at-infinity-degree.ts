import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:binding-lift-series-at-infinity-degree",
  title: "A formal series at infinity for the binding q-lift operator, and its degrees",
  lean: { ref: "qou:QOU.QBeta.cCoeff_natDegree" },
  proofs: ["prf:binding-lift-series-at-infinity-degree"],
  uses: ["prop:binding-genfun-qdifference"],
  tags: ["q-difference", "formal-series", "q-gevrey"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, q-difference cluster). Lean, sorry-free: `cCoeff_natDegree` (degree), `cCoeff_ne_zero`, `cFactor_natDegree` (degree of one factor), `cCoeff_succ` (recursion). The coefficient form of the link with the operator is in Lean: `C1FormalSolutionGrowth.l1CoeffAt_eq_zero_iff` and `l1Obstruction_ne_zero`. That these expressions are the coefficients of L f is by definition there and is not derived from an operator on series. The headers of the two files said that the series solves the homogeneous equation; it solves the equation with the right side q^2 x, corrected on 2026-12-26. `QGevreyOrder.c1InfCoeff_order_two` gives the q-Gevrey order 2 for real q > 1." },
  ],
});
