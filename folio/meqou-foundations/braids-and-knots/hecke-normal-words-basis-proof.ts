import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-normal-words-basis",
  title: "Proof of the basis of normal words",
  uses: ["lem:hecke-normal-words-basis", "prop:hecke-standard-basis"],
});
