import { proposition } from "../../schema/builders";

/**
 * The square of the Hodge Dirac operator d + δ without flatness: Hodge Laplacian plus
 * curvature blocks. Owner card 2026-12-15 (step C), bean qou-ktne.
 */
export default proposition({
  label: "prop:curved-hodge-dirac-square",
  title: "The square of a curved Hodge Dirac operator",
  lean: {
    ref: "qou:MathlibExt.OddDirac.curved_hodge_dirac_square",
    validation: "not_checked",
  },
  uses: ["meqou-foundations:thm:odd-dirac-square-laplacian", "meqou-foundations:def:odd-dirac-operator", "meqou-foundations:prop:cellular-dirac-bridge"],
  cites: ["eckmann1944", "lichnerowicz1963"],
  tags: ["dirac", "curvature", "weitzenbock", "lichnerowicz", "hodge", "twist"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: MathlibExt.OddDirac.curved_hodge_dirac_square. Axioms propext, Classical.choice, Quot.sound at most. Issue #21117." },
    { kind: "status", date: "2026-12-15", body: "Lean `MathlibExt.CategoryTheory.OddDiracCurvature` (sorry-free, generic preadditive category): `hodgePlus_comp_hodgeMinus_curved`, `oddDirac_hodge_sq_curved`, `curvature_of_sq`, `cocurvature_of_sq`, `sq_diagonal_iff_flat`. Drops the flatness hypotheses of `MathlibExt.OddDirac.oddDirac_hodge_sq`." },
  ],
});
