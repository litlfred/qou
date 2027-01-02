import { introduction } from "../../schema/builders";

export default introduction({
  label: "sec:confinement-phases-intro",
  uses: ["meqou-standard-model:def:confined-particle", "meqou-standard-model:prop:confinement-sdp"],
  cites: ["leitner2026"],
  tags: ["confinement", "phase"],
});
