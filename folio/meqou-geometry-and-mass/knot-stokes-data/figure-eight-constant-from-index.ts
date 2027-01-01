import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:figure-eight-constant-from-index",
  renamedFrom: ["meqou-annexes:prop:figure-eight-constant-from-index"],
  title: "The figure-eight Stokes constant 3 from two index coefficients",
  lean: { ref: "qou:QOU.QBeta.FourOneIndex.figure_eight_constant_from_index" },
  proofs: ["prf:figure-eight-constant-from-index"],
  uses: ["prop:tetrahedron-index-degree", "prop:figure-eight-stokes-leading"],
  cites: ["garoufalidis-gu-marino2023peacock", "dimofte-gaiotto-gukov2013"],
  tags: ["tetrahedron-index", "stokes", "figure-eight"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.QBeta.FourOneIndex.figure_eight_constant_from_index. Axioms propext, Classical.choice, Quot.sound at most. Issue #21162." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, tetrahedron-index cluster). Lean, sorry-free: `TetIndexTriality.fourone_N11_support_proved`, `TetIndexDegree.fourone_i00` (part a), `fourone_N12_support_proved`, `TetIndexDegree.fourone_i1` (b), `stokes41_three_unconditional` (c: the combination 2·1 − (−1) = 3 of the two products; that the full sums have these coefficients follows from the support theorems of a and b), `StokesIndexCount41.stokes11_eq_index`, `stokes12_eq` (d). `gaugeL_spec` and `gaugeR_spec` check that these two matrices solve the equations of the source. The value 1 + x + 1/x is `stokes12_qzero_count`, multiplied by x." },
  ],
});
