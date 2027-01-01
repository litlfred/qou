import { prose } from "../../schema/builders";

/** Volume II Standard Model tutorial (owner 2026-12-18: card tap "Yes, both chapters"; "the existing courseware is only a GUIDE, not a RULE ... conceptual guides around particles, forces, QED, QCD"); outline summary of free courseware with deep links. */
export default prose({
  label: "prose:sm-fc-this-paper",
  title: "In this paper",
  cites: [],
  uses: ["def:gluon", "def:photon", "def:standard-model", "def:w-boson", "def:z-boson", "meqou-foundations:def:quantum-gauge-group", "meqou-foundations:def:quantum-universe", "meqou-foundations:def:quantum-universe-model", "meqou-foundations:prop:transcription-fibre-rank-two"],
});
