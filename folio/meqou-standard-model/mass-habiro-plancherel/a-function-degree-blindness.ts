import { remark } from "../../schema/builders";

export default remark({
  label: "rem:a-function-degree-blindness",
  title: "The a-function gives the degree of $V_\\lambda$ but does not force its concentration",
  interprets: "prop:delta-lambda-dt-index-unification",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.jetorder_valuation_cannot_force_single_degree",
    validation: "leanok",
  },
  uses: ["meqou-foundations:rem:valuation-degree-blindness", "prop:delta-lambda-dt-index-unification", "prop:fake-degree-euler-not-concentrated"],
  cites: ["macdonald1995"],
  tags: ["a-function", "fake-degree", "springer-correspondence", "delta-lambda", "limitative"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-28",
      body: "Last sentence updated on owner card 2026-12-28 12:56:11Z (card cmsg_01H9cBvdoT3vcjHkS7QAyTqgDXLkrLuwNJmC1NLLJthseM), verbatim option \"Open it, update remark later\": the open question is answered by prop:fake-degree-euler-not-concentrated (bean qou-8tjd).",
    },
    {
      kind: "status",
      date: "2026-12-28",
      body: "Added on owner card 2026-12-28 06:39:09Z (card cmsg_01H9cBvdoT3vcjHkS7QAyTqg1jkxXMX2Nh9BJsvLS9zT1n), verbatim option \"Correct wording, add remark, close\" on \"Close the a-function bean and correct the Δ_λ wording?\"; docs/coordination/owner-rulings.md. Bean qou-71ma answered no. Lean on main: `QOU/BraidsAndKnots/DeltaLambdaJetOrderDegreeSelection.lean` (`jetorder_valuation_cannot_force_single_degree` at n = 5, `fakeCoeff_at_valuation_eq_one`, `valuation_and_totalDim_do_not_determine_gradedEuler` for every total dimension); the concentrated object is `gradedDimG` in `DeltaLambdaDTIndexGeneralN.lean`, concentrated by definition. Audit docs/audits/2026-08-02-deltalambda-jetorder-degree-selection.md.",
    },
  ],
});
