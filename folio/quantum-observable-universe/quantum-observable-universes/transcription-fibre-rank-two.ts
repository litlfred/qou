import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:transcription-fibre-rank-two",
  title: "Classical specialization forces fibre rank two and rational emergent unitarity",
  proofs: ["prf:transcription-fibre-rank-two"],
  lean: {
    ref: "qou:QOU.Core.FunctorialModels.rank_two_and_emergent_unitarity",
    validation: "leanok",
  },
  uses: [
    "def:quantum-observable-universe",
    "lem:su2-emergence-dagger-unitarity",
  ],
  cites: ["bichon2003"],
  tags: ["fibre-functor", "unitarity", "volume-constraint"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-01",
      body: "Upgraded 2026-12-01 (Owner Rulings A–C + Q1-A/B): both fibre rank 2 and positive-definite unitarity are now proved purely algebraically in `QOU/Core/FunctorialQOUModelsAndNaturality.lean` (`classical_limit_forces_rank_two`, `bichon_rank_two_discriminant_identities`, `rank_two_emergent_unitarity`, `rank_two_and_emergent_unitarity`; `0 sorry`, `0` Real/Complex imports, `0` square roots), retiring both the external unitarity premise on `lem:su2-emergence-dagger-unitarity` and the unformalised BDV citation.",
    },
  ],
});
