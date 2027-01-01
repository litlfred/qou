import { prose } from "../../schema/builders";

export default prose({
  label: "prose:mba-intro",
  renamedFrom: ["prose:mba-chain-map"],
  title: "Scope, Confinement-Layer Architecture, and Certification Contract",
  uses: [
    "meqou-standard-model:prose:pre-archimedean-derivation-chain",
    "meqou-standard-model:def:three-calibration-discipline",
  ],
  tags: [
    "appendix",
    "algorithms",
    "confinement-layers",
    "dual-certificate",
  ],
});
