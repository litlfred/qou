import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:gamma-gamma-endpoint-selection",
  title: "Endpoint confinement and two-photon selection across baryon, lepton, and Hopf-meson channels",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.GammaGammaEndpointSelection.gamma_gamma_endpoint_selection",
    validation: "not_checked",
  },
  uses: [
    "def:q-step",
    "def:photon",
    "def:borromean-baryon",
    "prop:lepton-meson-torus-knot-dictionary",
    "def:confined-particle",
    "def:collision-transition",
    "prop:photon-pair-cubic",
    "def:categorical-meson",
  ],
  tags: [
    "confinement",
    "gamma-gamma",
    "tunnelling",
    "meson",
    "hopf-link",
    "borromean",
    "photon",
  ],
});
