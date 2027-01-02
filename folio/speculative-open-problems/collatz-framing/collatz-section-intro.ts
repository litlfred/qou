import { introduction } from "../../schema/builders";

export default introduction({
  label: "sec:collatz-intro",
  uses: [
    "rem:lacunary-qseries-logical-bridge",
    "meqou-foundations:prop:q-affine-syracuse-lift",
    "meqou-foundations:prop:q-affine-bounded-window",
    "meqou-foundations:prop:q-affine-balanced-holonomy",
    "meqou-foundations:thm:q-affine-convergence",
  ],
  cites: ["collatz1937", "lagarias2010", "hicksmullenyucaszavislak2008", "leitner2026"],
  tags: ["collatz", "laurent-polynomial", "syracuse", "rung-1a"],
});
