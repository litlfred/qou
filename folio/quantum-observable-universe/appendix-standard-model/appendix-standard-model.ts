import { chapter, section } from "../../schema/builders";

/**
 * Annex C: Standard Model Parameter and Categorical Gauge Ledger.
 *
 * Assembles the route from categorical gauge action groupoids to the Standard
 * Model gauge sector and the 26-parameter epistemic status ledger, cross-linked
 * with Annex A Master Reference Tables A.1–A.2.
 */
export default chapter({
  tabLabel: "C",
  title: "Standard Model Parameter and Categorical Gauge Ledger",
  label: "app:standard-model",
  sections: [
    section({
      title: "Scope and categorical gauge symmetry",
      label: "sec:sm-gauge-symmetry",
      blocks: [
        "sm-intro",
        "gauge-action-groupoid",
        "sm-lagrangian-selection-rules",
        "woronowicz-3d-kostant-quillen-bismut-spinor",
        "woronowicz-3d-kostant-quillen-bismut-spinor-proof",
        "woronowicz-3d-laurent-torus-spinor",
      ],
    }),
    section({
      title: "Hecke realization and hypercharge invariant",
      label: "sec:sm-hecke-realization",
      blocks: [
        "gauge-hecke-realization",
        "sm-gauge-truncation",
        "sm-hypercharge-invariant",
        "hypercharge-fermat-cubic",
        "hypercharge-fermat-cubic-proof",
      ],
    }),
    section({
      title: "Archimedean truncation and colour--orbital gates",
      label: "sec:sm-truncation",
      blocks: [
        "sm-truncation-intro",
        "strand-twist-datum",
        "strand-twist-datum-remark",
        "sm-colour-stabilizer-action",
        "su5-hypercharge-n3-gate",
        "neutral-lepton-fixes-charges",
        "fermi-pair-wedge",
        "hecke-sign-channel-is-fermi",
        "markov-trace-keeps-both-channels",
        "even-strand-generation",
        "odd-strands-force-chirality",
        "strand-count-from-bring",
        "strand-charges-are-holomorphic-differentials",
        "bring-twist-flips-hypercharge",
        "hypercharge-sign-is-bring-orientation",
        "braid-chirality-blind-to-hypercharge-sign",
        "hypercharge-glue-witt-class",
        "weyl-fermion-count-mod-sixteen",
        "hypercharge-glue-aligns-orientations",
        "strands-are-bring-elliptic-quotients",
        "bring-conjugation-on-gm",
        "colour-strand-count",
        "index-five-subgroups-are-point-stabilisers",
        "complex-volume-sign-placement",
        "quark-word-mass-determinant",
        "quark-top-row-from-weight-symmetry",
        "chirality-sign-is-hypercharge-sign",
        "linking-does-not-fix-charge",
        "lepton-word-gauge-ledger",
        "strand-slot-separates-gen1",
        "slot-from-even-shape",
        "cal2-higgs-knot-coupling",
        "a5-orbital-degeneracy-fracture",
      ],
    }),
    section({
      title: "The 26 parameters of the Standard Model",
      label: "sec:sm-parameters",
      blocks: [
        "sm-params-intro",
        "sm-params-lepton-masses",
        "sm-params-quark-masses",
        "sm-params-ckm",
        "sm-params-gauge-couplings",
        "two-stage-weinberg-chiral-threshold-rg",
        "two-stage-weinberg-chiral-threshold-rg-proof",
        "two-stage-weinberg-chiral-threshold-comparison",
        "two-stage-weinberg-chiral-threshold-conjecture",
        "sm-params-higgs",
        "weinberg-rg-and-strange-meson-channel",
        "weinberg-rg-and-strange-meson-channel-proof",
        "weinberg-rg-and-strange-meson-channel-comparison",
        "sm-params-theta-qcd",
        "nearest-neighbor-complex-cayley-su3",
        "nearest-neighbor-complex-cayley-su3-proof",
        "strong-cp-nearest-neighbor-su3-coupling",
        "nearest-neighbor-complex-cayley-su3-comparison",
        "sm-params-neutrino",
      ],
    }),
    section({
      title: "Results surface, gating objects, and open problems",
      label: "sec:sm-open-problems",
      blocks: [
        "sm-results-index",
        "post-landing-sm-class-discharges",
        "post-landing-sm-class-discharges-proof",
        "sm-gating-objects",
        "sm-open-problems",
      ],
    }),
  ],
});
