import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-chart-transition-semidirect",
  renamedFrom: ["conj:categorical-chart-transition-semidirect"],
  title: "The chart-transition group of $\\mathbb{P}_q(V)$ is a semidirect product",
  uses: ["prop:categorical-coordinate-ring", "rem:affine-chart-origin-of-i-and-q", "rem:braiding-unit-circle-convention", "rem:i-as-braiding-orientation"],
  proofs: ["prf:categorical-chart-transition-semidirect"],
  lean: { ref: "qou:QOU.QuantumObservableUniverses.ChartTransitionSemidirect" },
  tags: ["categorical-coordinate", "chart-transition", "projective-line", "semidirect-product"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Proved and restated as a proposition (bean qou-pbgp). Owner card tap 17:00:33Z 2026-12-15, verbatim option \"Quick T1 proofs\" on \"Which tractable group should I add after the two proofs in progress?\" (thread \"Derive conjectures from braid relations\"). Lean: `QOU.ChartTransition.swap_conj_scale`, `zpowers_normal`, `mem_H_iff`, `H_eq_sup`, `inf_eq_bot`, `not_commute`, `semidirect_laurent`." },
  ],
});
