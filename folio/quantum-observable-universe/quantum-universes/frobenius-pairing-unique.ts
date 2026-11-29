import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:frobenius-pairing-unique",
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration frobeniusForm_unique_of_schur proves uniqueness up to an invertible scalar when $A$ is a simple object and the unit is simple in a preadditive category with kernels, hypotheses under which a nonzero form makes $A \\cong \\mathbf{1}$; the case of $A$ simple as an algebra and the statement for the induced pairings are not formalised." },
  ],
  title: "Uniqueness of the Frobenius pairing",
  lean: { ref: "qou:QOU.FrobeniusHopfData.frobeniusForm_unique_of_schur",
    validation: "not_checked",
  },
  uses: ["prop:frobenius-pairing-exists"],
  proofs: ["prf:frobenius-pairing-unique"],
  tags: ["uniqueness", "frobenius-pairing", "quantum-universe"],
});
