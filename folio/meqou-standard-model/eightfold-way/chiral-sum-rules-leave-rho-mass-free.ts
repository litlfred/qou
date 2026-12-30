import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:chiral-sum-rules-leave-rho-mass-free",
  title: "The chiral sum rules leave the $\\rho$ mass free",
  lean: {
    ref: "qou:QOU.StandardModel.RhoMassUndetermined.rho_mass_every_item",
  },
  uses: ["rem:vector-meson-nonet"],
  cites: [
    "weinberg1967-sum-rules",
    "kawarabayashi-suzuki1966",
    "riazuddin-fayyazuddin1966",
    "golterman-peris2000",
  ],
  proofs: ["prf:chiral-sum-rules-leave-rho-mass-free"],
  tags: ["eightfold-way", "vector-mesons", "mass-formula", "exclusion"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.StandardModel.RhoMassUndetermined.rho_mass_every_item (QOU/StandardModel/RhoMassEveryItem.lean); before, it named rho_mass_not_function_of_decay_constant only. Axioms propext, Classical.choice, Quot.sound at most. Issue #21321." },
    {
      kind: "status",
      date: "2026-12-26",
      body: "(Superseded 2026-12-28.) Lean module QOU/StandardModel/RhoMassUndetermined.lean, sorry-free. Item 1: ChiralRelations.family. Item 2: rho_mass_not_function_of_decay_constant (the lean.ref). Item 3: onset_eq_of_first_moment and duality_fixes_rho_mass. Item 4: scale_lock_incompatible_with_duality. No measured value enters. Background: docs/audits/2026-12-26-rho-mass-not-derived.md.",
    },
  ],
});
