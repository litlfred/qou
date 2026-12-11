import { proof } from "../../schema/builders";

export default proof({
  label: "prf:transseries-instanton-beyond-all-orders",
  of: "prop:transseries-instanton-beyond-all-orders",
  title: "Proof that an instanton term is smaller than every perturbative term",
  uses: ["prop:transseries-instanton-beyond-all-orders", "def:depth-one-transseries"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from reader prose during Tranche 12 voice drain (qou-6dtd): The Lean declaration proves exactly this statement, sorry-free over Mathlib's lexicographic Hahn series, by the same two steps." },
  ],
});
