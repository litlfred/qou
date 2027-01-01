import { proof } from "../../schema/builders";

export default proof({
  label: "prf:molien-weight-probability",
  title: "Proof that the Molien weight is a probability measure",
  uses: ["prop:molien-weight-probability"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): original wording: \"The Lean proof does not go through the coinvariant algebra: it uses the corpus's proof of the same identity for every $n$\"" },
  ],
});
