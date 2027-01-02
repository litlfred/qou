import { chapter, section } from "../../schema/builders";

/**
 * Chapter: Standard Model Comparisons.
 *
 * The measured values that used to sit inside the Volume II guides to QED, QCD
 * and the weak force, moved here with their numbers unchanged (owner tap
 * 2027-01-01 21:40:14Z). Nothing in Volumes 0 to 2 cites this chapter.
 */
export default chapter({
  title: "Standard Model Comparisons",
  label: "chap:standard-model-comparisons",
  sections: [
    section({
      title: "Reading guide",
      label: "sec:smc-reading-guide",
      blocks: [
        "smc-intro",
      ],
    }),
    section({
      title: "Light and charge",
      label: "sec:smc-light",
      blocks: [
        "smc-nucleon-compton",
        "smc-two-photon-decays-and-muon",
        "smc-lamb-shift-and-rydberg",
      ],
    }),
    section({
      title: "The strong force",
      label: "sec:smc-strong",
      blocks: [
        "smc-colour-count",
        "smc-condensate-and-crossover",
        "smc-strong-cp-and-exotic-hadrons",
        "smc-string-tensions",
        "smc-pion-nucleon-scattering",
        "smc-pion-pion-scattering",
      ],
    }),
    section({
      title: "The weak force",
      label: "sec:smc-weak",
      blocks: [
        "smc-double-beta-decay",
        "smc-lepton-universality",
        "smc-tau-decays",
        "smc-w-mass-and-top-decay",
        "smc-supertrace-and-veltman",
        "smc-neutral-b-oscillations",
      ],
    }),
  ],
});
