import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hyperbolic-volume-not-linear",
  title: "Proof that the hyperbolic volume of closures is not linear on the Hecke algebra",
  uses: ["lem:hyperbolic-volume-not-linear"],
  cites: ["martelli2016", "thurston1978"],
});
