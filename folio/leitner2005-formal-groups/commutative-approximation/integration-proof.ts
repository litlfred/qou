import { proof } from "../../schema/builders";

export default proof({
  sketch: true,
  label: "prf:integration",
  title: "Proof of Proposition 6.2.13",
  of: "prop:integration",
  uses: ["prop:integration", "lem:commutator-lemma", "rem:bialgebra-on-cx"],
  cites: ["leitner2005"],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Sketch (bean qou-skf0 review, 2026-12-18). Missing steps: the transfer of the DVPS structure (Remark 6.2.10.2) to D is only invoked by analogy, and the claim of erratum E6.22, that the formal group realised by D is 1-geometric with generating family the H_i, is justified only by the sketch. The coproduct computation is complete." },
  ],
});
