import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "The Lean hypothesis class `HeckeObservability` in `vertex-algebra-relations.lean` states the conclusion `f = c · 1`, which is false for n >= 2 (sigma_1 is central in H_2(q)); the formaliser should restate it as centrality, or as scalar action on each Wedderburn block." },
    { kind: "note", date: "2026-11-15", body: "QUO-3a's trace identity $\\sum_i \\mathrm{tr}_M(\\sigma_i - \\sigma_i^{-1}) = (n-1)(q - q^{-1})\\mathrm{tr}_M(1)$ is Lean `trace_sub_trace_inv` / `trace_ne_trace_inv`. A $c_1$ functional on $\\mathrm{Ad}(A)$ is an open research item." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
    { kind: "note", date: "2026-11-23", body: "C-5a: the torsion-free vanishing and jet-image vanishing (cf. JC-4 in `prop:vertex-algebra-jet-relations`) are proved in `QOU.KummerObstruction` and `QOU.JetObstruction` (`MathlibExt/KummerObstruction.lean`), and the trace-of-identity Kummer identification is `kummerObstruction_eq_trace_id_mod`." },
  ],
  label: "prop:vertex-algebra-relations",
  lean: { ref: "qou:QOU.VertexAlgebra.descartes_genus",
    validation: "not_checked",
  },
  title: "QU and QUO axioms as relations on Hecke generators",
  tags: [
    "vertex-operator", "hecke-algebra", "knot-coordinates",
    "quantum-universe", "relations", "generators",
  ],
  uses: [
    "prop:frobenius-relation",
    "prop:categorical-dq-squared",
    "rem:hodge-laplacian-relation",
    "prop:cohomological-embedding",
    "rem:instanton-on-shell",
  ],
  cites: ["kassel1995", "jones1987", "yekutieli2010"],
  proofs: ["prf:vertex-algebra-relations"],
});
