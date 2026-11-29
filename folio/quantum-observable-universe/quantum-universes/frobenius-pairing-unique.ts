import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:frobenius-pairing-unique",
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration frobeniusForm_unique_of_schur proves the case in which $A$ is a simple object and the unit is simple, in a preadditive category with kernels; under those hypotheses a nonzero form forces $A \\cong \\mathbf{1}$. The central symmetric case stated here, proved via $\\lambda_2 = \\lambda_1(a\\,\\cdot\\,)$ with $a$ central, is not formalised." },
  ],
  title: "Uniqueness of the Frobenius pairing",
  lean: { ref: "qou:QOU.FrobeniusHopfData.frobeniusForm_unique_of_schur",
    validation: "not_checked",
  },
  uses: ["prop:frobenius-pairing-exists"],
  proofs: ["prf:frobenius-pairing-unique"],
  tags: ["uniqueness", "frobenius-pairing", "quantum-universe"],
});
