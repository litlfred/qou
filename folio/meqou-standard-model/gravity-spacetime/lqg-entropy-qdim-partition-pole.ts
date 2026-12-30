import { conjecture } from "../../schema/builders";

export default conjecture({
  authorNotes: [
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "Conjecture audit 2026-11-28 (chunk C): **NOT-A-CONJECTURE; INTENT-MISMATCH.** Part 1 is already proved unconditionally for every q>1 (`qou_lqg_partition_pole_instance`); part 2 is a restatement and part 3 a definition (γ := s*/2π). The q→1 limit does not reproduce the cited count: with exponent τ(C_q(V_j)) = Casimir j(j+1), the root of Σ(2j+1)e^{-s j(j+1)} = 1 gives γ(1) = 0.20829 (mpmath, 20 digits), whereas Domagała–Lewandowski/Meissner use area ∝ √(j(j+1)) and give 0.23753 (Ghosh–Mitra counting gives 0.27407). Matching S = A/4 needs the exponent to be the area eigenvalue √(j(j+1)), not the Casimir. Audit table: docs/audits/2026-11-28-conjecture-audit-C.md.",
    },
  ],
  label: "conj:lqg-entropy-qdim-partition-pole",
  title: "Horizon entropy as the $q$-dimension partition-function pole",
  lean: {
    ref: "qou:QOU.GravitySpacetime.LQGEntropyQDimPartitionPole",
  },
  uses: [
    "meqou-foundations:prop:reeb-u1-chart-swap",
    "meqou-foundations:def:projective-line-object",
    "prop:three-parameters-wedderburn",
  ],
  cites: [
    "domagala-lewandowski-2004",
    "meissner2004",
    "ashtekar-baez-corichi-krasnov-1998",
  ],
});
