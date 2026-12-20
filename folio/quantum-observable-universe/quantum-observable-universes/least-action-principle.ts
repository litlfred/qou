import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:least-action-principle",
  title: "Least-action principle for the word selection rules",
  tracking: ["qou-0fgy"],
  uses: [
    "def:dequantised-action",
    "lem:degree-max-plus-homomorphism",
    "def:categorical-action",
    "rem:gluon-stabiliser-ledger",
    "rem:ilp-covalent-bond",
    "rem:knot-operator-selection-postulate",
    "prop:even-twist-action-convexity",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-20",
      body:
        "Owner card 2026-12-20, \"Definition, lemma, conjecture\" (issue #16232, PR #16259). Evidence: preregistered exact test in H_3(q), z = q^3/(q^2+1): for all 511 positive words of length <= 8, deg_q tr_M(T_w) equals the crossing count; for words with inverse letters it does not (14 distinct offsets over 5,461 words of length <= 6). For the bond words V^k, deg_q tr_M = 2k - 2 for 2 <= k <= 10; V^1 (deg -2) is outside the feasible set. Agreement of optimisers on the rebuilt ILP feasible sets is untested. Tracking bean qou-0fgy.",
    },
  ],
  tags: ["least-action", "categorical-action", "integer-program", "tropical", "selection-rule"],
});
