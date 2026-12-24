import { proof } from "../../schema/builders";

export default proof({
  label: "prf:riemann-hurwitz",
  title: "Proof of the Riemann--Hurwitz formula for a holomorphic map",
  uses: ["lem:riemann-hurwitz"],
  authorNotes: [
    { kind: "note", date: "2026-12-24", body: "Narrative of MathlibExt.RiemannHurwitzHolomorphic.riemann_hurwitz (issue #18711): finite multiplicities are order_ne_top, the local form exists_local_form, the coordinates around a fibre exists_fibreCharts, the constant degree degree_near, the pieces pow_preimage_pieces and preimage_pieces, the formula over a small set balanced_of_convex, the gluing step Balanced.union, and the cover MathlibExt.ChartInduction.chart_induction." },
  ],
});
