import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:exterior-square-borromean",
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-14",
      body: "Proved in Lean (QOU.MassTheory.ExteriorSquarePerm.exterior_square_nat_decomposition_S10, no sorry, standard axioms only): over $\\mathbb{C}$, $\\Lambda^2(\\mathbb{C}^{10}) = \\operatorname{grad}(V_{\\mathrm{std}}) \\oplus \\Lambda^2 V_{\\mathrm{std}}$ as $S_{10}$-stable subspaces, $\\operatorname{grad}$ injective and equivariant, both summands irreducible, of dimensions 9 and 36 (irreducibility proved for every $n$ in characteristic 0). $\\Lambda^2$ is modelled as alternating 2-tensors, shown equal to the span of wedges. Still cited (Fulton–Harris Ex. 4.6, tracked in qou-oarv): the partition labels $(9,1)$ and $(8,1,1)$, since Mathlib has no Specht modules.",
    },
  ],
  title: "$45 = \\dim \\Lambda^2(V_{\\mathrm{nat}}^{10})$ — Borromean strand-pair representation",
  lean: {
    ref: "qou:QOU.MassTheory.ExteriorSquarePerm.exterior_square_nat_decomposition_S10",
  },
  cites: ["fulton-harris1991"],
  provedIn: {
    cite: "fulton-harris1991",
    locator:
      "Lecture 4, Ex. 4.6 (Λ^k V of the standard representation V of S_d is the Specht module of the hook (d-k,1^k)); cited only for the partition labels V_std = V_{(9,1)} and Λ²V_std = V_{(8,1,1)}. The decomposition, irreducibility and dimensions are proved in Lean (lean.ref); Prop. 3.12 (irreducibility of Λ^k V) is the classical source for the irreducibility.",
  },
  tracking: ["qou-oarv"],
  uses: [
    "rem:borromean-baryon-interpretation",
    "prop:spectral-sequence-collapse",
  ],
});
