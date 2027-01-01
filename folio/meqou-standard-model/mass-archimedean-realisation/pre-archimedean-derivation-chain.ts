import { prose } from "../../schema/builders";

export default prose({
  label: "prose:pre-archimedean-derivation-chain",
  title: "Pre-Archimedean Derivation Chain: Step-by-Step",
  uses: [
    "meqou-geometry-and-mass:prop:chirality-writhe-ribbon-derivation",
    "meqou-geometry-and-mass:prop:x5-bring-weight-identification",
    "conj:canonical-knot-id-sdp",
    "def:archimedean-realization-functor",
    "meqou-geometry-and-mass:prop:gb-spectral-sequence",
  ],
  tags: [
    "derivation-chain",
    "pre-archimedean",
    "stokes",
    "yekutieli",
    "gb-filtration",
    "jet-order",
    "hecke-energy",
    "frobenius-pairing",
    "knot-decomposition",
    "bring-surface",
    "audit",
    "pipeline",
  ],
});
