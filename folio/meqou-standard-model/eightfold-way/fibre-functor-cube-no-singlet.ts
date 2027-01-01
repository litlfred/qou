import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fibre-functor-cube-no-singlet",
  title: "No fibre functor of one fibre gives the baryon singlet",
  lean: {
    ref: "qou:QOU.HeckeTemperleyLieb.FormFibre.fibre_functor_cube_no_singlet",
  },
  uses: ["meqou-foundations:prop:fibre-functors-from-forms"],
  tags: ["eightfold-way", "baryon", "fibre-functor", "exclusion"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.HeckeTemperleyLieb.FormFibre.fibre_functor_cube_no_singlet. Axioms propext, Classical.choice, Quot.sound at most. Issue #21160." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb group 9). Covers FibreFunctorDimensionNotCategorical (namespace QOU.Eightfold.FibreFunctorDimension). Sorry-free; integer combinatorics." },
    { kind: "status", date: "2026-12-27", body: "Proved without cited inputs, over any nonzero commutative ring and with no condition on the loop value (bean qou-ffrm). Before, the fusion rules and their preservation by the functor were hypotheses taken from the literature. Lean: item 1 is rank_summand, item 2 is no_summand_of_rank_one (HeckeTemperleyLieb/FormFibre/CubeSummand.lean); the linear algebra is CubeRank.lean and CubeData.lean. The ranks n^3 - 2n, n and n under the fusion rules are dimSeq_three, dims_cube_at_three and cube_total in QOU/EightfoldWay/FibreFunctorDimensionNotCategorical.lean." },
  ],
});
