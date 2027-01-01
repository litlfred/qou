import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:gamma-gamma-two-nucleon-tower-vertex",
  label: "rem:gamma-gamma-two-nucleon-tower-scope",
  title:
    "Structural consequences and open boundaries across the $H_{12} \\to H_6 \\to H_3$ pair-creation ladder",
  uses: [
    "prop:gamma-gamma-two-nucleon-tower-vertex",
    "meqou-foundations:def:braid-group",
    "def:photon",
    "prop:borromean-two-photon-factorisation",
    "meqou-geometry-and-mass:prop:h3-markov-wenzl-weights",
  ],
  cites: [
    "jones1987",
    "wenzl1988",
    "hoefsmit1974",
  ],
  tags: [
    "pair-production",
    "two-photon",
    "hecke-tower",
    "two-nucleon",
    "open-problem",
  ],
});
