import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:p-vs-np-qou",
  title: "Speculative Reeb--surreal non-compressibility formulation of $\\mathbf{P} \\neq \\mathbf{NP}$",
  lean: { ref: "qou:QOU.BringsSurface.PvsNPQou", validation: "stub" },
  uses: [
    "conj:qou-p-neq-np",
    "meqou-foundations:def:reeb-epsilon",
    "meqou-foundations:def:q-from-epsilon",
    "meqou-annexes:prop:surreal-rate-calculus",
    "meqou-annexes:lem:surreal-squeeze",
    "meqou-annexes:rem:conway-normal-form",
    "meqou-annexes:rem:calculus-up-to-epsilon",
  ],
  cites: ["conway1976", "freedman2003"],
  tags: ["P-vs-NP", "surreal", "BQP", "millennium"],
});
