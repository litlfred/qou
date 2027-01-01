import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:p-vs-np-qou",
  title: "Speculative Reeb--surreal non-compressibility formulation of $\\mathbf{P} \\neq \\mathbf{NP}$",
  uses: [
    "conj:qou-p-neq-np",
    "meqou-foundations:def:reeb-epsilon",
    "meqou-foundations:def:q-from-epsilon",
    "meqou-geometry-and-mass:prop:surreal-asymptotic-rate-calculus",
    "meqou-geometry-and-mass:lem:nonarchimedean-reeb-squeeze",
    "meqou-annexes:rem:conway-normal-form",
    "meqou-annexes:rem:calculus-up-to-epsilon",
  ],
  cites: ["conway1976", "freedman2003"],
  tags: ["P-vs-NP", "surreal", "BQP", "millennium"],
});
