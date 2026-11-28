import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cohomologous",
  title: "Proposition 2.2.5",
  tags: ["integration", "kks-bracket"],
  uses: ["lem:skewed-cohomologous", "def:deformation"],
  cites: ["leitner2005"],
});
