import { proof } from "../../schema/builders";

export default proof({
  label: "prf:skewed-cohomologous",
  sketch: true,
  title: "Proof of Lemma 2.2.4",
  of: "lem:skewed-cohomologous",
  uses: ["lem:skewed-cohomologous"],
  cites: ["leitner2005"],
});
