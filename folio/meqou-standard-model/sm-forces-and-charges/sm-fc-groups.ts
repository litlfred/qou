import { prose } from "../../schema/builders";

/** Volume II Standard Model tutorial (owner 2026-12-18: card tap "Yes, both chapters"; "the existing courseware is only a GUIDE, not a RULE ... conceptual guides around particles, forces, QED, QCD"); outline summary of free courseware with deep links. */
export default prose({
  label: "prose:sm-fc-groups",
  title: "Charges",
  cites: ["tong-sm-lectures", "klute2020-mit-8701"],
  uses: ["def:standard-model", "meqou-foundations:def:quantum-gauge-group", "meqou-foundations:def:strand-degree", "meqou-foundations:def:strand-sector", "prop:sm-charge"],
});
