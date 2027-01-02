import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fivetwo-constants-from-index",
  renamedFrom: ["meqou-annexes:prop:fivetwo-constants-from-index"],
  title: "The $5_2$ Stokes constants 4 and 3 from the tetrahedron index",
  lean: { ref: "qou:QOU.QBeta.FiveTwoIndex.constants_every_item" },
  proofs: ["prf:fivetwo-constants-from-index"],
  uses: ["prop:tetrahedron-index-degree", "prop:fivetwo-stokes-unimodular"],
  cites: ["garoufalidis-gu-marino2023peacock", "garoufalidis-hodgson-rubinstein-segerman2015"],
  tags: ["tetrahedron-index", "stokes", "five-two"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.QBeta.FiveTwoIndex.constants_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21251." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, tetrahedron-index cluster). Lean, sorry-free: `FiveTwoIndex.idx_eq`, `rot_eq_idx`, `rot_low` (part a), with `FiveTwoDegree0/1/2` for the 27 cones, `stokes52_12_from_index`, `stokes52_31_from_index`, `stokes52_matches_S0px52` (b). `R12_at1` to `L33_at1` identify the six functions with entries of `StokesIndexCount52.gaugeL` and `gaugeR` at x = 1; `gaugeL_spec` and `gaugeR_spec` check that those matrices solve the equations of the source. The values are evaluated in the Lean kernel; the expansions of N in the proof are not separate theorems. The middle factor is E·N·E⁻¹ with E = diag((−q^k x²)^k); that this is the block bilinear of the source was only checked numerically (probe qbeta_g3_stokes_from_3d_index_52), see the docstring of `StokesIndexCount52`." },
  ],
});
