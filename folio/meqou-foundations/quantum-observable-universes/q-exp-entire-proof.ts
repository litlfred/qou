import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-exp-entire",
  title: "Proof that the q-exponential is entire",
  uses: [
    "prop:q-exp-entire",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean declaration `QOU.QExp.qExpTerm_summable` proves the summability by this ratio argument." },
  ],
});
