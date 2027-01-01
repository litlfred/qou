import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:habiro-ohtsuki-expansion",
  title: "Expansion of the Habiro completion at $q = 1 + h$",
  lean: { ref: "qou:QCalculus.HabiroSeries.habiro_ohtsuki_expansion",
    validation: "not_checked",
  },
  uses: ["prop:habiro-cyclotomic-series", "meqou-geometry-and-mass:def:habiro-ring"],
  cites: ["habiro2004cyclotomic"],
  proofs: ["prf:habiro-ohtsuki-expansion"],
  tags: ["habiro-ring", "cyclotomic-completion", "h-adic-completion", "ohtsuki-series", "cyclotomic-expansion", "ring-generic"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-crqg. lean.ref now names one theorem that states every item, in lean/QCalculus/HabiroStatements.lean; no sorry, standard axioms only." },
    { kind: "status", date: "2026-12-26", body: "New block for a QCalculus Lean module with no block (bean qou-3cqv, epic qou-qm2d). Module: lean/QCalculus/HabiroOhtsukiExpansion.lean, no sorry and no axiom. Over [CommRing R]. The target is the subring Ohtsuki R of compatible threads of R[X]/(X^N). Part 1 is x_pow_dvd_qPoch_comp and the def ohtsuki (a RingHom, from levelShift), with ohtsuki_ofPoly and ohtsuki_q. Part 2 is ohtsuki_series_apply (the lean.ref; also ohtsukiLevel_series). Part 3 is ohtsuki_trefoil_two, ohtsuki_qInv_two and ohtsuki_figureEight_two. The identification of the target with R[[h]] is stated in the Lean docstring only and is not formalised; the block does not use it." },
  ],
});
