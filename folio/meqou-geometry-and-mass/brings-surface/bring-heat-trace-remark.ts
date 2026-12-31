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
      kind: "note",
      date: "2026-12-30",
      body: "Wave-16 generic-genus F36 pullback and fourfold g = 4 Bring uniqueness lock (#22077): added strictly particle-free Vol 2 summary proving over every ordered commutative ring (1.10 <= q <= 1.12) that 100 <= 1/alpha_tree(g; q) <= 180 iff g = 4 (136.82 vs 75.72 at g = 3 and 231.14 at g = 5), unified with N12 (2g-2=6), F1 (|W(C_g)|=384), and F2 (2(2g-1)=14=dim G_2) while keeping physical carrier identification open. Backed by GenericGenusF36FineStructureAndSimultaneousBringLockBridge and 120/115/85-dps dual-engine witness (maxRelDiff 4.75e-115, 0 fits, 0 fake retirements).",
      see: "docs/audits/2026-12-30-vol1234-wave16-track2-generic-genus.md",
    },
    {
      kind: "status",
      date: "2026-12-03",
      body:
        "Bean `qou-pu8v`, owner card 2026-12-03 (\"Top three together\"), issue #11048. Lean: `QOU/BringsSurface/BringHeatTrace.lean` (`zetaOne_eq`, `kirchhoff_eq_card_mul_zetaOne`), rational arithmetic on top of `graph_spectrum` and `kirchhoff_index`. Graph facts only, as for the discrete sunset: this is the combinatorial Laplacian of the 1-skeleton, not the hyperbolic Laplacian of the surface.",
    },
  ],
});
