import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-ilp-crystal-limit",
  lean: { ref: "qou:QOU.PreTranscription.ConfinementILPPartition.q_ilp_crystal_limit", validation: "leanok" },
  title: "Crystal limit of the q-ILP partition function",
  uses: ["def:confinement-ilp"],
  proofs: ["prf:q-ilp-crystal-limit"],
  tags: ["ilp", "q-ilp", "partition-function", "crystal-limit", "ground-state", "pre-transcription"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-18",
      body:
        "Lean, sorry-free over ℤ[X] (X = q⁻¹): `QOU/PreTranscription/ConfinementILPPartition.lean` (`coeff_partitionFn`, `coeff_partitionFn_eq_zero`, `partitionFn_ground_state`). Ground-state reading: owner ruling 2026-12-04 (docs/coordination/owner-rulings.md, \"The reading-3 ILP pick is the ground state; ... Z(q₀) ... gives its spread\"). Numerical Z(q₀) studies stay probes (PR #11348, #11511), not in this proof.",
    },
  ],
});
