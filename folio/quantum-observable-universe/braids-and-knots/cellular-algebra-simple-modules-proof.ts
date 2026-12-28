import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cellular-algebra-simple-modules",
  title: "Proof: The simple modules of a cellular algebra over a commutative ring",
  uses: ["thm:cellular-algebra-simple-modules"],
  lean: { ref: "qou:MathlibExt.CellularAlgebra.CellularBasis.theorem_2_13" },
});
