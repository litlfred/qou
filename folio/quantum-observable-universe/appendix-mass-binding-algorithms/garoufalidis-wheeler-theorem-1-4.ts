import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:garoufalidis-wheeler-theorem-1-4",
  title:
    "Garoufalidis–Wheeler Theorem 1.4: the generalised $q$-hypergeometric equation is modular, with no exceptional set of parameters",
  lean: {
    ref: "qou:QOU.QCalculus.GaroufalidisWheelerTheoremOneFour.theorem_one_four",
    validation: "not_checked",
  },
  uses: ["prop:garoufalidis-wheeler-modularity-on-generators"],
  cites: ["garoufalidis-wheeler-modular"],
  proofs: ["prf:garoufalidis-wheeler-theorem-1-4"],
  tags: [
    "q-hypergeometric",
    "q-difference-equation",
    "monodromy",
    "modular-group",
    "group-cocycle",
    "jacobi-theta",
    "garoufalidis-wheeler",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body:
        "New block for a QOU.Core Lean module with no block (bean qou-whlc, epic qou-qm2d). " +
        "Module: lean/QOU/Transcendental/QCalculus/GaroufalidisWheelerTheoremOneFour.lean (statement GWTheorem14 and the definitions " +
        "Param, phi, fSol, gSol, Bconst, Aconst, U, V, Mexp, MexpDen, ULocus, VLocus, img, BothLoci, Resonant, IsModularOffResonant in " +
        "lean/QOU/Transcendental/QCalculus/GaroufalidisWheelerHypergeometric.lean; slash, cocycle, MonodromyLawAt in lean/QCalculus/GaroufalidisWheelerSlash.lean; " +
        "cutPlane, latticeTranslates in lean/QOU/Transcendental/QCalculus/GaroufalidisWheelerSlashReal.lean), with the analysis-free parts in " +
        "lean/QOU/Core/GaroufalidisWheeler/{ExchangedParameters, LevelsAndLines, LowerHalfPlane, NodeDuality, PeriodLattice, SeriesCoefficients}.lean; " +
        "no sorry and no axiom (lexical scan, comments stripped, of every Garoufalidis-Wheeler file in lean/QOU/Transcendental/QCalculus and of " +
        "lean/QOU/Core/GaroufalidisWheeler). The whole statement is theorem_one_four n : GWTheorem14 n (the lean.ref), with exceptional set Z = ∅. " +
        "Item 1 is GaroufalidisWheelerHypergeometricConnection.connection_formula; item 2 is QOU.QCalculus.GaroufalidisWheelerHypergeometric.Mexp_modular (module GaroufalidisWheelerHypergeometricModular.lean) " +
        "(entry_S, euler_cube_S, th_S); item 3 is GaroufalidisWheelerHypergeometric.cocycles_eq_of_monodromy; item 4 is modular_clause " +
        "(half_exists, half_neg, cont_nat, wronskCocycle_eq; euclid_nat from Core LowerHalfPlane). The companion modular_both " +
        "(lean/QOU/Transcendental/QCalculus/GaroufalidisWheelerTheoremOneFourBothHalfPlanes.lean) is mentioned after the items and not stated in full. " +
        "Departures from the source, both stated in the block: no exceptional set is needed, and item 4 excludes the resonant tau, where the cocycle has poles in tau.",
    },
  ],
});
