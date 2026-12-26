import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:garoufalidis-wheeler-theorem-1-7",
  title:
    "Garoufalidis–Wheeler Theorem 1.7: the connection matrix of the figure-eight $q$-difference module and the modularity of its averaged cocycle",
  lean: {
    ref: "qou:QOU.QCalculus.GaroufalidisWheelerFigureEight.gwTheorem17",
    validation: "not_checked",
  },
  cites: ["garoufalidis-wheeler-modular"],
  proofs: ["prf:garoufalidis-wheeler-theorem-1-7"],
  tags: [
    "q-holonomic",
    "figure-eight-knot",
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
        "Module: lean/QOU/Core/CosetAverageInvariant.lean (average_mul_generator, average_eq), no sorry and no axiom: " +
        "the coset-averaging step, used by avM21_modular " +
        "(lean/QOU/Transcendental/QCalculus/GaroufalidisWheelerFigureEightModular/AverageModular.lean). " +
        "lean.ref: theorem gwTheorem17 : GWTheorem17 (lean/QOU/Transcendental/QCalculus/GaroufalidisWheelerStateTheorem.lean), " +
        "proved as ⟨GWTheorem17a_holds, gwTheorem17b⟩; the Prop GWTheorem17 := GWTheorem17a ∧ GWTheorem17b and every object " +
        "in the statement (fMinus1, g00, g01, Bcoef, Bser, Bfuel, Bcont, laplaceTerm, f1, U, V, M21Num, M21Den, M21, Mmat, kappa, " +
        "Valid, img, AvM, AvU, VValid, CocycleValid) are defined in lean/QOU/Transcendental/QCalculus/GaroufalidisWheelerFigureEight.lean; " +
        "slash, Delta, cocycle, MonodromyLawAt in lean/QCalculus/GaroufalidisWheelerSlash.lean; IsModular, cutPlane, latticeTranslates in " +
        "lean/QOU/Transcendental/QCalculus/GaroufalidisWheelerSlashReal.lean. Import tree of the lean.ref (372 local modules) has no " +
        "sorry, admit, axiom or native_decide. Part (a): GWTheorem17a_holds (GaroufalidisWheelerFigureEightModular/MonodromyTheorem.lean) " +
        "from GaroufalidisWheelerConnection.connection_formula and GWTheorem17a_iff_monodromy (M21_generators, monodromyLaw_T2, th_S). " +
        "Part (b): gwTheorem17b (GaroufalidisWheelerStateTheorem/GwTheorem17b.lean) via GWTheorem17b_iff_isModular_V " +
        "(cocycle_AvU_eq_V, avM21_modular), GWTheorem17b_of_extension (GaroufalidisWheelerFigureEightReduction.lean, using " +
        "exists_extension_of_S, which rests on QCalculus.GaroufalidisWheelerCutInduction.regular_extension), exists_state_extension and " +
        "state_eq_residueSeries. The statement is under the three unconfirmed readings (errata (a)–(c)) listed in the header of " +
        "GaroufalidisWheelerFigureEight.lean (owner ruling 2026-11-29). The λ-independence of the cocycle is the corollary " +
        "cocycle_avU_indep_of_GW17b, not a clause of GWTheorem17b; the state-integral clause of the source's (b) is not formalised.",
    },
  ],
});
