import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hyperreal-limit-transfer",
  of: "thm:hyperreal-limit-transfer",
  title: "Proof of limit transfer at the hyperreals",
  uses: ["thm:hyperreal-limit-transfer"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from reader prose during Tranche 12 voice drain (qou-6dtd): The Lean declarations prove these three statements for real sequences with Mathlib's hyperreals and its hyperfilter, without `sorry` and without the surreal field class." },
  ],
});
