import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:faddeev-phi-elliptic-freedom",
  title: "The two Faddeev shift equations are preserved by any doubly periodic factor",
  lean: { ref: "qou:QOU.QBeta.FaddeevPhiEllipticFreedom.faddeevPhi_mul_elliptic",
    validation: "not_checked",
  },
  cites: ["faddeev1995", "faddeev-kashaev-volkov2000"],
  proofs: ["prf:faddeev-phi-elliptic-freedom"],
  tags: ["faddeev", "quantum-dilogarithm", "modular-double", "q-difference", "uniqueness"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a QCalculus Lean module with no block (bean qou-3cqv, epic qou-qm2d). Module: lean/QCalculus/FaddeevPhiEllipticFreedom.lean (namespace QOU.QBeta.FaddeevPhiEllipticFreedom), no sorry and no axiom. faddeevPhi_mul_elliptic (lean.ref) is the statement; the class hypothesis is QOU.MathlibExt.FaddeevQuantumDilogarithm.FaddeevPhi b Phi (lean/QOU/Transcendental/QCalculus/FaddeevQuantumDilogarithm/PhiBZero.lean), whose three fields hb, shift_b, shift_binv are spelled out in the statement. lean/QCalculus/FaddeevSolutionSet.lean proves the same result again as QOU.Mathlib.FaddeevSolutionSet.faddeevPhi_mul_periodic (a duplicate), and faddeevPhi_mul_latticeIndicator there is the lattice-indicator example in the remark." },
  ],
});
