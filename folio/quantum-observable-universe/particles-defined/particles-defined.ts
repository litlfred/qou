import { chapter, section } from "../../schema/builders";

/**
 * Chapter: Particles. Opens Volume II, Elements.
 *
 * Owner ruling 2026-12-18 (17:31Z): "Vol II section begins with section that
 * is essentially definitions... photon, hadron, electron, neutron, etc...";
 * owner card tap 2026-12-18 ("Yes, move defs and add prose"). Each particle
 * definition moves here with its label unchanged, so every `uses[]` edge
 * keeps working, and gets a short plain-words paragraph before it for a
 * reader with only a passing acquaintance with the Standard Model.
 */
export default chapter({
  title: "Particles",
  label: "chap:particles-defined",
  sections: [
    section({
      title: "How to read this chapter",
      label: "sec:particles-defined-reading",
      blocks: [
        "particles-defined-intro",
        "particle-knot-notation",
        "knot-notation-convention-table1-data",
        "particle-knot-catalogue",
      ],
    }),
    // Moved from the introduction's "For physicists" section (Carl's card
    // tap 2026-12-19): bra-ket notation first appears here, in Vol II.
    section({
      title: "Notation for physical states",
      label: "sec:particles-defined-state-notation",
      blocks: ["intro-physics-notation-translation"],
    }),
    // Moved from the introduction's "For physicists" section (Carl's card
    // tap 2026-12-19): bra-ket notation first appears here, in Vol II.
    section({
      title: "Notation for physical states",
      label: "sec:particles-defined-state-notation",
      blocks: ["intro-physics-notation-translation"],
    }),
    section({
      title: "Antiparticles",
      label: "sec:particles-defined-antiparticles",
      blocks: ["pd-antiparticle-guide", "antiparticle"],
    }),
    section({
      title: "The photon",
      label: "sec:particles-defined-photon",
      blocks: ["pd-photon-guide", "photon", "particle-conjugacy-class", "photon-mode-norm"],
    }),
    section({
      title: "The photon in the Hecke algebra",
      label: "sec:particles-defined-photon-hecke",
      blocks: [
        "pd-photon-hecke-intro",
        "photon-structure-ladder",
        "photon-cartan-split",
        "photon-cartan-split-proof",
        "photon-cartan-split-interpretation",
        "photon-polarization",
        "photon-polarization-proof",
        "photon-polarization-interpretation",
        "photon-vertex-class",
        "photon-vertex-class-proof",
        "photon-gauge-blind-readout",
        "photon-augmentation-jet",
        "photon-lie-closure",
        "photon-lie-closure-trace-kernel",
        "photons-cannot-hear-tl-kernel",
        "photon-response-determines-q",
        "photon-response-hears-chirality",
        "bar-involution-geometric-kac-sunada",
        "photon-filtration-depth-bounds",
        "photon-stopping-depth-upper-bound",
        "photon-stopping-depth",
        "photon-stopping-depth-proof",
        "photon-wavefront-example",
      ],
    }),
    // Moved from brings-surface (reorg step 5b, Carl 2026-12-18 21:29Z).
    section({
      title: "Two-photon Hecke normal-form channels and colour content",
      label: "sec:two-photon-hecke-colour-channels",
      blocks: [
        "two-photon-hecke-colour-channels-intro",
        "trivial-knot-photon-interpretation-table5-data",
        "knot-basis-color-content",
        "trivial-knot-photon-interpretation",
        "trivial-knot-photon-interpretation-table4-data",
        "trivial-knot-photon-interpretation-table3-data",
        "trivial-knot-photon-interpretation-table2-data",
        "trivial-knot-photon-interpretation-table1-data",
      ],
    }),
    section({
      title: "Pilot waves",
      label: "sec:particles-defined-pilot-waves",
      blocks: ["pilot-wave-scope"],
    }),
    section({
      title: "Leptons",
      label: "sec:particles-defined-leptons",
      blocks: [
        "pd-leptons-guide",
        "lepton",
        "pd-electron-guide",
        "electron-knot",
        "positron-knot",
        "antiparticle-mass-readout",
        "pd-muon-tau-guide",
        "muon",
        "tau-lepton",
        "pd-neutrino-guide",
        "neutrino-knot",
        "antineutrino-knot",
        "beta-decay-skein",
        "sector-labelled-mass",
        "electron-anomalous-moment-sum-rule",
        "archimedean-leptons",
        "archimedean-chirality",
        "labelled-mass-trace",
        "lepton-continuant-recurrence",
        "lepton-continuant-recurrence-proof",
        "lepton-connector-monodromy",
        "lepton-connector-monodromy-proof",
        "muon-lepton-relation-pre-archimedean",
        "muon-lepton-relation-pre-archimedean-proof",
        "muon-cone-bloch-mass",
        "muon-cone-bloch-mass-proof",
        "lepton-mass-rule-loop-form",
        "lepton-mass-rule-loop-form-proof",
        "generation-twist-trace",
        "generation-twist-trace-proof",
      ],
    }),
    section({
      title: "Quarks and gluons",
      label: "sec:particles-defined-quarks-gluons",
      blocks: [
        "pd-quarks-guide",
        "quark",
        "up-quark",
        "down-quark",
        "strange-quark",
        "pd-gluon-guide",
        "gluon",
      ],
    }),
    section({
      title: "The weak bosons and the Higgs",
      label: "sec:particles-defined-weak-higgs",
      blocks: [
        "pd-weak-bosons-guide",
        "w-boson",
        "z-boson",
        "pd-higgs-guide",
        "higgs-field",
        "higgs-boson",
        "decay-functional-weight-trace",
        "parity-violation-skein",
        "parity-violation-skein-proof",
      ],
    }),
    section({
      title: "Hadrons: mesons and baryons",
      label: "sec:particles-defined-hadrons",
      blocks: [
        "pd-hadrons-guide",
        "hadron",
        "pd-mesons-guide",
        "categorical-meson",
        "annular-particle-label",
        "pion",
        "kaon",
        "pd-baryons-guide",
        "borromean-baryon",
        "categorical-proton",
        "categorical-neutron",
        "categorical-proton-exists",
        "categorical-proton-exists-proof",
        "categorical-neutron-exists",
        "categorical-neutron-exists-proof",
        "miyazawa-mec-twostage-mb-and-cat6-pion-scales",
        "miyazawa-mec-twostage-mb-and-cat6-pion-scales-proof",
        "categorical-proton-unique",
        "categorical-proton-unique-proof",
        "categorical-neutron-unique",
        "categorical-neutron-unique-proof",
      ],
    }),
    section({
      title: "Nuclei and atoms",
      label: "sec:particles-defined-nuclei-atoms",
      blocks: [
        "pd-nuclei-atoms-guide",
        "stable-nucleus",
        "atom-word",
        "isotope-word",
        "stable-atom",
        "row2-coulson-bent-and-bcs-alpha-preformation",
        "row2-coulson-bent-and-bcs-alpha-preformation-proof",
        "surface-symmetry-skin-and-alpha-quartet",
        "surface-symmetry-skin-and-alpha-quartet-proof",
      ],
    }),
  ],
});
