import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:balanced-writhe-neutral-state-low-strands",
  lean: {
    ref: "qou:QOU.BraidKnotOctonion.NeutralBraidStates.balanced_writhe_neutral_every_item",
    validation: "leanok",
  },
  title:
    "No balanced-writhe neutral state on two or three strands",
  uses: [
    "meqou-foundations:prop:hecke-braid-three-faithful",
  ],
  cites: [
    "birman1974",
  ],
  proofs: ["prf:balanced-writhe-neutral-state-low-strands"],
  tags: [
    "appendix",
    "standard-model",
    "hecke-kernel",
    "pure-braid",
    "burau",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.BraidKnotOctonion.NeutralBraidStates.balanced_writhe_neutral_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21262." },
    { kind: "caveat", date: "2026-12-29", body: "The row-36 reading and its two conjecture edges (conj:physics-sm-completeness-against-qou, meqou-foundations:conj:groupoid-hecke-realization) moved out of the statement into a following paragraph marked as a conjectural reading; the Lean `balanced_writhe_neutral_state_package` uses neither. Generator indices now match the Lean: $T_0, \\dots, T_{n-2}$, so item 3's $(\\sigma_0\\sigma_1^{-1})^3$ is in range (RT-3 rank 3, owner card 2026-12-29; bean qou-da6d)." },
    { kind: "status", date: "2026-12-27", body: "The statement for every three-strand braid is no longer cited: it is meqou-foundations:prop:hecke-braid-three-faithful (heckeBraidThree_injective, HeckeTemperleyLieb/GaugeHeckeBraidThreeFaithful.lean)." },
    {
      kind: "status",
      date: "2026-12-14",
      body:
        "Owner card 2026-12-14 (thread \"Settle SM row 36\"): restate row 36 as the Hecke kernel and prove the two- and three-strand cases. Proved over `[CommRing R]` (no `sorry`, no custom axioms, no `Matrix`, no fractions) in `QOU/StandardModel/BalancedWritheNeutralState.lean`: `wordChar_eq_zpow`, `writhe_eq_zero_of_char_eq_one`, `trivial_char_hecke_quadratic`, `two_strand_kernel_trivial`, `burau_braid`, `burau_quadratic₀`, `burau_quadratic₁`, `hecke_rescale`, `vertex_cube_entry`, `vertex_cube_ne_one`, bundled as `balanced_writhe_neutral_state_package`. The proposition is narrowed to what the Lean proves (writhe forced, two strands, the N26 class V^3); the statement for every three-strand braid cites Burau faithfulness on B_3 (magnus-peluso1969) in conj:physics-sm-completeness-against-qou. Preregistered probe and results: /mnt/project-files/sm-row36-2026-12-14/ (PREREG.md, FINDINGS.md), copied to docs/audits/2026-12-14-sm-row-36-hecke-kernel.md.",
    },
  ],
});
