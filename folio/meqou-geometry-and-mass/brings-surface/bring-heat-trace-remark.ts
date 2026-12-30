import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:bring-discrete-sunset",
  label: "rem:bring-heat-trace",
  title: "Heat trace and spectral zeta of the Bring map graph",
  uses: ["prop:bring-discrete-sunset", "meqou-foundations:def:q-heat-equation"],
  lean: { ref: "qou:QOU.Brings.HeatTrace.kirchhoff_eq_card_mul_zetaOne" },
  tags: ["brings-surface", "graph-laplacian", "heat-kernel"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-03",
      body:
        "Bean `qou-pu8v`, owner card 2026-12-03 (\"Top three together\"), issue #11048. Lean: `QOU/BringsSurface/BringHeatTrace.lean` (`zetaOne_eq`, `kirchhoff_eq_card_mul_zetaOne`), rational arithmetic on top of `graph_spectrum` and `kirchhoff_index`. Graph facts only, as for the discrete sunset: this is the combinatorial Laplacian of the 1-skeleton, not the hyperbolic Laplacian of the surface.",
    },
  ],
});
