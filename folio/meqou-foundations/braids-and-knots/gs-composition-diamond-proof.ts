import { proof } from "../../schema/builders";

export default proof({
  label: "prf:gs-composition-diamond",
  title: "Proof of the five descriptions of a Gröbner--Shirshov basis",
  uses: ["prop:gs-composition-diamond", "prop:gs-normal-form-basis"],
});
