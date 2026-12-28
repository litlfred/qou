import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:cellular-algebra-blocks",
  title: "Linkage classes of cells are the blocks of a cellular algebra",
  lean: { ref: "qou:MathlibExt.CellularAlgebra.CellularBasis.theorem_2_21",
    validation: "not_checked",
  },
  uses: ["thm:cellular-algebra-simple-modules"],
  cites: ["grahamlehrer1996", "mathas1999"],
  proofs: ["prf:cellular-algebra-blocks"],
  tags: ["cellular-algebra", "cell-module", "blocks", "central-idempotent", "ring-first"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "New block for a MathlibExt Lean module with no block (bean qou-9ckr, epic qou-qm2d). Module: lean/MathlibExt/CellularBlocks.lean (base lean/MathlibExt/CellularSimple.lean, CellularAlgebra.lean), no sorry and no axiom. The equivalence is MathlibExt.CellularAlgebra.CellularBasis.theorem_2_21; the central idempotent of a union of linkage classes, over any commutative ring, is exists_central (through exists_separating, exists_rightActs, isNilpotent_of_smul_eq_zero); the centre acting by scalars is exists_scalar; uniqueness of a central idempotent from its action on cell modules is eq_of_rightActs. The thm:cellular-algebra-simple-modules edge is for the shared setting (cell modules and form); the Lean of 2.21 imports CellularSimple but does not use theorem_2_13." },
  ],
});
