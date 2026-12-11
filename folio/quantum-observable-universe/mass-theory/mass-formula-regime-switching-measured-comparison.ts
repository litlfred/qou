import { remark } from "../../schema/builders";

export default remark({
  label: "rem:mass-formula-regime-switching-measured-comparison",
  interprets: "conj:mass-formula-regime-switching",
  title: "Measured comparison: the regime-selected binding energies against AME",
  uses: ["conj:mass-formula-regime-switching", "tbl:mass-formula-regime-switching-table2-data"],
  cites: ["ame2020"],
  tags: ["mass-formula", "regime-switching", "measured-comparison"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Takes the comparison paragraph of conj:mass-formula-regime-switching and the AME 2020 values that the former Lean defs bindingSW, bindingBW, bindingBWShell hard-coded, now that the Lean is symbolic in the three evaluations (owner ruling 2026-12-11, verbatim option \"Symbolic + remark (Recommended)\"). Measured values are labelled inputs; no Lean." },
    { kind: "note", date: "2026-12-11", body: "Voice-leak fix 2026-12-11 (voice-leak ratchet; the paper keeps no history of its own construction, owner 2026-12-07): this sentence, about the Lean history, moved out of the .md verbatim: Until 2026-12-11 the Lean sibling used these measured values as the three evaluations themselves, so its regime theorems were statements about a lookup table; it now takes the evaluations as arbitrary functions." },
  ],
});
