import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:wigner-term-range-active-orbitals",
  title: "The range of the Wigner term is set by the active orbitals",
  lean: { ref: "qou:QOU.Nuclear.WignerRangeFromPairStrength.wigner_range_every_item" },
  proofs: ["prf:wigner-term-range-active-orbitals"],
  uses: [],
  cites: ["satula1997"],
  tags: ["wigner", "pairing", "isobaric"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.Nuclear.WignerRangeFromPairStrength.wigner_range_every_item (QOU/Nuclear/WignerRangeEveryItem.lean); before, it named localized_iff_deep_strength_zero only. Axioms propext, Classical.choice, Quot.sound at most. Issue #21321." },
    { kind: "status", date: "2026-12-26", body: "(Superseded 2026-12-28.) KG backfill (bean qou-v1a8, level-filling cluster). Lean, sorry-free: `WignerRangeFromPairStrength.pairEnergy_step` (a), `localized_iff_deep_strength_zero` (b), `fixed_strength_not_localized` (c), `antitone_step` (d). For r > m the text has no z and no i in (b), so both sides are vacuously true; in Lean the truncated m - r = 0 leaves only z = 0 and no i, and both sides are again true." },
  ],
});
