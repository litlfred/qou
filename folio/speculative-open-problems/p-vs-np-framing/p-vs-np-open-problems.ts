import { remark } from "../../schema/builders";

export default remark({
  label: "rem:p-vs-np-open-problems",
  title: "Open problems separating Hecke-algebra algebraics from P versus NP",
  interprets: "conj:qou-p-neq-np",
  tags: ["P-vs-NP", "open-problems", "cellular-automata", "outer-automorphism", "intent"],
  uses: [
    "sec:p-vs-np-boundary-intro",
    "conj:qou-p-neq-np",
    "meqou-geometry-and-mass:prop:block-rigidity",
    "meqou-standard-model:prop:bounded-width-trace-cost",
    "meqou-geometry-and-mass:prop:jvw-tractable-orders",
    "meqou-foundations:def:observation",
    "meqou-standard-model:prop:q-game-of-life",
    "meqou-geometry-and-mass:prop:reeb-turing-completeness-classical",
  ],
  cites: [
    "jaeger1990",
    "bakergillsolovay1975",
    "razborovrudich1997",
    "aaronsonwigderson2009",
    "geckpfeiffer2000",
  ],
});
