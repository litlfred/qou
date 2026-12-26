import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:pure-gamma-gamma-level-characters-near-one",
  title: "Level characters of pure $\\gamma\\gamma$ words on four strands are non-negative for $1 \\le q \\le 1 + 1/(12m)$",
  lean: { ref: "qou:QOU.QuarkState.GammaGammaFourStrandPureBound.pure_gg_reading3",
    validation: "not_checked",
  },
  uses: ["thm:jones-markov-trace", "prop:hoefsmit-seminormal-form", "prop:gamma-gamma-generates-particles"],
  cites: ["hoefsmit1974", "ram1997"],
  proofs: ["prf:pure-gamma-gamma-level-characters-near-one"],
  tags: ["gamma-gamma", "hecke-algebra", "seminormal-form", "level-character", "positivity", "perturbation-bound", "convention-d"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a QOU.Confinement Lean module with no block (bean qou-luez, epic qou-qm2d). Module: lean/QOU/Confinement/GammaGammaFourStrandPureBound.lean (namespace QOU.QuarkState.GammaGammaFourStrandPureBound), no sorry and no axiom; it imports MathlibExt/ListProdPerturbation.lean. The theorem pure_gg_reading3, named by lean.ref, is the statement; it is over ℝ (the matrices A4, A31, A22 are real rational functions of q, levelChar and yw are defs). The remark that every diagonal entry is non-negative is diag_nonneg; ρ_(4)(w) = 1 is W4_eq_one. That the matrices define representations of H₄(q) for q > 0 is A31_inv, A31_braid, A22_inv, A22_braid in the same module (pure_gg_reading3 does not use them). The Lean indexes the generators σ₁, σ₂, σ₃ (Gen.s1–s3); the statement shifts to σ₀, σ₁, σ₂ to match the photon vertex σ₀σ₁⁻¹ elsewhere in the paper. The identification with Hoefsmit's seminormal form (off-diagonal pair normalised to (b_ρ, 1)) and the tableau order are read off the matrices, not proved in Lean. The module docstring's 'reading 3' name and its measured-threshold comparison are left out of the block. Base-ring strangler: over ℝ with division." },
  ],
});
