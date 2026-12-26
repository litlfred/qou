import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-groebner-shirshov-basis",
  title: "Proof of the Gröbner--Shirshov basis of the Hecke algebra",
  uses: ["prop:hecke-groebner-shirshov-basis", "prop:gs-composition-diamond", "prop:shell-closure-normal-form"],
});
