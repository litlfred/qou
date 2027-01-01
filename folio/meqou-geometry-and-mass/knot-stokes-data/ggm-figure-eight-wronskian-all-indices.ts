import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ggm-figure-eight-wronskian-all-indices",
  renamedFrom: ["meqou-annexes:prop:ggm-figure-eight-wronskian-all-indices"],
  title:
    "The $4_1$ Wronskian for every integer index: the three-term recurrence, $\\det W_m = 2$, the cocycle $W_m J W_\\ell^{\\mathsf T} = 2P_{m,\\ell}$ with $P_{m,\\ell} \\in \\mathrm{SL}(2, \\mathbb{Z}[T^{\\pm 1}])$, and the symmetry $q \\mapsto q^{-1}$",
  lean: {
    ref: "qou:QCalculus.GGMFigureEight.AllIndices.figure_eight_wronskian_all_indices",
    validation: "not_checked",
  },
  uses: ["prop:figure-eight-stokes-leading"],
  cites: ["garoufalidis-gu-marino2023peacock"],
  proofs: ["prf:ggm-figure-eight-wronskian-all-indices"],
  tags: [
    "figure-eight",
    "wronskian",
    "three-term-recurrence",
    "casoratian",
    "laurent-series",
    "q-series",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QCalculus.GGMFigureEight.AllIndices.figure_eight_wronskian_all_indices. Axioms propext, Classical.choice, Quot.sound at most. Issue #21174." },
    {
      kind: "status",
      date: "2026-12-26",
      body:
        "New block for a QCalculus Lean module with no block (bean qou-3cqv, epic qou-qm2d). " +
        "Module: lean/QCalculus/GGMFigureEightAllIndices.lean (with lean/QCalculus/GGMFigureEightWronskian.lean " +
        "and the helper lean/QCalculus/ThreeTermRecurrence.lean), no sorry and no axiom. " +
        "Part 1 is isSol_G0, isSol_G1, isSol_G0_inv, isSol_G1_inv; part 2 is casoratian and casoratian_inv " +
        "(the value 2 comes from DR_eq_two in the Wronskian module); part 3 is cocycle_SL (the lean.ref) with " +
        "det_P; part 4 is G0_inv, G1_inv, symmetry and symmetry_as_printed_false; part 5 is two_mul_solution. " +
        "The comparison with the power series of prop:figure-eight-stokes-leading is G0_nat and G1_nat_E1; the " +
        "non-negative-index form over Z[q] is QCalculus.GGMFigureEight.W_J_W_transpose_SL.",
    },
  ],
});
