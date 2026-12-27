import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:habiro-double-twist-kashaev",
  title: "Habiro elements of the double twist knots and their values at roots of $\\Phi_N$",
  lean: { ref: "qou:QCalculus.HabiroSeries.evalRoot_doubleTwistPos",
    validation: "not_checked",
  },
  uses: ["prop:habiro-cyclotomic-series", "prop:habiro-coloured-jones-root-value"],
  cites: ["masbaum2003", "lovejoy-osburn", "habiro2000", "habiro2008"],
  proofs: ["prf:habiro-double-twist-kashaev"],
  tags: ["habiro-ring", "cyclotomic-expansion", "double-twist-knot", "twist-knot", "kashaev-invariant", "gaussian-binomial", "commutative-ring"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a QCalculus Lean module with no block (bean qou-3cqv, epic qou-qm2d). Module: lean/QCalculus/HabiroDoubleTwist.lean, no sorry and no axiom. Part 1 is evalRoot_doubleTwistPos (named by lean.ref) and evalRoot_doubleTwistNeg, with evalRoot_gaussBinom (via map_gaussBinom); part 2 is poch_qInv (from poch_of_mul_eq_one) and doubleTwistNeg_zero_zero. The definitions are chainPos, chainNeg, coeffPos, coeffNeg, doubleTwistPos, doubleTwistNeg; Lean's index 0 is the $m = 1$ here. The Gaussian binomial is QOU.QBeta.HabiroTailStar.gaussBinom (lean/QCalculus/HabiroTailStar.lean). The identification $K^{\\pm}_{m,p} = K(H^{\\pm}_{m,p})$ used in the closing remark is doubleTwistPos_eq_kashaevElement / doubleTwistNeg_eq_kashaevElement in lean/QCalculus/HabiroColoredJones.lean (both rfl). That these elements carry the coloured Jones polynomials of the double twist knots is Lauridsen's expansion, cited, not formalised; Lauridsen's thesis is not in references.bib." },
  ],
});
