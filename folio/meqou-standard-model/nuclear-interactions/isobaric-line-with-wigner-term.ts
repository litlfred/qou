import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:isobaric-line-with-wigner-term",
  title: "Binding along an isobar with an isospin factor $4ZN/A^2$ is strictly concave, and $\\beta^-$ decay is allowed below one threshold in $Z$",
  lean: { ref: "qou:QOU.Nuclear.isobaric_beta_exothermic_iff" },
  proofs: ["prf:isobaric-line-with-wigner-term"],
  uses: [],
  cites: ["wigner1937"],
  tags: ["beta-decay", "isobar", "binding-energy", "wigner-supermultiplet"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, alpha cluster). Lean, sorry-free, scaled by $A^2$ over an ordered commutative ring: `isobaric_binding_second_diff_eq`, `isobaric_binding_second_diff_neg` (a), `isobaric_beta_step_eq`, `isobaric_beta_exothermic_iff` (b) (`QOU/Nuclear/AlphaQuartetPauliWignerSaturation.lean`)." },
  ],
});
