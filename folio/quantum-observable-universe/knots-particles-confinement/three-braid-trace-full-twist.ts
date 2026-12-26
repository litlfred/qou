import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:three-braid-trace-full-twist",
  title: "Full twists change only the sign of the SL₂(ℤ) trace of a three-braid; the parity of a three-braid",
  lean: { ref: "qou:QOU.Observations.BraidNielsenThurston.trace_mul_delta_sq",
    validation: "not_checked",
  },
  uses: ["prop:lepton-connector-monodromy", "rem:vol41-from-connector"],
  proofs: ["prf:three-braid-trace-full-twist"],
  tags: ["three-braid", "braid-group", "sl2z", "full-twist", "trace", "permutation-parity", "ring-first"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a QOU.Observations Lean module with no block (bean qou-qzlg, epic qou-qm2d). Module: lean/QOU/Observations/BraidNielsenThurston.lean (with LeptonFareyWords.lean and ConnectorParityTraces.lean; triage items W7 and W13 merged), no sorry and no axiom. Part 1 is braid_rel, img_delta and img_delta_sq (order 4 of ρ(Δ) also LeptonFareyWords.delta_sq); part 2 is trace_mul_delta_sq; part 3 is trace_lepton_ladder; part 4 is img_carrier, trace_carrier and least_pA_trace; part 5 is golden_dilatation (over a commutative ring with 2 invertible); part 6 is ConnectorParityTraces.braid_odd_iff_two_components with odd_iff_cycleType, for perm : B3 →* Perm (Fin 3) on the presented group of ConnectorVol41Chain. BraidNielsenThurston works with the matrices only and does not build the homomorphism ρ; ρ itself is ConnectorVol41Chain.ρ, and ConnectorVol41Chain.coe_ρ_e proves ρ(Δ) = ρ(σ₀σ₁σ₀) = J (= RL⁻¹R) on that homomorphism. The Nielsen–Thurston classification is background and has no bib entry yet (Thurston 1988, Bull. AMS 19, is missing from references.bib), so it is named but not cited." },
  ],
});
