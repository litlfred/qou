import { remark } from "../../schema/builders";

export default remark({
  authorNotes: [
    { kind: "note", body: "The Frobenius norm does not evaluate in $\\mathbb{Z}[q^{\\pm 1/2}]$: $\\mathrm{Li}_2^q$ has coefficients $1/(m[m]_q)$ and the norm needs a square root. The identity is conditional on pentagon ascension, which is not proved. The Lean declaration phi_q_tower_algebraic_stratification_of_regrouping does not carry the ground-ring sentence." },
  ],
  label: "rem:phi-q-tower-algebraic-stratification",
  interprets: "ident:mass-endomorphism-tower",
  title:
    "Algebraic stratification of the Φ$_q$ tower in $H_n(R, q)$ (no 3-manifold language; conditional)",
  lean: {
    ref: "qou:QOU.BraidKnot.phi_q_tower_algebraic_stratification_of_regrouping",
    validation: "not_checked",
  },
  uses: ["meqou-geometry-and-mass:def:phi-q-piece", "rem:mass-endomorphism-jet-tower", "meqou-geometry-and-mass:prop:gb-spectral-sequence"],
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
