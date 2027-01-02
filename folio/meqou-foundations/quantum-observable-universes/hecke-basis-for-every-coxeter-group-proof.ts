import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-basis-for-every-coxeter-group",
  of: "prop:hecke-basis-for-every-coxeter-group",
  title: "Proof: The standard basis of the Hecke algebra of every Coxeter group",
  uses: ["prop:hecke-basis-for-every-coxeter-group", "prop:coxeter-strong-exchange"],
  cites: ["matsumoto1964"],
  lean: { ref: "qou:QOU.IwahoriHecke.Generic.linearIndependent_Tw" },
});
