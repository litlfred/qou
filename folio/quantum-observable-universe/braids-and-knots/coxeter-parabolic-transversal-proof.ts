import { proof } from "../../schema/builders";

export default proof({
  label: "prf:coxeter-parabolic-transversal",
  of: "prop:coxeter-parabolic-transversal",
  title: "Proof of the parabolic transversal",
  uses: ["prop:coxeter-parabolic-transversal", "prop:coxeter-strong-exchange", "prop:coxeter-geometric-representation"],
  cites: ["humphreys1990", "bjornerbrenti2005"],
  lean: { ref: "qou:QOU.Machinery.CoxeterParabolicPair.coxeter_parabolic_every_item" },
});
