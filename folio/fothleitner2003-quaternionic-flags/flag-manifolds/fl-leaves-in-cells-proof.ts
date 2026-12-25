import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fl-leaves-in-cells",
  sketch: true,
  title: "Proof of Proposition 5.6",
  of: "prop:fl-leaves-in-cells",
  uses: ["prop:fl-leaves-in-cells", "def:fl-tetraplectic-leaf", "rem:erratum-e5-4-lean", "thm:fl-leaves-are-cells-corrected", "lem:fl-embeddings-respect"],
  cites: ["fothleitner2003", "lu1999", "soibelman1991"],
  // status 2026-12-25: first claim proved for n=3 and at Sigma P_w Sigma for all n; F_w vacuous for n>=3 and not a tetraplectomorphism for aleph+
});
