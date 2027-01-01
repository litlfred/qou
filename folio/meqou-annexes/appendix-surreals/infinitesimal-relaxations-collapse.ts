import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:infinitesimal-relaxations-collapse",
  title: "Axioms relaxed by an infinitesimal are the strict axioms",
  tags: ["surreal-numbers", "infinitesimal", "frobenius-algebra", "observability", "nimbers"],
  uses: ["meqou-geometry-and-mass:prop:infinitesimal-axiom-collapse", "meqou-foundations:def:quantum-observable-universe", "def:standard-part-functor"],
  lean: { ref: "qou:QOU.AppendixSurreals.RelaxationsCollapse.infinitesimal_relaxations_collapse" },
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.AppendixSurreals.RelaxationsCollapse.infinitesimal_relaxations_collapse. Axioms propext, Classical.choice, Quot.sound at most. Issue #21174." },
    {
      kind: "note",
      date: "2026-12-27",
      body: "Replaces the former conj:infinitesimal-frobenius (part 1), conj:infinitesimal-observability (part 2), conj:local-infinitesimal-field (part 3) and conj:on-p-modular-hecke (part 4). Lean: MathlibExt.LocalRingPerturbation, IsLocalRing.isUnit_one_add_of_range_le (1), ConjectureAudit.ChunkS.natCast_le_infinitesimal_eq_zero and SurrealRelaxations.not_isUnit_size_of_bounded (2), ConjectureAudit.ChunkS.realShift_infinitesimal_eq_zero and localInfinitesimalField_omegaInv_model (3), ConjectureAudit.ChunkS.no_cell_nimber_bijection_n1 (4). Literature: parts 1-3 are elementary; Kazhdan-Lusztig cells partition the group (Kazhdan-Lusztig 1979).",
    },
  ],
});
