import { lemma } from "../../schema/builders";

export default lemma({
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.su2_emergence_gauge_group_unitary. Axioms propext, Classical.choice, Quot.sound at most. Issue #21258." },
    {
      kind: "status",
      date: "2026-12-01",
      body: "Updated 2026-12-01 (Owner Rulings A–C): this block proves the archimedean linear-algebra step (`g · gᴴ = 1 ⟹ g ∈ U(2)`), while both upstream premises previously noted as external — `dim τ(V₀) = 2` (`classical_limit_forces_rank_two`) and the existence of a canonical strictly positive-definite inner product `H = (G Gᵀ)⁻¹` on the rank-2 fibre (`rank_two_emergent_unitarity`) — are now proved purely algebraically in `QOU/Core/FunctorialQOUModelsAndNaturality.lean` (`prop:transcription-fibre-rank-two` in `sec:aether-parameter`), retiring the unitarity assumption on `QOUModel R`.",
    },
  ],
  label: "lem:su2-emergence-dagger-unitarity",
  lean: { ref: "qou:QOU.su2_emergence_gauge_group_unitary",
    validation: "leanok",
  },
  title: "Inner-product-preserving $2 \\times 2$ matrices lie in $\\mathrm{U}(2)$",
  tags: ["frobenius", "dagger", "unitarity", "u2"],
  uses: [
    "prop:fiber-adjoint-involution",
  ],
  proofs: ["prf:su2-emergence-dagger-unitarity"],
});
