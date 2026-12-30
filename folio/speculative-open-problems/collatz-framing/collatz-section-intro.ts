import { introduction } from "../../schema/builders";

export default introduction({
  label: "sec:collatz-intro",
  uses: [
    "rem:lacunary-qseries-logical-bridge",
    "meqou-annexes:prop:q-syracuse-lift",
    "meqou-annexes:prop:laurent-bounded-window",
    "meqou-annexes:prop:balanced-holonomy-exclusion",
  ],
  cites: ["collatz1937", "lagarias2010", "hicksmullenyucaszavislak2008", "leitner2026"],
  tags: ["collatz", "laurent-polynomial", "syracuse", "rung-1a"],
});
