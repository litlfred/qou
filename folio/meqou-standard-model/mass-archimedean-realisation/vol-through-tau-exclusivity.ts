import { remark } from "../../schema/builders";

export default remark({
  label: "rem:vol-through-tau-exclusivity",
  title: "Exclusivity of $\\tau$ as the archimedean route to the knot volume",
  interprets: "prop:vol-through-tau",
  uses: ["prop:vol-through-tau", "conj:kashaev-volume-conjecture", "meqou-geometry-and-mass:def:algebraic-quantum-volume"],
  tags: ["fibre-functor", "knot-volume", "archimedean", "tannaka-krein"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "The clause \"There is no other archimedean route\" and the identification sketch moved here from `prop:vol-through-tau` under the result-completeness standing rule (3): the proposition's proof does not establish them." },
  ],
});
