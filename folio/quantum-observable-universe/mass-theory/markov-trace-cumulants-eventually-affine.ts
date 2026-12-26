import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:markov-trace-cumulants-eventually-affine",
  title: "Every cumulant of the centred Temperley–Lieb generator sum is affine in $n$ from $n = \\lfloor r/2 \\rfloor - 1$ on",
  lean: { ref: "qou:QOU.Observations.QCltMarkovCumulantSlopeSharp.kap_affine_sharp",
    validation: "not_checked",
  },
  uses: [
    "rem:glossary-temperley-lieb-algebra",
    "thm:jones-markov-trace",
    "prop:centered-hecke-variance-positive",
  ],
  cites: ["jones1983"],
  proofs: ["prf:markov-trace-cumulants-eventually-affine"],
  tags: ["q-clt", "cumulant", "markov-trace", "temperley-lieb", "cluster-property"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a QOU.Observations Lean module with no block (bean qou-qzlg, epic qou-qm2d). Module: lean/QOU/Observations/QCltMarkovCumulantSlopeSharp.lean, with lean/QOU/Observations/QCltMarkovSecondMoment.lean, QCltMarkovShift.lean, QCltMarkovGapFactor.lean, QCltMarkovCumulants.lean, QCltMarkovCumulantsGeneral.lean, QCltMarkovFourthMoment.lean and QCltMarkovCumulantsAllOrders.lean; no sorry and no axiom. Item 1 is kap_affine_sharp (lean.ref; the weaker threshold n ≥ r − 1 is QCltMarkovCumulantsAllOrders.kap_affine). Item 2 is M_eq_zero_of_count_one, cum_eq_zero_of_count_one and cum_eq_zero_of_wide, with QCltMarkovCumulantsAllOrders.cum_M_eq_zero. Item 3 is QCltMarkovSecondMoment.tau_S_sq and QCltMarkovCumulantsGeneral.eps_mul_delta_eps_sub_one (both over a commutative ring). Item 4 is kap_four_second_diff, kap_five_second_diff, kap_six_second_diff and kap_four_not_affine, kap_five_not_affine, kap_six_not_affine. Item 5 is QCltMarkovShift.tau_ext. Item 6 is QCltMarkovShift.tau_sh and tau_prod_X_shift, with QCltMarkovCumulantsAllOrders.M_sh, M_castSucc and cum_map. Item 7 is QCltMarkovGapFactor.tau_up_mul_sh and tau_prod_X_gap, with QCltMarkovCumulantsAllOrders.tau_split, M_factor and cum_M_eq_zero. Item 8 is QCltMarkovCumulantsAllOrders.Kap_eq_kap, Kap_split and QCltMarkovCumulantSlopeSharp.D_const_half (the weaker D_const has n ≥ r − 1). The Gaussian-limit remark is QCltMarkovCumulantsAllOrders.mom_convergesTo_gaussian (K a field with [LinearOrder K] [IsStrictOrderedRing K] [Archimedean K]; ConvergesTo is the located-cut convergence of QOU.Core.CutLimit; the limit is (δε − ε²)^k times (qGaussMoment (2k)).eval 1 = (2k − 1)!!), packaged as markovClassicalClt. Items 1, 2, 4–8 are stated over a field, as in the Lean." },
  ],
});
