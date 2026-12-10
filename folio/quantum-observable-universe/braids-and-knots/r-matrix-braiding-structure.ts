import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:r-matrix-braiding-structure",
  proofs: ["prf:r-matrix-braiding-structure"],
  title: "Yang--Baxter equation and braid operator from the $R$-matrix",
  provedIn: { cite: "kassel1995", locator: "§VIII.2 (Yang–Baxter equation for a universal R-matrix, braid-group action on tensor products); Ch. XVII (universal R-matrix of U_h(sl2))" },
  cites: ["kassel1995"],
  tags: ["r-matrix", "yang-baxter", "quantum-group", "braiding"],
  lean: { ref: "qou:BraidKnotOctonion.r_matrix_braiding_structure",
    validation: "not_checked",
  },
  uses: [
    "def:quantum-su2",
    "def:braid-twist-flip",
  ],
  examples: ["rem:r-matrix-braiding", "rem:skein-crossing-asymmetry"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-24",
      body: "Formalisation audit (`qou-x60n`, `qou-z9ws`): `2026-08-30-context-classes-are-inhabited-by-zero.lean` records that any commutative multiplication satisfies the abstract Yang–Baxter equation (motivating retirement of `RMatrixBraidingContext` in favour of `YangBaxterHolds`).",
      see: "docs/audits/2026-08-30-context-classes-are-inhabited-by-zero.lean",
    },
  ],
});
