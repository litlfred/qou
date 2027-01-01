import { remark } from "../../schema/builders";

export default remark({
  label: "rem:k12-barrier-bypass",
  title:
    "The homological shell statement and the $k \\geq 12$ matrix-evaluation barrier",
  interprets: "conj:magic-numbers-from-q",
  uses: ["meqou-standard-model:conj:homological-shell-condensation"],
  tags: [
    "magic-numbers",
    "shell-closure",
    "hoefsmit",
    "matrix-evaluation",
    "computational-bypass",
    "interpretation",
  ],
  authorNotes: [
    { kind: "refined-framing", date: "2026-12-23", body: "Removed claims that matrix computations confirm the vanishing at small magic numbers, and that the two shell conjectures imply each other (owner card 2026-12-23, \"Correct pages, retire empty Lean\"). No such computation or argument is in the corpus. See docs/audits/2026-11-20-homological-shell-condensation-well-posedness.md." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): (`conj:diagrammatic-double-magic-lr-fusion`)\n\nThis remark interprets `conj:magic-numbers-from-q` only." },
  ],
});
