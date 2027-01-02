import { prose } from "../../schema/builders";

/** Volume II Standard Model tutorial (owner 2026-12-18: card tap "Yes, both chapters"; "the existing courseware is only a GUIDE, not a RULE ... conceptual guides around particles, forces, QED, QCD"); outline summary of free courseware with deep links. */
export default prose({
  label: "prose:sm-fc-intro",
  title: "Reading guide",
  cites: ["klute2020-mit-8701", "tong-sm-lectures"],
  uses: ["def:standard-model", "meqou-foundations:def:strand-degree", "meqou-foundations:def:strand-force", "meqou-foundations:def:strand-sector", "prop:sm-anomalies", "prop:sm-charge", "prop:sm-constituents-complete", "prop:sm-handedness", "prop:sm-three-generations-complete", "rem:sm-axioms-account", "rem:sm-fc-other-forces", "rem:standard-model-notes"],
});
