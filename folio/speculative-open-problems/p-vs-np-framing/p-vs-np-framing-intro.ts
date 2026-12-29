import { introduction } from "../../schema/builders";

export default introduction({
  label: "sec:p-vs-np-boundary-intro",
  uses: [
    "rem:graded-godel-consistency-reflection",
    "rem:lacunary-qseries-logical-bridge",
    "conj:q-collatz",
    "quantum-observable-universe:prop:block-rigidity",
    "quantum-observable-universe:prop:bounded-width-trace-cost",
    "quantum-observable-universe:prop:jvw-tractable-orders",
    "quantum-observable-universe:prop:reeb-turing-completeness-classical",
    "quantum-observable-universe:thm:geometry-of-incompleteness",
  ],
  cites: [
    "cook1971",
    "jaeger1990",
    "vertigan2005",
    "bakergillsolovay1975",
    "razborovrudich1997",
    "aaronsonwigderson2009",
    "geckpfeiffer2000",
    "leitner2026",
  ],
  tags: ["P-vs-NP", "computational-horizon", "hochschild", "rung-1b"],
});
