import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cohomologous",
  title: "Proof of Proposition 2.2.5",
  of: "prop:cohomologous",
  uses: ["prop:cohomologous", "lem:skewed-cohomologous", "def:deformation"],
  cites: ["leitner2005"],
});
