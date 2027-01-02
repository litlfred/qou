import { remark } from "../../schema/builders";

export default remark({
  label: "rem:physics-names-knot-operations",
  title: "Physics names $\\leftrightarrow$ categorical knot operations (table; depends on $q_0$)",
  interprets: "meqou-geometry-and-mass:prop:confinement-categorical",
  uses: [
    "meqou-standard-model:rem:borromean-baryon-interpretation",
    "meqou-foundations:prop:partition-content-zero-stratified-split",
    "meqou-geometry-and-mass:cor:two-channel-symmetric-vanishing-functional-uniqueness",
    "meqou-geometry-and-mass:prop:braid-exclusion-symmetric-character-ratio",
    "meqou-standard-model:prop:force-carrier-bring-uniqueness",
  ],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The lookup `physics-names.json` maps cache keys to physics names at the current $q_0$." },
  ],
});
