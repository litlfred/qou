import { remark } from "../../schema/builders";

export default remark({
  label: "rem:energy-scale-planck",
  title: "Energy scale $E_0$ and the Planck time",
  interprets: "rem:beta-decay-energy-scale",
  uses: [
    "rem:beta-decay-energy-scale",
    "def:information-speed-of-light",
  ],
  tags: [
    "energy-scale",
    "planck-time",
    "calibration",
    "speed-of-light",
    "hecke-step",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Provenance relocated from the block prose by the voice-leak drain (qou-d4kh, 2026-12-07); see docs/coordination/owner-rulings.md for each ruling: Since the owner ruling of 2026-12-04 it is the backup; (owner ruling 2026-12-04)" },
  ],
});
