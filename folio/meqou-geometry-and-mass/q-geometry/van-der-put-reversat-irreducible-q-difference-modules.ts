import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:van-der-put-reversat-irreducible-q-difference-modules",
  title:
    "Irreducible $q$-difference modules over $K(\\!(z)\\!)$: the modules $\\mathrm{Res}\\,E(c z^{t/n})$ are irreducible with $\\mathrm{End} = K$, and over an algebraically closed field every irreducible module is one of them",
  lean: {
    ref: "qou:QCalculus.VanDerPutReversat.exists_iso",
    validation: "not_checked",
  },
  cites: ["vanderput-reversat2007", "vanderput2006"],
  proofs: ["prf:van-der-put-reversat-irreducible-q-difference-modules"],
  tags: [
    "q-difference-module",
    "irreducible-module",
    "newton-polygon",
    "slope",
    "van-der-put-reversat",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body:
        "New block for a QCalculus Lean module with no block (bean qou-3cqv, epic qou-qm2d). " +
        "Module: lean/QCalculus/VanDerPutReversatClassification.lean and lean/QCalculus/VanDerPutReversatIrreducible.lean " +
        "(helpers lean/QCalculus/VanDerPutReversatSlices.lean, lean/QCalculus/VanDerPutReversatSlopeFamily.lean; " +
        "definitions in lean/QOU/Core/VanDerPutReversatAlgebra.lean), no sorry and no axiom. " +
        "Part 1 is QCalculus.VanDerPutReversat.irreducible, endo_scalar and cyclic; part 2 is exists_iso (the lean.ref), " +
        "via exists_family and iso_of_family; part 3 is dim_of_iso and unique_of_iso. " +
        "exists_iso carries the hypothesis hroot (stated in part 2) explicitly; the remark after the statement explains why it " +
        "follows from the other hypotheses, which is not formalised.",
    },
  ],
});
