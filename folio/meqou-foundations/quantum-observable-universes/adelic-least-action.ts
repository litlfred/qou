import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:adelic-least-action",
  renamedFrom: ["conj:adelic-least-action"],
  lean: { ref: "qou:QOU.LeastAction.SelectionRulePlaces.least_action_at_every_place" },
  title: "Least action at every place of the function field, for two selection rules",
  proofs: ["prf:adelic-least-action"],
  uses: [
    "prop:least-action-principle",
    "def:dequantised-action",
    "lem:degree-max-plus-homomorphism",
  ],
  cites: ["einsiedlerkapranovlind2006", "litvinov2007"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Proved (bean qou-0fgy); was conj:adelic-least-action. Lean: QOU/LeastAction/SelectionRulePlaces.lean and CyclotomicTraceFactors.lean. The 84 stabiliser words have eleven different traces; their factors other than q^2+1 and q^4+1 are four polynomials that no cyclotomic polynomial divides. The list of bond words comes from a computation at one value of q and is an input." },
    { kind: "refined-framing", date: "2027-01-01", body: "Known cases updated (bean qou-0fgy). Lean: PositiveWordTraceDegree.phi8_cancelling (the place Phi_8 is cancelling) and QOU/LeastAction/AdelicCyclotomicObstruction.lean (the full twists). The factorisation of the 52 traces is exact computer algebra, not Lean, so the block stays a conjecture." },
    {
      kind: "refined-framing",
      date: "2026-12-29",
      body:
        "Owner card 2026-12-29, \"Restate as proposed\": the statement is now at infinity (bar-paired with 0) plus the non-cancelling cyclotomic places. Read separately, the old all-places form fails at q = 0 (probe computations/probes/adelic_least_action, results.md). The mirrored q = 0 statement equals the infinity statement by markov_param_mirror (results-restatements.md). Wording: one positive cone up to a common unit.",
    },
    {
      kind: "status",
      date: "2026-12-29",
      body:
        "Owner card 2026-12-29, \"A + B: also adelic conjecture\" (thread \"Generalise least action beyond ordered rings\"). Tested 2026-12-29 at infinity, 0 and Phi_1..Phi_12 (see the refined-framing note). Lean carrier is a content-bearing class with no instance.",
    },
  ],
  tags: ["least-action", "tropical", "adelic", "valuation", "selection-rule"],
});
