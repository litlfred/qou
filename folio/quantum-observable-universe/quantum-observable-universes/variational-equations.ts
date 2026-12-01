import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `variational_equations` is a definition of a proposition asserting the three equations over an assumed context, not a theorem; their derivation as Euler–Lagrange equations of $\\mathfrak{S}_q$ is not formalised." },
  ],
  label: "prop:variational-equations",
  lean: { ref: "qou:QOU.Core.variational_equations",
    validation: "not_checked",
  },
  title: "Variational equations of the categorical action",
  tags: ["variational", "yang-mills", "einstein"],
  uses: ["def:categorical-action", "prop:palatini-trace-reversal"],
  proofs: ["prf:variational-equations"],
});
