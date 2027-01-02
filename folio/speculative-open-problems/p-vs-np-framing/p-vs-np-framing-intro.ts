import { introduction } from "../../schema/builders";

export default introduction({
  label: "sec:p-vs-np-boundary-intro",
  uses: [
    "rem:graded-godel-consistency-reflection",
    "rem:lacunary-qseries-logical-bridge",
    "meqou-foundations:thm:q-affine-convergence",
    "meqou-geometry-and-mass:prop:block-rigidity",
    "meqou-standard-model:prop:bounded-width-trace-cost",
    "meqou-geometry-and-mass:prop:jvw-tractable-orders",
    "meqou-geometry-and-mass:prop:reeb-turing-completeness-classical",
    "meqou-standard-model:thm:geometry-of-incompleteness",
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
