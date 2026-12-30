import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:habiro-cyclotomic-series",
  title: "Cyclotomic series in the Habiro completion and their values at roots of cyclotomic polynomials",
  lean: { ref: "qou:QCalculus.HabiroSeries.habiro_cyclotomic_series",
    validation: "not_checked",
  },
  uses: ["meqou-geometry-and-mass:def:habiro-ring"],
  cites: ["habiro2004cyclotomic", "habiro2000", "kashaev1997", "zagier2001strange"],
  proofs: ["prf:habiro-cyclotomic-series"],
  tags: ["habiro-ring", "cyclotomic-completion", "cyclotomic-expansion", "root-of-unity", "kashaev-invariant", "ring-generic"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-olta. lean.ref now names one theorem that states every item, in lean/QCalculus/HabiroCyclotomicStatements.lean; no sorry, standard axioms only." },
    { kind: "status", date: "2026-12-26", body: "New block for a QCalculus Lean module with no block (bean qou-3cqv, epic qou-qm2d). Module: lean/QCalculus/HabiroCyclotomicSeries.lean, no sorry and no axiom. The ring is the subring Habiro R of compatible threads, over [CommRing R]; S is any commutative R-algebra. Part 1 is isUnit_q (inverse qInv, q_mul_qInv). Part 2 is the def series with series_apply (level N is seriesLevel) and series_apply_eq_trunc. Part 3 is the def evalRoot (a RingHom) with evalRoot_ofPoly, evalRoot_q, evalRoot_series (the lean.ref) and evalRoot_series_eq_sum_of_le. Part 4 is evalRoot_trefoil, evalRoot_figureEight, evalRoot_qInv_eq_pow_pred and evalRoot_figureEight_pow_pred. That figureEight is the coloured Jones or Kashaev invariant of the figure-eight knot is not formalised; the Lean file says so." },
  ],
});
