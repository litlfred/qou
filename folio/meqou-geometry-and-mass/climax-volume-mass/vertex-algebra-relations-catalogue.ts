import { remark } from "../../schema/builders";

export default remark({
  label: "rem:vertex-algebra-relations-catalogue",
  title: "The QU and QUO axioms as relations on Hecke generators",
  uses: [
    "meqou-foundations:prop:quantum-hodge-square",
    "prop:vertex-algebra-relations",
    "meqou-foundations:thm:jones-markov-trace",
    "meqou-foundations:prop:frobenius-relation",
    "meqou-foundations:prop:categorical-dq-squared",
    "meqou-foundations:rem:hodge-laplacian-relation",
    "prop:cohomological-embedding",
    "meqou-foundations:rem:instanton-on-shell",
    "meqou-foundations:conj:cosimplicial-crossed-groupoid",
  ],
  cites: ["kassel1995", "jones1987", "yekutieli2010"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Owner card tap 2026-12-26 10:11:41Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQMBJkDwNkWhdA2yowudjXoyA), verbatim option \"Hypercharge is a fibre derivation\". QUO-4: preservation of ε is stated as a consequence of naturality (salvaged from PR #19753)." },
    { kind: "note", date: "2026-11-23", body: "C-5a: the torsion-free vanishing and jet-image vanishing (cf. JC-4 in `rem:vertex-algebra-jet-relations-catalogue`) are proved in `QOU.KummerObstruction` and `QOU.JetObstruction` (`MathlibExt/KummerObstruction.lean`), and the trace-of-identity Kummer identification is `kummerObstruction_eq_trace_id_mod`." },
    { kind: "note", date: "2026-12-23", body: "C-5a answered (issue #7935): `QOU.KummerObstruction.not_kummer_of_natural` (a level-independent braiding has kappa_n = 0 for all n, unlike the Kummer obstruction at n = 4) and `exists_trace_obstruction` (without that condition every sequence is a kappa), in `BraidKnotOctonion/KummerTraceTower.lean`, over any commutative ring. The strand tower and the full twist were excluded earlier (`QOU/Core/StrandTowerObstruction.lean`, `HeckeTemperleyLieb/R2TwistTower.lean`)." },
  ],
  tags: ["vertex-operator", "hecke-algebra", "knot-coordinates", "relations", "catalogue"],
});
