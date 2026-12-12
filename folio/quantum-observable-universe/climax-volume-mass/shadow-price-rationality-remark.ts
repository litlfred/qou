import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:shadow-price-continuity",
  label: "rem:shadow-price-rationality",
  title: "Shadow prices are rational functions of $q$",
  uses: ["prop:shadow-price-continuity", "def:knot-operator-energy"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Moved from the statement and proof of prop:shadow-price-continuity (owner standing rule 2026-12-11, rule 3): rationality of w_lambda, d_lambda, [k]_q! in q via the quantum hook-length formula, smoothness in the real realisation, and the F_p neighbourhood U = {q}. Not formalised in Lean; the proposition takes rationality as a stated hypothesis.",
    },
  ],
  tags: ["shadow-price", "rational-function", "generic-locus"],
});
