import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-standard-basis",
  title: "Proof of the standard basis theorem",
  of: "prop:hecke-standard-basis",
  uses: ["prop:hecke-standard-basis"],
});
