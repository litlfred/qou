import { proof } from "../../schema/builders";

export default proof({
  label: "prf:skewed-cohomologous",
  title: "Proof of Lemma 2.2.4",
  of: "lem:skewed-cohomologous",
  uses: ["lem:skewed-cohomologous", "rem:hochschild", "prop:skewed-biderivation"],
  cites: ["leitner2005"],
});
