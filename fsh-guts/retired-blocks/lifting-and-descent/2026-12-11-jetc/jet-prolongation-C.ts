import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:jet-prolongation-C",
  lean: { ref: "qou:QOU.Torsion.jet_prolongation_C",
    validation: "not_checked",
  },
  title: "Archimedean realisation of jet prolongation",
  tags: ["archimedean", "jet-bundle"],
  uses: ["prop:jet-prolongation", "ex:c-quantum-observable-universe"],
  proofs: ["prf:jet-prolongation-C"],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Relocated from the statement (owner: \"Fix all as proposed\", 2026-12-07; Lean meta-commentary does not belong in a result statement): Dimension preservation is one of the **defining conditions** of a jet prolongation, not a consequence of the others: `prolonged` and `base` are independent data, so nothing forces their CR dimensions to agree except the condition itself. The statement returns that condition under a readable name and derives nothing. Read the statement as fixing what a prolongation *is*, not as a corollary of the construction." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration jet_prolongation_C returns the dimension-preservation field of a jet-prolongation record; the existence and uniqueness of the connection $A'$ determined by $(A, g)$ and the quantum observable universe structure on $\\mathcal{S}'$ are not formalised." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The formal backing `QOU.Torsion.jet_prolongation_C` returns that condition under a readable name — the Mathlib accessor idiom — and derives nothing." },
  ],
});
