import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:infinitesimal-relaxations-collapse",
  title: "Axioms relaxed by an infinitesimal are the strict axioms",
  tags: ["surreal-numbers", "infinitesimal", "frobenius-algebra", "observability", "nimbers"],
  uses: ["def:quantum-observable-universe", "def:standard-part-functor"],
  lean: { ref: "qou:QOU.Observations.SurrealRelaxations.isUnit_one_add_of_mem_maximalIdeal" },
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-27",
      body: "Replaces the former conj:infinitesimal-frobenius (part 1), conj:infinitesimal-observability (part 2), conj:local-infinitesimal-field (part 3) and conj:on-p-modular-hecke (part 4). Lean: SurrealRelaxations.isUnit_one_add_of_mem_maximalIdeal (1), ConjectureAudit.ChunkS.natCast_le_infinitesimal_eq_zero and SurrealRelaxations.not_isUnit_size_of_bounded (2), ConjectureAudit.ChunkS.realShift_infinitesimal_eq_zero and localInfinitesimalField_omegaInv_model (3), ConjectureAudit.ChunkS.no_cell_nimber_bijection_n1 (4). Literature: parts 1-3 are elementary; Kazhdan-Lusztig cells partition the group (Kazhdan-Lusztig 1979).",
    },
  ],
});
