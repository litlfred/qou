import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cl2-pentagon-unit-circle",
  uses: ["meqou-foundations:prop:clausen-unit-circle-pentagon"],
  title: "The five-term relation on the unit circle is the duplication formula of the Clausen function",
  lean: { ref: "qou:QOU.Archimedean.Cl2PentagonUnitCircle.pentagonSum_eq", validation: "leanok" },
  proofs: ["prf:cl2-pentagon-unit-circle"],
  cites: ["zagier1986"],
  tags: ["dilogarithm", "clausen", "five-term-relation"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "New block (bean qou-dlx3). Item 1 is `QOU.Archimedean.Cl2PentagonUnitCircle.closure_iff`, and its algebraic step holds over every commutative ring (`FiveTermUnitCircle.chord_eq_iff`). Item 2 is `pentagonSum_eq`. The class `Cl_2_PentagonIdentity` asked for the relation for any three angles, which is false (`not_three_angle_pentagon`). It is restated with the closure condition and has an instance." },
  ],
});
