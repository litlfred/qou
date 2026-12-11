import { remark } from "../../schema/builders";

export default remark({
  label: "rem:brane-tower-z-habiro-measured-comparison",
  interprets: "conj:brane-tower-z-habiro",
  title: "Measured comparison: probed level-selection rules against the light-isotope binding energies",
  uses: ["conj:brane-tower-z-habiro"],
  cites: ["ame2020"],
  tags: ["brane-tower", "level-selection", "partial-refutation-six-families", "measured-comparison"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Takes the AME light-isotope values (ameDeuteronMeV, ameTritiumMeV, ameHelium3MeV), the 10 % threshold, the six witness-recorded worst-case errors and the tritium 5.49 MeV miss from the former Lean of conj:brane-tower-z-habiro, plus the uniform-depth sweep paragraph of its prose; the Lean is now symbolic (owner ruling 2026-12-11, verbatim option \"Symbolic + remark (Recommended)\"). Measured values are labelled inputs; no Lean." },
    { kind: "note", date: "2026-12-11", body: "Voice-leak fix 2026-12-11 (voice-leak ratchet; the paper keeps no history of its own construction, owner 2026-12-07): this sentence, about the Lean history, moved out of the .md verbatim: Until 2026-12-11 these errors were Lean definitions compared with the threshold by `norm_num`; the Lean now states only the symbolic refutation, and the numbers are recorded here." },
  ],
});
