import { proof } from "../../schema/builders";

export default proof({
  label: "prf:coxeter-parabolic-transversal",
  of: "prop:coxeter-parabolic-transversal",
  title: "Proof of the dihedral parabolic transversal",
  uses: ["prop:coxeter-parabolic-transversal", "prop:coxeter-strong-exchange"],
  cites: ["humphreys1990", "bjornerbrenti2005"],
  lean: { ref: "qou:QOU.Machinery.CoxeterParabolic.braid_at_pair" },
});
