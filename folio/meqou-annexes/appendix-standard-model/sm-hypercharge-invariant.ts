import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:sm-hypercharge-invariant",
  title: "The hypercharge invariant",
  lean: {
    ref: "qou:QOU.StandardModel.HyperchargeInvariant",
    validation: "not_checked",
  },
  uses: [
    "meqou-foundations:conj:framed-braid-levi-grading-invariant",
    "meqou-foundations:def:writhe-character",
    "meqou-foundations:def:gauge-action-groupoid",
    "meqou-standard-model:def:coulomb-charge",
  ],
  cites: ["bilson-thompson2005", "finkelstein2008", "baez-huerta2010", "todorov2018"],
  computation: {
    engine: "python+mpmath",
    script:
      "computations/standard_model/sm_weinberg_gim_neutral_current_probe.py",
    witness:
      "computations/standard_model/sm_weinberg_gim_neutral_current_probe.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  tags: [
    "appendix",
    "standard-model",
    "hypercharge",
    "electroweak",
    "open-problem",
  ],
  authorNotes: [
    { kind: "status", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: TRIVIALLY-SATISFIABLE. I₃ is unconstrained, so I₃ := Q − Y/2 works for any orbit-invariant Y. Any groupoid with two non-isomorphic states of equal writhe satisfies the class. Lean: `QOU.StandardModel.hyperchargeInvariant_of_two_orbits` — the class is inhabited for any (Q, w) with two orbits sharing a w-value, because I₃ is unconstrained.", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
    {
      kind: "status",
      date: "2026-07-31",
      body:
        "**Primary conjecture, no instance (bean qou-q377).** " +
        "Formalize-first artifact for the hypercharge gap: the class " +
        "states the required properties (gauge-orbit invariance, " +
        "Gell-Mann–Nishijima, non-factorization through writhe); the " +
        "factorization criterion and the writhe-degenerate-pair " +
        "consequence are proved sorry-free. Candidate direction on " +
        "file (ribbon-framing twist, helon-model precedent) — " +
        "untested; see docs/audits/2026-07-31-sm-lit-analysis-" +
        "bean-workplan.md §1.",
    },
    {
      kind: "status",
      date: "2026-11-27",
      body:
        "**Anomaly route (bean qou-qvpl, PR #9729).** " +
        "QOU/StandardModel/AnomalyFreeHyperchargeUniqueness.lean " +
        "(0 sorry): on the SU(3)×SU(2) content of one generation with " +
        "five independent U(1) charges, the four perturbative anomaly " +
        "conditions hold iff the charges are yQ·(1,−4,2,−3,6) up to the " +
        "u↔d label, or vector-like; one neutral lepton then gives " +
        "yQ = ±1/6 and the 3/8 trace ratio. So Y is not a free second " +
        "datum once the representation content and anomaly freedom are " +
        "given. Still open: both of those inputs from the QOU axioms, " +
        "carried by the zero-instance class " +
        "CategoricalRibbonHyperchargeDerivationHypothesis (restated " +
        "2026-11-27; its old field was provable by rfl).",
    },
  ],
});
