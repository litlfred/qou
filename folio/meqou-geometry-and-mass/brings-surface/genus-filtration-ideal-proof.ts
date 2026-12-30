import { proof } from "../../schema/builders";

export default proof({
  label: "prf:genus-filtration-ideal",
  title: "Proof of genus-filtration ideal characterisation",
  lean: { ref: "qou:QOU.Archimedean.genus_filtration_every_item" },
  of: "prop:genus-filtration-ideal",
  tags: ["chebyshev", "yekutieli", "hecke-algebra", "ideal"],
  uses: [
    "prop:genus-filtration-ideal",
    "lem:genus-from-hecke-completeness",
    "rem:torus-evaluation-block-rank",
    "lem:chebyshev-degree-genus",
    "lem:genus-ideal-characterisation",
    "lem:hecke-genus-curvature",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean sibling proves the parity, degree and monic statements for $a_p$ over $\\mathbb{Z}$, the cutoff $(p-1)/2\\le4\\iff p\\le9$ for odd $p$, and that no $p\\ge11$ passes it. The declaration the result names records the four-part claim as an unasserted proposition over an abstract context: genus $4$, evaluation-matrix rank at most $4$ (the block-rank bound), ideal exponent $5$, and an abstract predicate saying that the ideal obstructs $T_{2,p}$ for every prime $p\\ge11$. Lean does not connect that predicate to $a_p$; the degree comparison above is what does." },
  ],
});
