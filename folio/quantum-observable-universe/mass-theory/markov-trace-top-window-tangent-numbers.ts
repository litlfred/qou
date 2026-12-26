import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:markov-trace-top-window-tangent-numbers",
  title: "The top-window cumulant sum of the centred Temperley–Lieb generator sum is a tangent number",
  lean: { ref: "qou:QOU.Observations.QCltMarkovTopWindow.topWindow_tangent",
    validation: "not_checked",
  },
  uses: ["prop:markov-trace-cumulants-eventually-affine"],
  cites: [],
  proofs: ["prf:markov-trace-top-window-tangent-numbers"],
  tags: ["q-clt", "cumulant", "markov-trace", "temperley-lieb", "tangent-numbers", "chord-diagram"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a QOU.Observations Lean module with no block (bean qou-qzlg, epic qou-qm2d). Module: lean/QOU/Observations/QCltMarkovTopWindowCumulant.lean, with lean/QOU/Observations/QCltMarkovTopWindow.lean, QCltMarkovTopWindowMoment.lean, CrossingChainTangentNumbers.lean and TangentNumberChordRecursion.lean (all but the last two in namespace QOU.Observations.QCltMarkovTopWindow); no sorry and no axiom. lean.ref is topWindow_tangent, the closed form of item 3, which is proved by rewriting topWindow_eq_crossChain (item 2) with CrossingChainTangentNumbers.crossChain_eq_topCoeff. Item 1 is M_pair (moment), cum_pair (cumulant) and cum_eq_kc (the general closed form); item 2 is topWindow_eq_crossChain, through topWindow_eq_pairWindow; item 3 is CrossingChainTangentNumbers.crossChain_tangent, from crossChain_eq and TangentNumberChordRecursion.chordTotal_eq; the values are crossChain_one, crossChain_two, crossChain_three, zigzag_values and topCoeff_values (by decide). Items 1 and 2 are stated over a field with δε = 1, as in the Lean; item 3 is over ℤ." },
  ],
});
