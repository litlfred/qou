import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fake-degree-euler-not-concentrated",
  title: "The coinvariant Euler characteristic of $V_\\lambda$ is concentrated only for $(2,2)$",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.FakeDegreeParity.fake_degree_every_item",
    validation: "leanok",
  },
  uses: ["prop:delta-lambda-dt-index-unification"],
  cites: ["macdonald1995", "billey-konvalinka-swanson2020"],
  proofs: ["prf:fake-degree-euler-not-concentrated"],
  tags: ["fake-degree", "major-index", "coinvariant-algebra", "delta-lambda", "limitative"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.BraidsAndKnots.FakeDegreeParity.fake_degree_every_item (QOU/BraidsAndKnots/FakeDegreeEveryItem.lean); before, it named euler_tableaux_ne_concentrated only. That the condition on the shape is the same as having more than one tableau is now proved too. Axioms propext, Classical.choice, Quot.sound at most. Issue #21324." },
    {
      kind: "status",
      date: "2026-12-28",
      body: "(Superseded 2026-12-28.) Added on owner card 2026-12-28 12:56:11Z (card cmsg_01H9cBvdoT3vcjHkS7QAyTqgDXLkrLuwNJmC1NLLJthseM), verbatim option \"Open it, update remark later\" on \"Add the fake-degree parity proposition to the paper?\"; docs/coordination/owner-rulings.md. Bean qou-8tjd. Lean: `QOU/BraidsAndKnots/FakeDegreeParity.lean` (`exists_completion`, `opposite_parity_tableaux`, `abs_sum_sign_lt_card`, `euler_ne_concentrated`, `mem_tableaux`, `euler_tableaux_ne_concentrated`, `two_two_euler_tableaux`), sorry-free, axioms propext, Classical.choice, Quot.sound. The statement also follows from the classification of realised major index values in billey-konvalinka-swanson2020; the proof here is independent of it.",
    },
  ],
});
