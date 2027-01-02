import { lemma } from "../../schema/builders";

export default lemma({
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-yoqw: restated over a commutative ring with involution, in any finite size (`QOU.su2_emergence_dagger_unitarity`); before, over the complex numbers and for size two. The empty classes `SU2EmergenceVolumeDeterminant` and `SU2EmergenceDaggerUnitarity` were retired." },
    {
      kind: "status",
      date: "2026-12-01",
      body: "Updated 2026-12-01 (Owner Rulings A–C): this block proves the archimedean linear-algebra step (`g · gᴴ = 1 ⟹ g ∈ U(2)`), while both upstream premises previously noted as external — `dim τ(V₀) = 2` (`classical_limit_forces_rank_two`) and the existence of a canonical strictly positive-definite inner product `H = (G Gᵀ)⁻¹` on the rank-2 fibre (`rank_two_emergent_unitarity`) — are now proved purely algebraically in `QOU/Core/FunctorialQOUModelsAndNaturality.lean` (`prop:transcription-fibre-rank-two` in `sec:aether-parameter`), retiring the unitarity assumption on `QOUModel R`.",
    },
  ],
  label: "lem:su2-emergence-dagger-unitarity",
  lean: { ref: "qou:QOU.su2_emergence_dagger_unitarity",
    validation: "leanok",
  },
  title: "Matrices that preserve the standard pairing are unitary",
  tags: ["frobenius", "dagger", "unitarity", "u2"],
  uses: [
    "prop:fiber-adjoint-involution",
  ],
  proofs: ["prf:su2-emergence-dagger-unitarity"],
});
