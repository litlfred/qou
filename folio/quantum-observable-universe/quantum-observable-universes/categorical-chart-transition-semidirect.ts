import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-chart-transition-semidirect",
  renamedFrom: ["conj:categorical-chart-transition-semidirect"],
  title: "The chart-transition group of $\\mathbb{P}_q(V)$ is a semidirect product",
  lean: { ref: "qou:QOU.ChartTransition.chart_transition_semidirect", validation: "not_checked" },
  uses: ["prop:categorical-coordinate-ring", "rem:affine-chart-origin-of-i-and-q", "rem:braiding-unit-circle-convention", "rem:i-as-braiding-orientation"],
  proofs: ["prf:categorical-chart-transition-semidirect"],
  tags: ["categorical-coordinate", "chart-transition", "projective-line", "semidirect-product"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Restated from a conjecture and proved (bean qou-pbgp; owner card 2026-12-22, verbatim option \"Open one PR with all seven\"; issue #17141). Lean: `QOU.ChartTransition.chart_transition_semidirect`." },
  ],
});
