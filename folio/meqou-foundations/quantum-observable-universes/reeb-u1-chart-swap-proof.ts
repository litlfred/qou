import { proof } from "../../schema/builders";

export default proof({
  label: "prf:reeb-u1-chart-swap",
  title: "Proof of Chart-swap $U(1)$ equals the Reeb $U(1)$ as subgroups of $\\mathrm{Aut}(\\mathbb{P}(V))$",
  lean: { ref: "qou:QOU.Transcendental.QuantumGroup.ReebChartSwapCircle.reeb_chart_swap_every_item" },
  uses: ["prop:reeb-u1-chart-swap"],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "(Superseded 2026-12-26: (H1) and (H2) are proved.) Sketch (bean qou-skf0 review, 2026-12-18): the reduction to (H1) and (H2) is proved, but (H1) and (H2) themselves are open, and the heuristic for them is not a proof." },
    { kind: "note", date: "2026-12-09", body: "(Superseded 2026-12-26.) Relocated from the block prose by the one-voice drain (qou-6dtd): In Lean, (H1) and (H2) are the fields `chartSwap_eq_torus` and `reebFlow_eq_torus` of `ChartSwapReebData`, and `eqReeb` rewrites with both." },
  ],
});
