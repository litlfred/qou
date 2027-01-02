import { remark } from "../../schema/builders";

export default remark({
  label: "rem:p-vs-np-surreal-bound",
  title: "Surreal $\\omega$-order heuristic for $\\mathbf{P}$ versus $\\mathbf{NP}$, and why it cancels the problem size",
  interprets: "conj:p-vs-np-qou",
  uses: [
    "conj:p-vs-np-qou",
    "meqou-foundations:def:reeb-epsilon",
    "meqou-foundations:def:q-from-epsilon",
    "meqou-geometry-and-mass:prop:surreal-asymptotic-rate-calculus",
    "meqou-geometry-and-mass:lem:nonarchimedean-reeb-squeeze",
    "meqou-annexes:rem:conway-normal-form",
    "meqou-annexes:rem:calculus-up-to-epsilon",
  ],
  cites: ["conway1976"],
  tags: ["P-vs-NP", "surreal", "heuristic"],
});
