import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fibre-functor-atlas",
  lean: { ref: "qou:QOU.QuantumObservableUniverse.fibre_functor_atlas_torsor", validation: "not_checked" },
  title:
    "Fibre functors as an affine atlas with $G$-torsor transitions",
  tags: [
    "fibre-functor",
    "affine-chart",
    "atlas",
    "tannaka-krein",
    "G-torsor",
    "cocycle",
  ],
  uses: [
    "def:contact-affine-chart",
    "rem:tannaka-krein-overview",
  ],
  authorNotes: [
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "(Resolved 2026-12-07: fibre_functor_atlas_torsor now proves the torsor statement.) The Lean declaration fibre_functor_atlas derives $g_{ii} = 1$ and $g_{ji} = g_{ij}^{-1}$ from an assumed cocycle condition on transition elements; that the monoidal natural isomorphisms between two fibre functors form a $G$-torsor is not formalised.",
    },
  ],
});
