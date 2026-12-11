import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ug-first-order",
  title: "Proof of Proposition 3.2.3",
  of: "prop:ug-first-order",
  uses: ["prop:ug-first-order", "prop:skewed-biderivation"],
  cites: ["leitner2005"],
});
