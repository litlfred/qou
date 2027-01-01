import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tetrahedron-index-block-product",
  renamedFrom: ["meqou-annexes:prf:tetrahedron-index-block-product"],
  of: "prop:tetrahedron-index-block-product",
  title: "Proof: The tetrahedron index is the product of two infinite products",
  uses: ["prop:tetrahedron-index-block-product"],
  lean: { ref: "qou:QOU.QBeta.TetBlockFactorisation.tetrahedron_index_block_product" },
});
