import { remark } from "../../schema/builders";

export default remark({
  label: "rem:collatz-surreal-bound",
  title: "Surreal $\\omega$-order analogy for Collatz, with its orbit-termination conclusion withdrawn",
  interprets: "meqou-foundations:thm:q-affine-convergence",
  uses: [
    "sec:collatz-intro",
    "meqou-foundations:thm:q-affine-convergence",
    "meqou-foundations:prop:q-affine-balanced-holonomy",
    "meqou-foundations:def:reeb-epsilon",
    "meqou-foundations:def:q-from-epsilon",
    "meqou-geometry-and-mass:lem:nonarchimedean-reeb-squeeze",
    "meqou-annexes:rem:conway-normal-form",
    "meqou-annexes:rem:calculus-up-to-epsilon",
  ],
  cites: ["conway1976", "lagarias2010"],
  tags: ["collatz", "surreal", "heuristic", "withdrawn"],
});
