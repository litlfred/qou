import { remark } from "../../schema/builders";

export default remark({
  label: "rem:q-exponential-taylor-regimes",
  interprets: "prop:q-exponential-taylor",
  title: "Convergence of the $q$-exponential series in other regimes of $q$",
  uses: ["prop:q-exponential-taylor"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from the block prose by the jargon/voice drain (2026-12-14): The row $q = 1$ is proved in Lean ($[n]_1! = n!$, `qExpSeries_classical_limit`)." },
    { kind: "status", date: "2026-12-11", body: "Split from the proof of prop:q-exponential-taylor by the result-completeness drain (standing rule 2026-12-11, item 3): the radius of convergence for |q| < 1, |q| = 1 (Diophantine and Liouville angles), |q| > 1 complex, and the asymptotic table were argued in the proof but are not part of the statement and are not formalised. Only the q = 1 row is proved (qExpSeries_classical_limit)." },
  ],
  tags: ["q-exponential", "taylor-series", "archimedean"],
});
