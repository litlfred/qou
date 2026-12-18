import { introduction } from "../../schema/builders";

export default introduction({
  label: "sec:collatz-intro",
  uses: [
    "rem:lacunary-qseries-logical-bridge",
    "quantum-observable-universe:prop:q-syracuse-lift",
    "quantum-observable-universe:prop:laurent-bounded-window",
    "quantum-observable-universe:prop:balanced-holonomy-exclusion",
  ],
  cites: ["collatz1937", "lagarias2010", "hicksmullenyucaszavislak2008", "leitner2026"],
  tags: ["collatz", "laurent-polynomial", "syracuse", "rung-1a"],
});
