import { remark } from "../../schema/builders";

export default remark({
  label: "rem:millennium-unification",
  title: "Cross-problem surreal comparison table, and why the Navier--Stokes row and cross-problem link fail to unify",
  interprets: "conj:yang-mills-mass-gap",
  uses: [
    "rem:rh-surreal-bound",
    "rem:collatz-surreal-bound",
    "rem:p-vs-np-surreal-bound",
    "rem:bsd-surreal-bound",
    "rem:yang-mills-surreal-bound",
    "conj:classical-riemann-hypothesis",
    "meqou-foundations:thm:q-affine-convergence",
    "conj:p-vs-np-qou",
    "conj:q-birch-swinnerton-dyer",
    "conj:yang-mills-mass-gap",
    "meqou-geometry-and-mass:rem:ns-surreal-bound",
    "meqou-geometry-and-mass:lem:nonarchimedean-reeb-squeeze",
    "meqou-geometry-and-mass:prop:surreal-asymptotic-rate-calculus",
    "meqou-annexes:rem:conway-normal-form",
  ],
  cites: ["conway1976"],
  tags: ["surreal", "millennium-problem", "comparison-table"],
});
