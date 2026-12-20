import { remark } from "../../schema/builders";

export default remark({
  label: "rem:vertex-algebra-relations-catalogue",
  title: "The QU and QUO axioms as relations on Hecke generators",
  uses: [
    "prop:vertex-algebra-relations",
    "thm:jones-markov-trace",
    "prop:frobenius-relation",
    "prop:categorical-dq-squared",
    "rem:hodge-laplacian-relation",
    "prop:cohomological-embedding",
    "rem:instanton-on-shell",
    "conj:cosimplicial-crossed-groupoid",
  ],
  cites: ["kassel1995", "jones1987", "yekutieli2010"],
  authorNotes: [
    { kind: "note", date: "2026-11-23", body: "C-5a: the torsion-free vanishing and jet-image vanishing (cf. JC-4 in `rem:vertex-algebra-jet-relations-catalogue`) are proved in `QOU.KummerObstruction` and `QOU.JetObstruction` (`MathlibExt/KummerObstruction.lean`), and the trace-of-identity Kummer identification is `kummerObstruction_eq_trace_id_mod`." },
  ],
  tags: ["vertex-operator", "hecke-algebra", "knot-coordinates", "relations", "catalogue"],
});
