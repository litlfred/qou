import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-laplace-exists",
  title: "Existence of the categorical Laplace transform",
  lean: { ref: "qou:QOU.CategoricalLaplace.exists",
    validation: "not_checked",
  },
  uses: ["prop:q-exponential-exists"],
  proofs: ["prf:categorical-laplace-exists"],
  tags: ["existence", "laplace", "monoidal-functor"],
  authorNotes: [
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "The Lean declaration CategoricalLaplace.exists exhibits the identity map as an instance of the structure; a monoidal functor $(\\mathrm{End}_{\\mathbf{C}}(A), \\ast_q) \\to (\\mathrm{End}_{\\mathbf{C}}(A), \\cdot)$ is not formalised.",
    },
  ],
});
