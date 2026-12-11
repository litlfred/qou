import { remark } from "../../schema/builders";

export default remark({
  label: "rem:vertex-algebra-relations-catalogue",
  title: "Catalogue of the QU and QUO relations on Hecke generators",
  tags: [
    "vertex-operator", "hecke-algebra", "knot-coordinates",
    "quantum-universe", "relations", "generators",
  ],
  uses: [
    "prop:vertex-algebra-relations",
    "thm:jones-markov-trace",
    "prop:frobenius-relation",
    "prop:categorical-dq-squared",
    "rem:hodge-laplacian-relation",
    "prop:cohomological-embedding",
    "rem:instanton-on-shell",
  ],
  cites: ["kassel1995", "jones1987", "yekutieli2010"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Split from the proof of prop:vertex-algebra-relations when that proposition was narrowed to observability (owner card 2026-12-11, \"Apply all\"). The presentation claim is tracked in bean qou-d7x7. QU-3a's trace identity is Lean `trace_sub_trace_inv` / `trace_ne_trace_inv` in `vertex-algebra-relations.lean`; C-5a is in `MathlibExt/KummerObstruction.lean`." },
  ],
});
