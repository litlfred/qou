import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:nucleon-split-one-or-two-scales",
  title: "With one energy scale the ratio of the flavour and the electromagnetic part of the split is fixed; with a separate length it is not",
  lean: { ref: "qou:QOU.Nuclear.NucleonSplitTwoScale.nucleon_split_scales_every_item" },
  proofs: ["prf:nucleon-split-one-or-two-scales"],
  uses: ["prop:nucleon-charge-sums-sector"],
  tags: ["mass-split", "energy-scale", "coulomb"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.Nuclear.NucleonSplitTwoScale.nucleon_split_scales_every_item (QOU/Nuclear/NucleonSplitScalesEveryItem.lean); before, it named ratio_sq_two_scale only. Axioms propext, Classical.choice, Quot.sound at most. Issue #21321." },
    { kind: "status", date: "2026-12-26", body: "(Superseded 2026-12-28.) KG backfill (bean qou-v1a8, neutron-proton cluster). Lean, sorry-free: `NucleonSplitScaleRatio.flavour_over_em` (a); `NucleonSplitTwoScale.coulomb_hc_cancels`, `coulomb_sq_of_casimir` (b), `ratio_sq_two_scale` (c). In Lean the units are explicit hypotheses, and the Coulomb term of (b) is written without the minus sign." },
  ],
});
