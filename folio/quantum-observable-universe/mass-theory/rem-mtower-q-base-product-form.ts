import { remark } from "../../schema/builders";

export default remark({
  label: "rem:mtower-q-base-product-form",
  title: "The product form of $-\\mathrm{Li}_2^q(-x)$ and the readings of $h$ and $z$",
  interprets: "prop:mtower-q-base",
  uses: ["prop:mtower-q-base", "conj:quantum-dilogarithm"],
  cites: ["jimbo1986"],
  tags: ["mass-tower", "markov-trace", "q-dilogarithm"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-18",
      body: "Moved here from the statement of prop:mtower-q-base by the restale fix pass (owner standing rule 2026-12-11, rule 3: an unproved trailing claim moves to a remark). The interchange of sums is argued below for |x| < q but is not formalised; the Schur–Weyl reading of z is interpretive.",
    },
  ],
});
