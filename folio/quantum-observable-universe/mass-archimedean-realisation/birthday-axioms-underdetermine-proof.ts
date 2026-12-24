import { proof } from "../../schema/builders";

export default proof({
  label: "prf:birthday-axioms-underdetermine",
  title: "Proof that a two-valued function satisfies the six birthday axioms",
  uses: ["thm:birthday-axioms-underdetermine"],
  cites: ["conway1976"],
});
