import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-foundations:def:brings-surface",
  label: "rem:bring-symmetry-character-table",
  title: "The full symmetry group of Bring's surface and its character table",
  lean: { ref: "qou:QOU.BringsSurface.SymmetryGroup.char_table_row_orthogonality" },
  uses: ["meqou-foundations:def:brings-surface", "prop:bring-discrete-sunset"],
  cites: ["cook2021"],
  tags: ["brings-surface", "representation-theory", "spectral-geometry"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body:
        "Source deep-ingested: Cook, arXiv:2108.11825, Appendix E (`library/210811825v1/ocr/appendix-e-bring.json`, page snapshots 144 to 150). Lean, standard axioms only, in `QOU/BringsSurface/BringSymmetryCharacterTable.lean`: `relations_hold`, `card_G`, `perm_closure_r_s`, `char_table_row_orthogonality`, `irrep_dims`. Not proved in Lean: that the presented group has order exactly 240 (GAP coset enumeration, cited). Cook's multiplicities are numerical (FreeFEM) and are compared, not proved. PR #12788.",
    },
  ],
});
