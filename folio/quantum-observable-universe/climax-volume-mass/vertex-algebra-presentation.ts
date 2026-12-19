import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:vertex-algebra-presentation",
  title: "Presentation of the QOU vertex algebra by Hecke relations",
  tracking: ["qou-d7x7"],
  uses: [
    "rem:vertex-algebra-relations-catalogue",
    "prop:vertex-algebra-relations",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Split from prop:vertex-algebra-relations by the result-completeness drain (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rules 1 and 4), tracked by qou-d7x7. The proposition keeps the proved relations QUO-2 and QUO-3a; the claim that the 25 relations present the vertex algebra had no proof and its Lean reference was an unrelated arithmetic identity." },
  ],
  cites: ["kassel1995", "jones1987", "yekutieli2010"],
  tags: ["vertex-operator", "hecke-algebra", "knot-coordinates", "presentation", "conjecture"],
});
