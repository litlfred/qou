import { remark } from "../../schema/builders";

export default remark({
  label: "rem:gravitational-constant-properties",
  interprets: "meqou-geometry-and-mass:def:gravitational-constant",
  title: "Variational origin and Hausdorff-dimension prediction of $G_q$",
  tags: [
    "gravitational-constant",
    "information-theory",
    "jacobson",
    "entropy-area",
    "emergent-gravity",
  ],
  uses: [
    "meqou-geometry-and-mass:def:gravitational-constant",
    "meqou-foundations:def:information-speed-of-light",
    "meqou-geometry-and-mass:def:operational-entropy",
    "meqou-foundations:rem:gr-aether-geometry",
    "rem:jet-planck-steps",
    "meqou-foundations:prop:descent-eigenspaces",
    "rem:julia-hausdorff-dimension-prediction",
  ],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): The associated Julia-set\nHausdorff-dimension prediction is recorded separately\n([Hausdorff-dimension prediction](#rem:julia-hausdorff-dimension-prediction))." },
    { kind: "caveat", date: "2026-11-23", body: "The phrase \"the holographic content of the descent involution\" was rescoped to a heuristic area-law reading: no holographic statement about the descent involution is proved in the corpus." },
  ],
  foreshadows: ["rem:julia-hausdorff-dimension-prediction"],
  cites: [
    "jacobson1995",
    "bekenstein1981",
  ],
});
