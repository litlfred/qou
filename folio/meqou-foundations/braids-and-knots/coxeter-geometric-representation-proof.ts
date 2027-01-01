import { proof } from "../../schema/builders";

export default proof({
  label: "prf:coxeter-geometric-representation",
  of: "prop:coxeter-geometric-representation",
  title: "Proof of the geometric representation and simple-reflection distinctness",
  uses: ["prop:coxeter-geometric-representation"],
  lean: { ref: "qou:QOU.Machinery.CoxeterParabolic.coxeter_geometric_representation" },
});
