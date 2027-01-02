import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:p-vs-np-qou",
  title: "Skein-threshold classes at a real point and $\\mathrm{PP}$",
  uses: [
    "conj:qou-p-neq-np",
    "meqou-foundations:def:reeb-epsilon",
    "meqou-foundations:def:q-from-epsilon",
    "meqou-annexes:rem:conway-normal-form",
  ],
  cites: ["conway1976", "freedman2003", "aharonov2009", "kauffman1987", "kuperberg2015-jones-approx", "aaronson2005-postbqp"],
  tags: ["P-vs-NP", "surreal", "BQP", "PP", "millennium"],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-02",
      body: "Restated with a precise definition of the class (owner card 2027-01-02, \"Define BQP_q and restate\"). The old page posited a class BQP_q without defining it. With the definition, the standard-part reading at q = 1 + epsilon lies in P, and a rational point lies in PP, so the statement cannot give P != NP. What is open is PP-hardness at a real point. Old text in the fsh-guts Recycle Bin (retired-blocks/speculative-open-problems/p-vs-np-conjecture-2027-01-02). Note: docs/audits/2027-01-02-bqp-q-definition.md.",
    },
  ],
});
