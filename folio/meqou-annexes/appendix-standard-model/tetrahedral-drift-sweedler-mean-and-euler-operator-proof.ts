import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tetrahedral-drift-sweedler-mean-and-euler-operator",
  of: "prop:tetrahedral-drift-sweedler-mean-and-euler-operator",
  uses: [
    "prop:tetrahedral-drift-sweedler-mean-and-euler-operator",
    "meqou-geometry-and-mass:prop:discrete-quantum-pressure",
  ],
  tags: ["appendix", "standard-model", "quantum-pressure", "laurent-polynomial"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «The Lean module realises $\\mathcal{E}_q$ on coefficients, $a\\,q^n \\mapsto n\\,a\\,q^n$ extended additively on Mathlib's Laurent polynomials;» | «It proves the Leibniz rule by induction over sums of monomials, and checks the identities by ring normalisation»" },
  ],
});
