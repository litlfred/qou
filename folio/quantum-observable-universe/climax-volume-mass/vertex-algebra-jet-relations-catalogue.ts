import { remark } from "../../schema/builders";

export default remark({
  label: "rem:vertex-algebra-jet-relations-catalogue",
  title: "Catalogue of the QU/QUO and cohomological relations on the jet bundle",
  tags: [
    "vertex-operator", "jet-prolongation", "brane-tower",
    "hecke-algebra", "knot-coordinates", "relations",
  ],
  uses: [
    "rem:vertex-algebra-relations-catalogue",
    "prop:vertex-algebra-jet-relations",
    "rem:prolongation-categorical",
  ],
  cites: ["kassel1995", "jones1987", "yekutieli2010"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Split from the proof of prop:vertex-algebra-jet-relations when that proposition was narrowed to observability at each level (owner card 2026-12-11, \"Apply all\"). The presentation claim is tracked in bean qou-0krv. Lean for individual items: `euler_level_stable`, `hecke_level_independent`, `descent_idempotent` in `vertex-algebra-jet-relations.lean`." },
  ],
});
