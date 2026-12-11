import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "note", date: "2026-12-01", body: "Two routes to the −½ (record: docs/audits/2026-12-01-einstein-half-two-routes.md). Palatini route: derived given N27 (gravity term = Palatini four-form) and N28 (tr(q·R_∫) is that four-form); Lean QOU/Gravity/PalatiniTraceReversal.lean (#10767), QOU/Gravity/PalatiniFrameVariation.lean (#10792). Bianchi route blocked on three premises the corpus does not supply: a definition of T_q (abstract field; docs/audits/2026-12-01-tq-conservation.md, #10783), a trace-moving (outer) symmetry (inner derivations leave c free; #10781 E1, #10783), and a categorical contracted Bianchi identity for R_∫ (conditional only; #10781 E2, QOU/Gravity/EinsteinBianchiHalf.lean). Owner card answers: \"Record (Rec.),Lean the variation,Register identification\"." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `variational_equations` is a definition of a proposition asserting the three equations over an assumed context, not a theorem; their derivation as Euler–Lagrange equations of $\\mathfrak{S}_q$ is not formalised." },
  ],
  label: "prop:variational-equations",
  lean: { ref: "qou:QOU.VariationalEquations.variational_equations",
    validation: "not_checked",
  },
  title: "Variational equations of the categorical action",
  tags: ["variational", "yang-mills", "einstein"],
  uses: ["def:categorical-action", "prop:palatini-trace-reversal"],
  proofs: ["prf:variational-equations"],
});
