import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:number-order-borel-rank",
  renamedFrom: ["thm:borel-rank-theorem"],
  title: "Borel's rational $K$-theory rank theorem for orders in number fields and their fraction fields",
  lean: { ref: "qou:KTheory.borel_rank_theorem", validation: "not_checked" },
  proofs: ["prf:number-order-borel-rank"],
  uses: [],
  cites: ["borel1974"],
  tags: ["borel-theorem", "k-theory", "arithmetic-groups", "number-fields"],
});
