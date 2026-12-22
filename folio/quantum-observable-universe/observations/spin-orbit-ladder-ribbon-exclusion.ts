import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:spin-orbit-ladder-ribbon-exclusion",
  title: "The spin-orbit magic ladder, and why one ribbon twist cannot produce it",
  lean: {
    ref: "qou:QOU.MassTheory.SpinOrbitLadder.ribbon_inversion_iff",
    validation: "leanok",
  },
  uses: [],
  cites: ["mayer1955"],
  tags: ["magic-numbers", "shell-closure", "spin-orbit", "ribbon-twist"],
  proofs: ["prf:spin-orbit-ladder-ribbon-exclusion"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-20",
      body: "Added on the owner card of 2026-12-20 \"What should the next magic-numbers step be?\", option \"Both, write-up first\". Lean: `three_mul_hoClosure`, `magic_ladder`, `f_split_iff`, `ribbon_inversion_iff` in `QOU/MassTheory/SpinOrbitLadder.lean`, sorry-free. The exact gap scan along the ribbon line and the ordering polygon are computations, recorded in `docs/audits/2026-12-20-magic-numbers-exact-region.md` and the witness `computations/probes/magic_polygon/magic-polygon.witness.json`.",
    },
  ],
});
