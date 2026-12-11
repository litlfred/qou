import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration horizon_conformal_invariance proves only that every degree-zero section of a jet horizon vanishes, which is a field of the horizon structure; invariance of the boundary datum $(A_1/A_0, A_2/A_0)|_{\\mathcal{H}}$ under $A_0 \\mapsto \\lambda A_0$ is not formalised." },
  ],
  label: "prop:horizon-conformal-invariance",
  title: "Conformal invariance at the jet horizon",
  tags: [
    "jet-horizon", "conformal-invariance", "aeon",
    "observability", "degree-zero",
  ],
  lean: { ref: "qou:QOU.horizon_conformal_invariance",
    validation: "not_checked",
  },
  uses: [
    "def:aeon",
    "def:observation",
  ],
  cites: ["penrose2010"],
});
