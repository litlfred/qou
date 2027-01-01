import { remark } from "../../schema/builders";

export default remark({
  label: "rem:koide-fibre-generation-weight-comparison",
  interprets: "prop:koide-fibre-generation-weight",
  title: "Comparison of the Koide quotient with the measured lepton masses",
  uses: ["prop:koide-fibre-generation-weight", "rem:koide-fibre-generation-weight-readings"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Comparison with measured values, moved out of the statement of prop:koide-fibre-generation-weight (fix7, 2026-12-26). Measured values stay out of statements and proofs." },
    { kind: "status", date: "2026-12-30", body: "Integrated PR #21851 (QOU.StandardModel.BringSectorChartTransitionAndKoideIsogenyBridge; witness computations/standard_model/bring-sector-chart-transition-and-koide-isogeny-bridge.witness.json): honest Klein octahedral rational/CM isogeny obstruction on Koide F33 (Im tau_K = 1.83743, j(a_K) = 103995.14 transcendental via Lindemann-Weierstrass; p/q <= 12 misses >= 2173.2 ppm; CM D <= 163 misses >= 169.1 ppm; Koide phase origin remains explicitly open)." },
  ],
});
