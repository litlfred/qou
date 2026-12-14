import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Narrowed (owner standing rule 2026-12-11: partly broken → keep the proved part, the rest → conjecture). The block assumed its own Einstein item as a hypothesis and derived the general Yang–Mills item only formally (∧_q is not defined). The result is now the transport equation and the abelian finite gauge equation, both proved in QOU.VariationalEquations.variational_equations (first-variation expansion, Ampère as Euler–Lagrange equation, transport from the first variation in ψ*). The Einstein and general Yang–Mills items are conj:variational-einstein-yang-mills." },
  ],
  label: "prop:variational-equations",
  lean: { ref: "qou:QOU.VariationalEquations.variational_equations",
    validation: "not_checked",
  },
  title: "Variational equations of the categorical action",
  tags: ["variational", "yang-mills", "einstein"],
  uses: ["def:categorical-action", "prop:positive-definite-dagger"],
  proofs: ["prf:variational-equations"],
});
