import { proof } from "../../schema/builders";

export default proof({
  label: "prf:electrical-cells-disjoint",
  title: "Proof: the cells of the electrical group are disjoint",
  uses: ["prop:electrical-cells-disjoint"],
  lean: { ref: "qou:MathlibExt.Electrical.Cells.eq_of_evalWord_eq" },
});
