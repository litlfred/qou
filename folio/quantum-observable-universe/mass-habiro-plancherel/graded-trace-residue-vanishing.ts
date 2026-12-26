import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:graded-trace-residue-vanishing",
  title: "The residue spectral sum stops at the confinement level",
  lean: {
    ref: "qou:QOU.HeckeTL.BlockEnergyLevel.map_gradedTrace_eq_zero",
    validation: "leanok",
  },
  uses: [
    "prop:graded-trace-block-sum",
    "conj:gs-residue-at-root-existence",
  ],
  tags: ["gs-filtration", "spectral-sequence", "finiteness", "confinement-level", "habiro-evaluation"],
  authorNotes: [
    { kind: "status", date: "2026-12-24", body: "Replaces conj:gs-spectral-sum-finite (owner card 2026-12-24 01:31Z, \"Restate on block energies\", then \"Go ahead, merge on pass\"; bean qou-31mb). Above the confinement level the graded trace is 0 as an element of the coefficient ring, so any additive residue, Habiro evaluation included, vanishes there. The old block is in the Recycle Bin (fsh-guts retired-blocks/mass-habiro-plancherel/2026-12-24-gs-trace-conjectures)." },
    { kind: "note", date: "2026-12-24", body: "Lean: `map_gradedTrace_eq_zero` in `HeckeTemperleyLieb/BlockEnergyLevel.lean`, for any additive map out of any commutative ring." },
  ],
});
