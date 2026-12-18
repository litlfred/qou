import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:main-equivalence",
  title: "Conjecture 1.0.1",
  tags: ["main-theorem", "equivalence-of-categories"],
  uses: ["intro-one-geometric"],
  cites: ["leitner2005"],
  tracking: ["qou-ese5", "qou-y5ov"],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Stated in the thesis as Theorem 1.0.1. Restated as a conjecture under the owner's standing rule of 2026-12-11 (a result with no proof is a conjecture with a tracking bean) and the owner's 2026-12-18 card \"Fix all 14 (standing rule)\": the thesis gives no proof (erratum E1.3), and no published proof was found. Tracking beans: qou-ese5 (write the two natural isomorphisms and formalise them), qou-y5ov (Dist(G) in Lean). The functors in each direction are the proved Propositions 6.2.5, 6.2.13 and 6.3.1 to 6.3.3." },
  ],
});
