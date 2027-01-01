import { definition } from "../../schema/builders";

export default definition({
  label: "def:categorical-laplace",
  defines: ["categorical-laplace"],
  title: "Categorical Laplace transform",
  tags: ["hopf-algebra", "grouplike", "monoidal-functor", "laplace"],
  lean: { ref: "qou:QOU.CategoricalLaplace",
    validation: "not_checked",
  },
  uses: [
    "def:q-exponential",
    "def:categorical-trace",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): \"That $\\mathcal{L}$ is a :refterm[monoidal functor]{#monoidal-functor}, turning $q$-convolution $\\ast_q$ into the pointwise product, is [a conjecture](#conj:categorical-laplace-monoidal).\" (forward link to the conjecture three blocks later.)" },
  ],
});
