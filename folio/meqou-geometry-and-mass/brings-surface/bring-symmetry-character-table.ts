import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-foundations:def:brings-surface",
  label: "rem:bring-symmetry-character-table",
  title: "The full symmetry group of Bring's surface and its character table",
  lean: { ref: "qou:QOU.BringsSurface.SymmetryGroup.bring_symmetry_every_item" },
  uses: ["meqou-foundations:def:brings-surface", "prop:bring-discrete-sunset"],
  cites: ["cook2021"],
  tags: ["brings-surface", "representation-theory", "spectral-geometry"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.BringsSurface.SymmetryGroup.bring_symmetry_every_item (BraidKnotOctonion/BringSymmetryEveryItem.lean); before, it named char_table_row_orthogonality only. The order of the presented group was cited from a coset enumeration and is now proved by hand (QOU.BringsSurface.SymmetryGroup.presentedEquiv). The rows of the table were a list of integers and are now proved to be the characters of fourteen representations, given by integer tables, and these are all the irreducible representations over every field in which 240 is not zero. The numerical multiplicities of the hyperbolic Laplacian are compared, not proved. Axioms propext, Classical.choice, Quot.sound at most. Issue #21366." },
    {
      kind: "status",
      date: "2026-12-07",
      body:
        "(Superseded 2026-12-28.) Source deep-ingested: Cook, arXiv:2108.11825, Appendix E (`library/210811825v1/ocr/appendix-e-bring.json`, page snapshots 144 to 150). Lean, standard axioms only, in `QOU/BringsSurface/BringSymmetryCharacterTable.lean`: `relations_hold`, `card_G`, `perm_closure_r_s`, `char_table_row_orthogonality`, `irrep_dims`. Not proved in Lean: that the presented group has order exactly 240 (GAP coset enumeration, cited). Cook's multiplicities are numerical (FreeFEM) and are compared, not proved. PR #12788.",
    },
  ],
});
