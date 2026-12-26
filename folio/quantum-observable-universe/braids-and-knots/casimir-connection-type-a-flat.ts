import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:casimir-connection-type-a-flat",
  title: "The type-A Casimir connection is flat for every number of points",
  lean: { ref: "qou:QOU.BraidsAndKnots.CasimirFlatness.nabla_commute",
    validation: "not_checked",
  },
  uses: ["def:colour-tube-casimir-monodromy"],
  cites: ["toledano-laredo2000", "kohno1987"],
  proofs: ["prf:casimir-connection-type-a-flat"],
  tags: ["casimir-connection", "flat-connection", "configuration-space", "gl-n", "infinitesimal-braid-relations", "ring-first"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a QOU.BraidsAndKnots Lean module with no block (bean qou-bun3, epic qou-qm2d). Module: lean/QOU/BraidsAndKnots/CasimirConnectionFlat.lean, no sorry and no axiom in its import tree (it imports CasimirConnectionFlatness.lean only, besides Mathlib). Item 1 is `CasimirFlatness.nabla_commute`, through the ring lemmas `connection_commute` and `residue_commute` and the holonomy relations `casimirK_commute_A2`, `casimirK_commute_of_disjoint` of CasimirConnectionFlatness.lean. Item 2 is `CasimirFlatness.Conf.nabla_commute_defining`. The Lean docstring records the source as Toledano Laredo, arXiv math/0009181, Theorem 2.2, for the type-A part only; the other simple Lie algebras are not formalised." },
  ],
});
