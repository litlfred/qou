import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:skewed-cohomologous",
  title: "Lemma 2.2.4",
  proofs: ["prf:skewed-cohomologous"],
  tags: ["hochschild-cohomology", "kks-bracket"],
  uses: ["prop:skewed-biderivation", "rem:hochschild"],
  cites: ["leitner2005"],
});
