import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:garoufalidis-wheeler-modularity-on-generators",
  title:
    "Modularity of a pair of fundamental solutions is checked on $S$ and $T$, and a cocycle trivial at $T$ extends from $S$ to every $\\gamma$",
  lean: {
    ref: "qou:QCalculus.ModularCocycle.gw_theorem_1_2_a",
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
    {
      kind: "status",
      date: "2026-12-26",
      body:
        "Relink R2 (bean qou-whlc): MeroRing.gw_theorem_1_2_bc (theorem, lean/QOU/Transcendental/QCalculus/GaroufalidisWheelerTheoremOneTwo.lean; " +
        "namespace MeroRing, no QOU prefix; its cut domains are lean/QOU/Core/GaroufalidisWheeler/CutDomains.lean) is the concrete meromorphic " +
        "counterpart of part 2. Its third clause says: for a cocycle Omega of SL(2, Z) with values in invertible r x r matrices of meromorphic " +
        "functions on C x (C minus R), with Omega_T = 1 and Omega_S extending meromorphically to C x (C minus (-inf, 0]), every Omega_gamma " +
        "extends to C x C_gamma, uniquely. That is the analytic statement that part 2 abstracts (regions = cut planes, regular = meromorphic), " +
        "and it covers every gamma. It does not prove part 2 as stated here: part 2 is the abstract reduction, backed by " +
        "QOU.QCalculus.GaroufalidisWheelerSlash.regular_extension, and gw_theorem_1_2_bc is proved by its own induction on words in T and TST " +
        "(extends_of_S), not as an instance of regular_extension. Its first two clauses are Theorem 1.2(b) (the four-term and three-term " +
        "equations (8a), (8b) for Omega_S, and a unique cocycle for each solution), which this block does not state. Statement text unchanged.",
    },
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
