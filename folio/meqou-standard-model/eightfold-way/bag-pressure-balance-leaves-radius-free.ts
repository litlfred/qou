import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bag-pressure-balance-leaves-radius-free",
  title: "The pressure balance of a bag leaves its radius free",
  lean: {
    ref: "qou:QOU.Nuclear.BagRadiusUndetermined.bag_balance_every_item",
  },
  cites: [
    "chodos-jaffe-johnson-thorn-weisskopf1974",
    "degrand-jaffe-johnson-kiskis1975",
    "bernotas-simonis2012",
  ],
  proofs: ["prf:bag-pressure-balance-leaves-radius-free"],
  tags: ["eightfold-way", "bag-model", "charge-radius", "exclusion"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.Nuclear.BagRadiusUndetermined.bag_balance_every_item (QOU/Nuclear/BagBalanceEveryItem.lean); before, it named bag_radius_not_function only. Axioms propext, Classical.choice, Quot.sound at most. Issue #21321." },
    {
      kind: "status",
      date: "2026-12-26",
      body: "(Superseded 2026-12-28.) Lean module QOU/Nuclear/BagRadiusUndetermined.lean, sorry-free; the two balance equations are the structure BagBalance. Item 1: BagBalance.mass_mul_radius. Item 2: BagBalance.bare_radius_ne and BagBalance.bare_rms_ne (with BagBalance.bare_mass_mul_radius). Item 3: BagBalance.offset_of_radius. Item 4: bag_radius_not_function (the lean.ref). Item 5: BagBalance.packing_iff. No measured value enters. Background: docs/audits/2026-12-26-f20-bag-radius-pressure-balance.md (row F20).",
    },
  ],
});
