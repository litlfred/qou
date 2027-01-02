import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:exterior-square-borromean",
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-22",
      body: "Proved in Lean, no sorry, standard axioms only (QOU.MassTheory.ExteriorSquareSpecht.exterior_square_borromean_S10). Over $\\mathbb{C}$, $\\Lambda^2(\\mathbb{C}^{10}) = \\operatorname{grad}(V_{\\mathrm{std}}) \\oplus \\Lambda^2 V_{\\mathrm{std}}$ as $S_{10}$-stable subspaces, with both summands irreducible of dimensions 9 and 36 (ExteriorSquarePermIrreducible; irreducibility holds for every $n$ in characteristic 0). The partition labels are proved in HeckeTemperleyLieb.ExteriorSquareSpechtHooks: equivariant maps out of the polytabloid Specht modules of HeckeTemperleyLieb.Specht are injective on $S^{(9,1)}$ and $S^{(8,1,1)}$, with images exactly $V_{\\mathrm{std}}$ and $\\Lambda^2 V_{\\mathrm{std}}$. Both hold for every hook with a leg of length 1 or 2, over a commutative domain of characteristic 0 whose nonzero scalars are units (and, for the leg of length 2, where Specht modules are simple; both hold over $\\mathbb{C}$).",
    },
  ],
  title: "$45 = \\dim \\Lambda^2(V_{\\mathrm{nat}}^{10})$ — Borromean strand-pair representation",
  lean: {
    ref: "qou:QOU.MassTheory.ExteriorSquareSpecht.exterior_square_borromean_S10",
  },
  cites: ["fulton-harris1991", "james1984representation"],
  uses: [
    "rem:borromean-baryon-interpretation",
    "meqou-geometry-and-mass:prop:spectral-sequence-collapse",
  ],
});
