import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:least-action-principle",
  renamedFrom: ["conj:least-action-principle"],
  lean: {
    ref: "qou:PositiveWordTraceDegree.fewest_crossings_least_degree",
    validation: "leanok",
  },
  title: "Least action is fewest crossings for positive words",
  uses: [
    "def:dequantised-action",
    "prop:positive-word-degree",
    "def:categorical-action",
  ],
  proofs: ["prf:least-action-principle"],
  authorNotes: [
    { kind: "refined-framing", date: "2027-01-01", body: "Restated from conj:least-action-principle (bean qou-0fgy). Proved for positive words on any number of strands. Dropped: the selection postulate, whose rule is least size of the trace; it has no set of braid words as feasible set, and item 2 shows that the two rules differ. Lean: PositiveWordTraceDegree.trace_degree, fewest_crossings_least_degree, least_trace_ne_least_degree. The Hecke relations and the Markov trace are hypotheses there; that the trace exists on every number of strands is Ocneanu's theorem." },
    { kind: "status", date: "2026-12-31", body: "Lean v4.35.0 Stage-T2 formalization (`QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.LeastActionPrincipleClass`, `0` global instances, `fake_retirements = 0`) with proved uniqueness theorem `least_action_minimizer_value_unique`." },
    {
      kind: "status",
      date: "2026-12-25",
      body:
        "Owner card 2026-12-25, \"Add evidence note (math PR)\". Optimiser-agreement test (issue #16232, PR #19233; preregistered, exact, computations/probes/least_action_agreement/). Gluon stabiliser: all 84 candidates over {sigma_0, sigma_1, L_+ = sigma_0 sigma_1, L_- = sigma_1 sigma_0} are positive, so deg_q tr_M equals the crossing count (prop:positive-word-degree) and fewest crossings agrees with least action on any feasible subset. Covalent bond, photon alphabet: on the positive feasible bonds (sigma_4, sigma_5, sigma_6) the degree equals the crossing count and least action picks sigma_5^2, as fewest crossings does. On the full alphabet with V_s = sigma_s sigma_{s+1}^{-1} the two rules disagree: V-letter bonds have degree offsets -2 to -10, least action picks V_5 V_4 (order pe) or a four-way tie at degree -1 (order ep). This agrees with the statement's restriction to positive feasible sets. The selection postulate has no finite feasible set and is not tested. Statement unchanged.",
    },
    {
      kind: "status",
      date: "2026-12-20",
      body:
        "Owner card 2026-12-20, \"Definition, lemma, conjecture\" (issue #16232, PR #16259). Evidence: preregistered exact test in H_3(q), z = q^3/(q^2+1): for all 511 positive words of length <= 8, deg_q tr_M(T_w) equals the crossing count; over all 5,461 words of length <= 6 in sigma_1^{+-1}, sigma_2^{+-1} the two-sided degree is not the crossing count (14 distinct offsets). For the bond words V^k, deg_q tr_M = 2k - 2 for 2 <= k <= 10; V^1 (deg -2) is outside the feasible set. Agreement of optimisers on the rebuilt ILP feasible sets is untested. Tracking bean qou-0fgy.",
    },
  
  ],
  tags: ["least-action", "categorical-action", "integer-program", "tropical", "selection-rule"],
});
