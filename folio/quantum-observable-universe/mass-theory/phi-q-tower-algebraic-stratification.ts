import { remark } from "../../schema/builders";

export default remark({
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Reclassified from proposition to a conditional remark (owner-approved): the claim that the Frobenius norm evaluates in $\\mathbb{Z}[q^{\\pm 1/2}]$ was false ($\\mathrm{Li}_2^q$ has coefficients $1/(m[m]_q)$ and the norm needs a square root), and the identity rests on pentagon ascension, which is not proved. Label prefix changed prop: to rem: because the remark builder enforces it; the former proof block is retired to fsh-guts and its conditional argument is condensed into the remark. The Lean declaration phi_q_tower_algebraic_stratification_of_regrouping is unchanged and does not carry the ground-ring sentence." },
  ],
  label: "rem:phi-q-tower-algebraic-stratification",
  interprets: "conj:mass-endomorphism-tower",
  title:
    "Algebraic stratification of the Φ$_q$ tower in $H_n(R, q)$ (no 3-manifold language)",
  lean: {
    ref: "qou:QOU.BraidKnot.phi_q_tower_algebraic_stratification_of_regrouping",
    validation: "not_checked",
  },
  uses: ["def:phi-q-piece", "rem:mass-endomorphism-jet-tower", "prop:gb-spectral-sequence"],
  cites: ["shirshov1962", "jones1987"],
  tags: [
    "phi-q",
    "stratification",
    "hecke-algebra",
    "gs-filtration",
    "descent-tower",
    "no-3-manifold",
    "narrative-anchor",
  ],
});
