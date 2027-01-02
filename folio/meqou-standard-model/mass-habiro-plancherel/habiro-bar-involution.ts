import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:habiro-bar-involution",
  title: "The bar involution $q \\mapsto q^{-1}$ of the Habiro completion",
  lean: { ref: "qou:QCalculus.HabiroSeries.habiro_bar_involution",
    validation: "not_checked",
  },
  uses: ["prop:habiro-cyclotomic-series", "meqou-geometry-and-mass:def:habiro-ring"],
  cites: ["habiro2004cyclotomic", "lovejoy-osburn"],
  proofs: ["prf:habiro-bar-involution"],
  tags: ["habiro-ring", "cyclotomic-completion", "bar-involution", "cyclotomic-expansion", "amphichirality", "ring-generic"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-crqg. lean.ref now names one theorem that states every item, in lean/QCalculus/HabiroStatements.lean; no sorry, standard axioms only." },
    { kind: "status", date: "2026-12-26", body: "New block for a QCalculus Lean module with no block (bean qou-3cqv, epic qou-qm2d). Module: lean/QCalculus/HabiroBarInvolution.lean, no sorry and no axiom. Over [CommRing R]. The map is the def bar (a RingHom), built levelwise from barLevel with aeval_qInvPoly_qPoch and bond_barLevel. Part 1 is bar_q, bar_qInv and bar_bar (the lean.ref). The identity of part 2 is poch_of_mul_eq_one (in lean/QCalculus/HabiroDoubleTwist.lean, as poch_qInv for q). Part 2 is bar_series. Part 3 is bar_figureEight and bar_trefoil." },
  ],
});
