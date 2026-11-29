import { proof } from "../../schema/builders";

export default proof({
  label: "prf:weak-deformation-family",
  title: "Proof of Proposition 6.2.9",
  of: "prop:weak-deformation-family",
  uses: ["prop:weak-deformation-family", "prop:ug-first-order"],
  cites: ["leitner2005"],
});
