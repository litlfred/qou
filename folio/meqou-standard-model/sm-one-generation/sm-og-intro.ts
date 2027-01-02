import { prose } from "../../schema/builders";

/** Volume II Standard Model tutorial (owner 2026-12-18: card tap "Yes, both chapters"; "the existing courseware is only a GUIDE, not a RULE ... conceptual guides around particles, forces, QED, QCD"); outline summary of free courseware with deep links. */
export default prose({
  label: "prose:sm-og-intro",
  title: "Reading guide",
  uses: [
    "cor:sm-completeness-from-generic-qou",
    "meqou-foundations:sec:generic-qou-completeness",
  ],
  cites: [],
});
