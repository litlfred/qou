import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fake-degree-euler-parity",
  renamedFrom: ["prop:fake-degree-euler-not-concentrated"],
  title: "The coinvariant Euler characteristic of $V_\\lambda$ is concentrated only for $(2,2)$",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.FakeDegreeParity.fake_degree_every_item",
    validation: "leanok",
  },
  uses: [],
  cites: ["macdonald1995", "billey-konvalinka-swanson2020"],
  proofs: ["prf:fake-degree-euler-parity"],
  tags: ["fake-degree", "major-index", "coinvariant-algebra", "limitative"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.BraidsAndKnots.FakeDegreeParity.fake_degree_every_item (QOU/BraidsAndKnots/FakeDegreeEveryItem.lean); before, it named euler_tableaux_ne_concentrated only. That the condition on the shape is the same as having more than one tableau is now proved too. Axioms propext, Classical.choice, Quot.sound at most. Issue #21324." },
  ],
});
