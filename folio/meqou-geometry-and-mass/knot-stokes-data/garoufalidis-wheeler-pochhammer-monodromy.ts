import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:garoufalidis-wheeler-pochhammer-monodromy",
  renamedFrom: ["meqou-annexes:prop:garoufalidis-wheeler-pochhammer-monodromy"],
  title:
    "Garoufalidis–Wheeler Theorem 1.5, monodromy part: the monodromy of the $q$-Pochhammer difference equation is $1$",
  lean: {
    ref: "qou:QOU.QCalculus.GaroufalidisWheelerPochhammerModule.gwTheorem15Monodromy",
    validation: "not_checked",
  },
  cites: ["garoufalidis-wheeler-modular", "gasper-rahman-2004"],
  proofs: ["prf:garoufalidis-wheeler-pochhammer-monodromy"],
  tags: [
    "q-pochhammer",
    "q-difference-equation",
    "monodromy",
    "jacobi-triple-product",
    "garoufalidis-wheeler",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body:
        "New block for a QCalculus Lean module with no block (bean qou-3cqv, epic qou-qm2d); re-scoped 2026-12-26 " +
        "(review fix list) to the monodromy part of Garoufalidis–Wheeler Theorem 1.5. " +
        "lean.ref: theorem gwTheorem15Monodromy : GWTheorem15Monodromy in " +
        "lean/QOU/Transcendental/QCalculus/GaroufalidisWheelerPochhammerModuleReal/MonodromyHolds.lean, " +
        "proved as monodromy_of_JTP applied to MathlibExt.JacobiTripleProductAnalytic.jacobiTripleProduct " +
        "(lean/QOU/Transcendental/MathlibExt/JacobiTripleProductAnalytic.lean). The Prop GWTheorem15Monodromy " +
        "(GaroufalidisWheelerPochhammerModuleReal/MonodromyOfJTP.lean) is: for all t q : ℂ, t ≠ 0, q ≠ 0, ‖q‖ < 1, " +
        "jacobiTheta t q ≠ 0 imply monodromy t q = 1. Definitions: qPochInf, jacobiTheta, JacobiTripleProduct in " +
        "lean/QOU/Transcendental/MathlibExt/QPochhammerTheta.lean; f0, g1 (F0Solves.lean), monodromy (MonodromyEq.lean). " +
        "Proof steps: f0_solves (F0Solves.lean), g1_solves (G1Solves.lean), monodromy_eq (MonodromyEq.lean), " +
        "monodromy_eq_one_iff (MonodromyEqOneIff.lean), monodromy_of_JTP (MonodromyOfJTP.lean), and the closing remark " +
        "f0_eq_g1_of_JTP (F0EqG1OfJTP.lean). These specialise the CommRing algebraic core in " +
        "lean/QCalculus/GaroufalidisWheelerPochhammerModule.lean (f0Alg_solves, g1Alg_solves, monodromyAlg_eq, " +
        "monodromyAlg_eq_one_iff, f0Alg_eq_g1Alg); the finite-product remark is qPochFin_shift and " +
        "qPochFin_solves_residual there. The modularity of Omega_S (OmegaSModular, omegaSModular_holds, the other " +
        "half of Theorem 1.5, combined in gwTheorem15) is not stated in this block.",
    },
  ],
});
