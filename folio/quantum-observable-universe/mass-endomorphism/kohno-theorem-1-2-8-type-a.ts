import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:kohno-theorem-1-2-8-type-a",
  title: "Kohno's Theorem 1.2.8 in type A: the monodromy of the Knizhnik--Zamolodchikov connection on $(\\mathbb{C}^d)^{\\otimes(N+1)}$ is conjugate to Kohno's operators by a family analytic in the coupling, and these operators commute with $\\mathcal{U}_q(\\mathfrak{sl}_d)$",
  lean: {
    ref: "qou:QOU.Mass.KohnoThm128.kohnoThm128TypeA",
    validation: "not_checked",
  },
  uses: ["prop:drinfeld-kohno-theorem", "prop:kz-flat-every-n", "prop:hecke-standard-basis"],
  cites: ["kohno1987", "jimbo1986"],
  proofs: ["prf:kohno-theorem-1-2-8-type-a"],
  tags: ["drinfeld-kohno", "kz-connection", "monodromy", "hecke-algebra", "quantum-group", "classical"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body:
        "New block for a QOU.Core Lean module with no block (bean qou-whlc, epic qou-qm2d). Module: lean/QOU/Transcendental/MassTheory/KohnoThm128/KohnoTypeAFull.lean, " +
        "no sorry and no axiom (lexical scan of its 461-module import closure: no sorry, admit, native_decide, axiom or opaque). " +
        "kohnoThm128TypeA d N is the conjunction KohnoThm128TypeA d N = KohnoTypeA d N ∧ KohnoUqTypeA d N (definitions in " +
        "lean/QOU/Transcendental/MassTheory/KohnoThm128.lean). Part 1 is kohnoTypeA (KohnoThm128/KohnoTypeAAll.lean), with conjugator " +
        "(KohnoThm128/Conjugator.lean: conjugator_mul), analyticAt_conjugator (ConjugatorAnalytic.lean) and conjugator_zero (ConjugatorZero.lean). " +
        "Part 2 is kohnoUqTypeA (KohnoThm128/KohnoUqTypeAProof.lean), the complex instance of the ring-first BraidKnotOctonion.KohnoUqCommute.kohno_uq_typeA. " +
        "Core modules covered: QOU.Core.KohnoThm128Tq (kohnoTEnd, kohnoT, kohnoT_eq_rCheckN, kohnoT_sq, kohnoT_one, siteProd, multiDiag, cartanK, " +
        "Tsite, embedPair_kohnoT, commute_toMatrix': the operator T(q) of the statement, its comparison with Jimbo's matrix used in step 3 of the proof, " +
        "and the operators of part 2) and QOU.Core.KohnoThm128Algebra (invol, invol_sq, intertwine: the explicit two-strand conjugator 1 + P'P behind " +
        "kohnoTypeA_two, which the general proof does not need). The duplicate KohnoThm128TypeAProof.lean is retired and not referenced.",
    },
    {
      kind: "note",
      date: "2026-12-26",
      body:
        "What the Lean does not state, so the text does not either: (a) the Casimir of sl_d is not formalised in this theorem; the residues are " +
        "given directly as P_ab - 1/d, which is the trace-form Casimir on C^d ⊗ C^d (the statement says so as a reading). (b) The monodromy is the " +
        "transport along the explicit half-turns of KZHolonomy.BraidGeometry.genPath; its identification with the fundamental group of the " +
        "configuration space is elsewhere. (c) Part 2 is commutation with three explicit operators for each i; that these operators satisfy the " +
        "relations of U_q(sl_d) is not part of the theorem. (d) epsilon is not explicit. (e) Types B, C, D: KohnoTypeAFull's docstring says KohnoBCD " +
        "is 'not proved', but KohnoThm128/KohnoSoProof.lean (kohnoSo, so(N), every N) and KohnoSpProof.lean (kohnoSp, sp(N), N even) prove KohnoSo and " +
        "KohnoSp, with a clean import closure (330 modules). They are not part of kohnoThm128TypeA, so this block states nothing for them; a " +
        "separate block would need the owner's decision. (f) The Lean also covers d = 0, where the space is zero; the statement takes d >= 1. " +
        "(g) Source readings: in the held copy of kohno1987 the placement of the (1 - q^2) term in (1.2.9) and the scalar and q(lambda) of " +
        "Theorem 1.2.8 are illegible. The block uses the Lean's readings (KohnoThm128.lean, 'Readings and source notes'): the [y < x] placement, " +
        "the one under which T(q) commutes with Kohno's coproduct as printed, and the scalar e^{2 pi i kappa (1 - 1/d)} with q = e^{-2 pi i kappa}, " +
        "derived from the two-strand case (kohnoTypeA_two).",
    },
  ],
});
