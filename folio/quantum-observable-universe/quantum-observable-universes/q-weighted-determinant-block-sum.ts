import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-weighted-determinant-block-sum",
  title: "The inversion-weighted determinant of a block sum of a three-by-three and a two-by-two matrix is the product of the two",
  lean: { ref: "qou:QOU.StandardModel.N32N34RibbonDualityAndSUq5UnimodularityAttack.n34_qdet_block_sum_factorization" },
  uses: ["prop:quantum-volume-form"],
  tags: ["q-determinant", "block-matrix", "inversions"],
  proofs: ["prf:q-weighted-determinant-block-sum"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r, F-M bridge bundles mined by owner tap). Covers N32N34RibbonDualityAndSUq5UnimodularityAttack (only the statement cited; the module's other readings are not part of this block). Commutative ring; the parameter is arbitrary and the maps need only be additive. Sorry-free, no measured value." },
  ],
});
