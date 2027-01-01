import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:nonarchimedean-reeb-squeeze",
  renamedFrom: ["lem:surreal-squeeze"],
  title: "Non-archimedean squeeze inequality for a positive infinitesimal",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.surreal_squeeze_nonarchimedean", validation: "leanok" },
  proofs: ["prf:nonarchimedean-reeb-squeeze"],
  uses: ["meqou-foundations:def:reeb-epsilon"],
  tags: ["surreal", "ordered-ring", "infinitesimal", "squeeze"],
});
