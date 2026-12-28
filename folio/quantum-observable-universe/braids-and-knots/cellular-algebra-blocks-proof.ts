import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cellular-algebra-blocks",
  title: "Proof: Linkage classes of cells are the blocks of a cellular algebra",
  uses: ["thm:cellular-algebra-blocks"],
  lean: { ref: "qou:MathlibExt.CellularAlgebra.CellularBasis.theorem_2_21" },
});
