import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:three-strand-ladder-character",
  title: "The two-dimensional character of the three-strand ladder $\\sigma_0^{2k}\\sigma_1$",
  lean: { ref: "qou:QOU.Confinement.ThreeStrandLadderCharacter.ladder_character",
    validation: "not_checked",
  },
  uses: ["def:braid-group", "prop:h2-writhe-index-character", "prop:photon-vertex-cubic-and-trace-signs"],
  cites: ["jones1987", "kassel2008"],
  proofs: ["prf:three-strand-ladder-character"],
  tags: ["hecke-algebra", "character", "torus-link", "three-strand", "trace"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a QOU.Confinement Lean module with no block (bean qou-luez, epic qou-qm2d). Module: lean/QOU/Confinement/ThreeStrandLadderCharacter.lean, no sorry and no axiom. Over [CommRing K] with IsUnit q; q⁻¹ is Ring.inverse q. The matrices and relations are s0_eq, s1_eq, s0_sq, s1_sq, braid; the power of σ₀ is s0_pow with off_closed; part 1 is ladder_character (lean.ref); part 2 is trace_s0_pow and trace_s0_pow_even. The Markov-move sentence about the closure is standard knot theory and is not formalised." },
  ],
});
