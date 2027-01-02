import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:skew-symmetrised-advection",
  title: "The skew-symmetrised advection conserves energy and isolates the defect",
  lean: { ref: "qou:QOU.FluidDynamics.SkewAdvection.skew_symmetrised_advection" },
  proofs: ["prf:skew-symmetrised-advection"],
  uses: ["prop:derivation-transport-triad-conservation"],
  cites: ["temam1977"],
  tags: ["advection", "energy-conservation", "skew-form", "galerkin"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.FluidDynamics.SkewAdvection.skew_symmetrised_advection. Axioms propext, Classical.choice, Quot.sound at most. Issue #21123." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-r6wy). Owner ruling (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMXjBQcQJrJoT1VgmehzErSi, option \"D: skew form B̃\"): Part A studies the skew form beside the advection of def:q-navier-stokes, which is unchanged. Lean, sorry-free: `q_ns_skew_advection` (`skewForm_diag`, `skew_add_sym`, `symForm_diag`, `skewForm_eq_of_skew`, `skewC_pairwise`, `skewC_energy`, `skewC_eq_of_pairwise`, `skewC_sel`)." },
  ],
});
