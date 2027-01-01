import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:crystal-reduction-readings",
  title: "Gröbner–Shirshov reduction steps and the crystal of simple Hecke modules",
  lean: {
    ref: "qou:QOU.BraidKnot.CrystalReduction.crystal_reduction_readings",
    validation: "leanok",
  },
  uses: ["meqou-geometry-and-mass:prop:gs-normal-form-crystal-readings", 
    "meqou-foundations:def:hecke-normal-form",
    "meqou-foundations:prop:hecke-simple-modules-restricted",
    "meqou-foundations:prop:restricted-partitions-crystal",
    "meqou-foundations:prop:basic-module-crystal-base",
  ],
  cites: [
    "ariki2007finite",
    "kashiwara1991",
    "bokut2001",
  ],
  tags: ["crystal-graph", "kashiwara-operator", "grobner-shirshov", "restricted-partition"],
  authorNotes: [
    { kind: "status", date: "2026-12-24", body: "Replaces conj:crystal-graph-realization (owner cards 2026-12-24: \"Bin three, fix the crystal one\", then \"Prove both readings\"; bean qou-szd6). The conjecture asked for a map from normal forms to simple modules under which a reduction step is a raising operator; read along the tower H_n → H_(n−1) it is either the strict reading, which fails, or the loose reading, which holds. The old block is in the Recycle Bin (fsh-guts retired-blocks/knots-particles-confinement/2026-12-24-crystal-graph-realization)." },
    { kind: "note", date: "2026-12-24", body: "Lean: `not_strictReading`, `looseReading` and `exists_low_add` (every partition has a good node to add) in `BraidKnotOctonion/CrystalReductionReadings.lean`, on the Misra–Miwa crystal of partitions (`MathlibExt/MisraMiwa`). The Lean class `QOU.BraidKnot.CrystalGraphRealization`, which other conjectures' Lean still binds as abstract crystal data, does not carry this proposition." },
  ],
});
