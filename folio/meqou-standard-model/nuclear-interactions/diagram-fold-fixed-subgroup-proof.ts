import { proof } from "../../schema/builders";

export default proof({
  label: "prf:diagram-fold-fixed-subgroup",
  title: "Proof that the subgroup fixed by a diagram involution is a Coxeter group",
  uses: ["prop:diagram-fold-fixed-subgroup"],
});
