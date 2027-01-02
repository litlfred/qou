import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:chiral-relations-leave-pion-decay-constant-free",
  title: "The chiral relations leave the pion decay constant free",
  lean: {
    ref: "qou:QOU.StandardModel.PionDecayConstantUndetermined.pion_decay_constant_every_item",
  },
  uses: ["prop:chiral-sum-rules-leave-rho-mass-free"],
  cites: ["goldberger-treiman1958", "ericson-weise1988", "gellmannoakesrenner1968", "witten1979-u1", "veneziano1979", "gasser-leutwyler-1985", "weinberg1967-sum-rules", "kawarabayashi-suzuki1966", "riazuddin-fayyazuddin1966"],
  proofs: ["prf:chiral-relations-leave-pion-decay-constant-free"],
  tags: ["eightfold-way", "pion", "exclusion"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.StandardModel.PionDecayConstantUndetermined.pion_decay_constant_every_item (QOU/StandardModel/PionDecayConstantEveryItem.lean); before, it named existsUnique_solution only. Axioms propext, Classical.choice, Quot.sound at most. Issue #21321." },
    {
      kind: "status",
      date: "2026-12-26",
      body: "(Superseded 2026-12-28.) Lean module QOU/StandardModel/PionDecayConstantUndetermined.lean, sorry-free. Item 1: existsUnique_solution (the lean.ref). Item 2: not_function_of_background. Item 3: reading_iff_coupling. Item 4: susceptibility_ratio. No measured value enters. Background: docs/audits/2026-12-26-pion-decay-constant-not-derived.md.",
    },
  ],
});
