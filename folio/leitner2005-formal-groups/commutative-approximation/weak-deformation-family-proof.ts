import { proof } from "../../schema/builders";

export default proof({
  sketch: false,
  label: "prf:weak-deformation-family",
  title: "Proof of Proposition 6.2.9",
  of: "prop:weak-deformation-family",
  uses: ["prop:weak-deformation-family", "prop:ug-first-order"],
  cites: ["leitner2005"],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Reviewed as a full proof (bean qou-skf0, 2026-12-18): the corrected proof in the statement block settles every step (E6.18, E2.6, E3.8), under the no-lambda-torsion hypothesis of (3)." },
  ],
});
