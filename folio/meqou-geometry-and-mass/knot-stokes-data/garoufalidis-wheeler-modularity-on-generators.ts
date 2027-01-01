import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:garoufalidis-wheeler-modularity-on-generators",
  renamedFrom: ["meqou-annexes:prop:garoufalidis-wheeler-modularity-on-generators"],
  title:
    "Modularity of a pair of fundamental solutions is checked on $S$ and $T$, and a cocycle trivial at $T$ extends from $S$ to every $\\gamma$",
  lean: {
    ref: "qou:QOU.QCalculus.GaroufalidisWheelerSlash.modularity_on_generators",
    validation: "not_checked",
  },
  cites: ["garoufalidis-wheeler-modular"],
  proofs: ["prf:garoufalidis-wheeler-modularity-on-generators"],
  tags: [
    "modular-group",
    "group-cocycle",
    "slash-action",
    "q-holonomic",
    "garoufalidis-wheeler",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.QCalculus.GaroufalidisWheelerSlash.modularity_on_generators. Axioms propext, Classical.choice, Quot.sound at most. Issue #21174." },
    {
      kind: "status",
      date: "2026-12-26",
      body:
        "New block for a QCalculus Lean module with no block (bean qou-3cqv, epic qou-qm2d). " +
        "Module: lean/QCalculus/GaroufalidisWheelerModularCocycle.lean and lean/QCalculus/GaroufalidisWheelerCutInduction.lean " +
        "(helper lean/QCalculus/GaroufalidisWheelerSlash.lean), no sorry and no axiom. " +
        "Part 1 is QCalculus.ModularCocycle.gw_theorem_1_2_a (the lean.ref), with the any-group form " +
        "modularRel_of_generators and the steps modularRel_iff_omega_eq, omega_isCocycle, cocycle_eq_of_closure. " +
        "Part 2 is QOU.QCalculus.GaroufalidisWheelerSlash.regular_extension, built on cocycle_zpow_mul and cut_induction. " +
        "Parts (b) and (c) of the source theorem in their analytic form are not stated here.",
    },
  ],
});
