import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:cellular-algebra-simple-modules",
  title: "The simple modules of a cellular algebra over a commutative ring",
  lean: { ref: "qou:MathlibExt.CellularAlgebra.CellularBasis.theorem_2_13",
    validation: "not_checked",
  },
  cites: ["grahamlehrer1996", "mathas1999"],
  proofs: ["prf:cellular-algebra-simple-modules"],
  tags: ["cellular-algebra", "cell-module", "simple-modules", "bilinear-form", "ring-first"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "New block for a MathlibExt Lean module with no block (bean qou-9ckr, epic qou-qm2d). Module: lean/MathlibExt/CellularSimple.lean (base lean/MathlibExt/CellularAlgebra.lean), no sorry and no axiom. Items 1-3 are the three conjuncts of MathlibExt.CellularAlgebra.CellularBasis.theorem_2_13 (simplicity through isCoatom_radMod, item 2 is corollary_2_11, item 3 is exists_equiv_head). The field case in the last sentence is theorem_2_13_field. The structure CellularBasis has no instance in the library yet; prop:murphy-basis uses the separate Cellular.Datum structure, so the Murphy basis is not yet an instance of this theorem in Lean." },
  ],
});
