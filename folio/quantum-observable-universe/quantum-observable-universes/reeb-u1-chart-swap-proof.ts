import { proof } from "../../schema/builders";

export default proof({
  label: "prf:reeb-u1-chart-swap",
  title: "Proof of Chart-swap $U(1)$ equals the Reeb $U(1)$ as subgroups of $\\mathrm{Aut}(\\mathbb{P}(V))$",
  uses: ["prop:reeb-u1-chart-swap"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): In Lean, (H1) and (H2) are the fields `chartSwap_eq_torus` and `reebFlow_eq_torus` of `ChartSwapReebData`, and `eqReeb` rewrites with both." },
  ],
});
