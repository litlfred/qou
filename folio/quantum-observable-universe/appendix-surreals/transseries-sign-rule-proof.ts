import { proof } from "../../schema/builders";

export default proof({
  label: "prf:transseries-sign-rule",
  of: "prop:transseries-sign-rule",
  title: "Proof of the transseries sign rule",
  uses: ["prop:transseries-sign-rule", "def:depth-one-transseries", "prop:transseries-instanton-beyond-all-orders"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from reader prose during Tranche 12 voice drain (qou-6dtd): All three are proved in Lean without `sorry` over Mathlib's lexicographic Hahn series." },
  ],
});
