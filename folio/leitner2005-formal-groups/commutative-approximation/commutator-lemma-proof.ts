import { proof } from "../../schema/builders";

export default proof({
  sketch: false,
  label: "prf:commutator-lemma",
  title: "Proof of Lemma 6.2.6",
  of: "lem:commutator-lemma",
  uses: ["lem:commutator-lemma"],
  cites: ["leitner2005"],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Reviewed as a full proof (bean qou-skf0, 2026-12-18): the edition proof with errata E6.14 and E6.15 applied is written out, and it matches the Lean." },
  ],
});
