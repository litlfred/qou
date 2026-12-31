import { chapter, section } from "../../schema/builders";

/**
 * Volume III — Chapter: Pre-Registered Predictions and Falsifiers.
 *
 * Isolates genuine blind predictions for ongoing and next-generation
 * experimental campaigns (DUNE, Hyper-Kamiokande, FRIB/LEBIT, JUNO,
 * 229Th optical nuclear clocks, n2EDM at PSI, rare flavour, dense
 * nuclear matter, and strong-field gravity) from post-dictions on
 * already-published CODATA, PDG, and AME2020 tables.
 */
export default chapter({
  title: "Pre-Registered Predictions and Falsifiers",
  label: "chap:predictions-and-falsifiers",
  sections: [
    section({
      title: "Protocol: Pre-Registered Predictions versus Post-Dictions",
      label: "sec:predictions-protocol",
      blocks: ["predictions-intro"],
    }),
    section({
      title: "Long-Baseline Neutrino Oscillations: DUNE and Hyper-Kamiokande",
      label: "sec:predictions-dune-hyperk",
      blocks: ["dune-hyperk-octant-binary-pair"],
    }),
    section({
      title: "Exotic Nuclear Masses and Drip Lines: FRIB and Penning-Trap Spectrometry",
      label: "sec:predictions-frib-exotic-masses",
      blocks: ["frib-blind-mass-table"],
    }),
    section({
      title: "Reactor Neutrinos and the Neutrino Mass Triad: JUNO, KATRIN, and Double-Beta Decay",
      label: "sec:predictions-juno-triad",
      blocks: ["juno-ordering-and-mass-triad"],
    }),
    section({
      title: "Coupled Variation of Fundamental Constants: The Thorium-229 Optical Nuclear Clock",
      label: "sec:predictions-th229-clock",
      blocks: ["th229-coupled-drift-ratios"],
    }),
    section({
      title: "Strong-CP Protection and the Neutron Electric Dipole Moment: n2EDM at PSI",
      label: "sec:predictions-n2edm-strong-cp",
      blocks: ["n2edm-strong-cp-falsifier"],
    }),
    section({
      title: "Additional Witness-Backed Falsifiers: Proton Decay, Rare Flavour, Dense Matter, and Gravity",
      label: "sec:predictions-additional-frontiers",
      blocks: [
        "proton-decay-and-rare-fcnc-falsifiers",
        "dense-matter-and-palatini-gravity-falsifiers",
        "generic-gravity-planck-and-koszul-supertrace-comparison",
        "gs-confinement-character-and-koszul-determinant-comparison",
        "f26-dynamical-transmutation-and-bring-a4star-comparison",
      ],
    }),
    section({
      title: "Beyond the Standard Model: Evidence",
      label: "sec:predictions-beyond-sm",
      blocks: [
        "testing-relations",
        "beyond-sm-evidence",
        "w-r-searches",
        "photon-twisted-koszul-and-generic-bsm-comparison",
        "anick-koszul-homological-and-cubic-braid-comparison",
        "generic-qou-asymptotic-freedom-banks-zaks-hierarchy-comparison",
      ],
    }),
    section({
      title: "Epistemic Boundary and Falsification Summary",
      label: "sec:predictions-provenance-ledger",
      blocks: ["predictions-falsification-summary"],
    }),
  ],
});
