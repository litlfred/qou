import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:macdowell-mansouri-decomposition",
  title: "The quadratic curvature density of the shifted curvature splits into an Euler term, a Palatini term and twenty-four times the coframe determinant",
  lean: { ref: "qou:QOU.StandardModel.HadronBondMassTowerAndDiracSquareBridges.macdowell_mansouri_quadratic_palatini_and_cartan_solder_equivalence" },
  uses: ["prop:palatini-trace-reversal"],
  tags: ["gravity", "macdowell-mansouri", "palatini", "curvature-forms"],
  proofs: ["prf:macdowell-mansouri-decomposition"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r, F-M bridge bundles mined by owner tap). Covers HadronBondMassTowerAndDiracSquareBridges (only the statement cited; the module's other readings are not part of this block). Any commutative ring, no further hypothesis. The determinant is defined by the Laplace expansion along rows 01 and 23. Sorry-free, no measured value." },
  ],
});
