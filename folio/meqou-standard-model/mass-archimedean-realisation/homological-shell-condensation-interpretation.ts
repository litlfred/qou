import { remark } from "../../schema/builders";

export default remark({
  interprets: "conj:homological-shell-condensation",
  label: "rem:homological-shell-condensation-interpretation",
  title:
    "Condensation terminology, the categorical-neutrality conjecture, and the state of the evidence",
  tags: [
    "magic-numbers",
    "shell-closure",
    "spectral-sequence",
    "brane-tower",
    "homological-condensation",
  ],
  foreshadows: ["meqou-geometry-and-mass:conj:categorical-neutrality-saturated-shells"],
  uses: [
    "conj:homological-shell-condensation",
    "meqou-geometry-and-mass:conj:categorical-neutrality-saturated-shells",
    "prop:graded-trace-residue-split",
    "meqou-geometry-and-mass:cor:hecke-length-limit-page-vanishing",
  ],
  cites: ["yekutieli2021-rigidity-overview"],
  authorNotes: [
    { kind: "refined-framing", date: "2026-12-23", body: "Removed claims that matrix computations confirm the vanishing at small magic numbers, and that the two shell conjectures imply each other (owner card 2026-12-23, \"Correct pages, retire empty Lean\"). No such computation or argument is in the corpus. See docs/audits/2026-11-20-homological-shell-condensation-well-posedness.md." },
  ],
});
