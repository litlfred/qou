import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-integers-over-vacuum-ring",
  title: "The $q$-integers, $h^2$ and the $H_3(q)$ vertex cubic lie over the vacuum ring",
  lean: { ref: "qou:QOU.StandardModel.VacuumRingDescent.q_integers_over_vacuum_ring" },
  uses: ["def:aether-parameter", "prop:hecke-relations-from-braiding", "cor:vacuum-ring"],
  cites: ["kassel1995"],
  tags: ["vacuum-ring", "q-integers", "chebyshev", "bar-involution", "photon"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-olta. lean.ref now names one theorem that states every item, in lean/QOU/StandardModel/VacuumRingStatements.lean; no sorry, standard axioms only." },
    {
      kind: "status",
      date: "2026-12-14",
      body: "Owner cards 2026-12-14 (\"Separate follow-up PR\", \"Start now, stacked branch\"), issue #14267. Lean module `QOU.StandardModel.VacuumRingDescent`: `pow_add_pow_eq`, `pow_sub_pow_eq`, `qint_eq`, `h_sq_eq`, `one_add_h_sq_eq`, `vertex_cubic_vacuum`, `chebU_cassini`, `classical_point`, and the instances `quadExt_qint_eq`, `quadExt_pow_add_pow_eq` in k[x]/(x² − δx + 1). Sorry-free, lean-direct exit 0.",
    },
  ],
});
