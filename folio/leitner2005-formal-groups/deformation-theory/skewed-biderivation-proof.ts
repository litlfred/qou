import { proof } from "../../schema/builders";

export default proof({
  label: "prf:skewed-biderivation",
  title: "Proof of Proposition 2.2.3",
  of: "prop:skewed-biderivation",
  uses: ["prop:skewed-biderivation"],
  cites: ["leitner2005"],
});
