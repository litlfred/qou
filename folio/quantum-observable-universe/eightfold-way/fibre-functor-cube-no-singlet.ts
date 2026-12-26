import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fibre-functor-cube-no-singlet",
  title: "No fibre functor of one fibre gives the baryon singlet",
  lean: {
    ref: "qou:QOU.Eightfold.FibreFunctorDimension.no_one_dimensional_summand_of_cube",
  },
  uses: ["prop:sym2-gate-three-dim-object"],
  cites: ["bichon2003"],
  tags: ["eightfold-way", "baryon", "fibre-functor", "exclusion"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb group 9). Covers FibreFunctorDimensionNotCategorical (namespace QOU.Eightfold.FibreFunctorDimension). Sorry-free; integer combinatorics." },
  ],
});
