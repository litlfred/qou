import { remark } from "../../schema/builders";

export default remark({
  label: "rem:fl-leaves-in-cells-known",
  title: "Proposition 5.6 of the source: what is known",
  interprets: "conj:fl-leaves-in-cells",
  uses: ["conj:fl-leaves-in-cells", "def:fl-tetraplectic-leaf", "prop:fl-bruhat-quatrisson-flag", "rem:erratum-e5-4-lean", "thm:fl-leaves-are-cells-corrected", "rem:fl-embeddings-respect-withdrawn"],
  cites: ["fothleitner2003", "lu1999", "soibelman1991"],
  // status 2026-12-25: first claim proved for n=3 and at Sigma P_w Sigma for all n; F_w vacuous for n>=3 and not a tetraplectomorphism for aleph+; last claim (Sigma-translates) proved for every n from Ad_sigma Lambda = Lambda, without Lemma 5.5
});
