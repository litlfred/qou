import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fai-projector-coadjoint-orbit-full",
  renamedFrom: ["conj:fai-projector-coadjoint-orbit-conjecture"],
  title: "Rank-1 projectors identify $\\mathbb{P}(V) \\cong G/T$ with a closed coadjoint orbit",
  uses: ["lem:fai-projector-coadjoint-orbit", "def:involutive-structure"],
  proofs: ["prf:fai-projector-coadjoint-orbit-full"],
  lean: { ref: "qou:QOU.Core.ProjectorOrbitAlgebra" },
  tags: ["rank-one-projector", "coadjoint-orbit", "archimedean"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Proved and restated as a proposition (bean qou-1byl). Owner card tap 17:00:33Z 2026-12-15, verbatim option \"Quick T1 proofs\" on \"Which tractable group should I add after the two proofs in progress?\" (thread \"Derive conjectures from braid relations\"). Lean, split as the owner chose (card 17:55:00Z 2026-12-15, \"Split: algebra core + 1 archimedean step\"): the ring-first algebra over a star algebra with a trace, `QOU.ProjectorOrbitAlgebra.Fibre` (`J_mem_sym`, `J_injective`, `isProj_of_two_smul`, `J_conj`, `isProj_conj`, `phase_unitary`, `phase_fix`, `exists_su_conj`, `mem_orbit_iff`, `mem_stabilizer_iff`, `projEquivQuotient`, `traceless_sq`, `mem_sym_iff_traceForm`, `traceForm_invariant`, `traceForm_definite`), and one archimedean step, `QOU.ProjectorOrbitFibre.fibreRealisation` (the spectral theorem over ℂ makes End of a two-dimensional inner product space such a fibre). No Matrix, no fractions (the traceless part is doubled)." },
  ],
});
