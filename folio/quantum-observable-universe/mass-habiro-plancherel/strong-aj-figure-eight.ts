import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:strong-aj-figure-eight",
  title: "The strong AJ conjecture for the figure-eight knot (Nguyen–Tran)",
  lean: { ref: "qou:QOU.BraidsAndKnots.FigureEightJones.strong_AJ_figure_eight",
    validation: "not_checked",
  },
  uses: ["prop:coloured-jones-q-holonomic"],
  cites: ["nguyen-tran-2021"],
  proofs: ["prf:strong-aj-figure-eight"],
  tags: ["aj-conjecture", "figure-eight-knot", "coloured-jones", "recurrence-ideal", "a-polynomial", "quantum-torus"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a QOU.BraidsAndKnots Lean module with no block (bean qou-bun3, epic qou-qm2d). Modules: lean/QOU/BraidsAndKnots/StrongAJFigureEightTheorem.lean (the lean.ref, with `strong_AJ_jones`, `dvd_eps_of_act_eq_zero`, `independent_jones`, `eq_zero_of_order_two`), FigureEightJones.lean (Habiro's formula, `jones_rec`), FigureEightJonesDegree.lean (`eq_zero_of_mul_jones`), FigureEightReduction.lean (`red`), FigureEightSymmetricOperator.lean (`P`, `inv_P`, `eps_P`, `act_P_jones`) and NguyenTranTorus.lean (`nguyen_tran_lemma_2_1`, `mem_radical`), with MathlibExt/ShiftRecurrence.lean (`independent`) and MathlibExt/LaurentReciprocalQuadratic.lean (`exists_root_test`, `reciprocal_anisotropic`); no sorry and no axiom in the import tree. Base ring: [CommRing k] [IsDomain k] [UniqueFactorizationMonoid k] [IsNoetherianRing k]; the source has k = ℂ. Habiro's formula and the A-polynomial enter as definitions. The Lean docstring cites arXiv:2006.02042, Theorem 1." },
    { kind: "note", date: "2026-12-26", body: "The source quotes the AJ conjecture for the figure-eight knot for the inclusion of the radical into the A-ideal; the Lean proves that inclusion directly, with no character variety and no q-holonomic rank. AJMinimality.lean and AJTorusAnnihilation.lean are earlier routes with no importer in this chain." },
  ],
});
