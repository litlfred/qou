import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-laplace-exists",
  title: "Existence of the categorical Laplace transform",
  lean: { ref: "qou:QOU.CategoricalLaplaceExists.categorical_laplace_exists",
    validation: "not_checked",
  },
  uses: ["prop:q-exponential-exists"],
  proofs: ["prf:categorical-laplace-exists"],
  tags: ["existence", "laplace", "monoidal-functor"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): link on \"$q$-exponential\" to [$q$-exponential](#prop:q-exponential-exists), a later section; the series is written out in the same sentence." },
  ],
});
