import { remark } from "../../schema/builders";

export default remark({
  label: "rem:rh-surreal-bound",
  title: "A surreal heuristic for the Riemann hypothesis, and why it is not a proof",
  interprets: "conj:classical-riemann-hypothesis",
  uses: [
    "conj:classical-riemann-hypothesis",
    "conj:macroscopic-stability-equivalence",
    "meqou-foundations:def:reeb-epsilon",
    "meqou-foundations:def:q-from-epsilon",
    "meqou-foundations:thm:quantum-gap-collapse",
    "meqou-geometry-and-mass:prop:surreal-asymptotic-rate-calculus",
    "meqou-geometry-and-mass:lem:nonarchimedean-reeb-squeeze",
    "meqou-annexes:rem:conway-normal-form",
  ],
  cites: ["conway1976"],
  tags: ["surreal", "riemann-hypothesis", "heuristic"],
});
