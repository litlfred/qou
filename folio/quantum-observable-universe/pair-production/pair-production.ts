import { chapter, section } from "../../schema/builders";

/**
 * Chapter: two photons make a particle pair. The production case of the
 * categorical pairing (owner 2026-12-28: one chapter for each of the three
 * cases, definitions as far back to categorical as possible).
 */
export default chapter({
  title: "Two Photons Make a Particle Pair",
  label: "chap:pair-production",
  sections: [
    section({
      title: "Bending a process",
      label: "sec:pair-production-bending",
      blocks: [
        "pair-production-chapter-thread",
        "pair-production-bending-intro",
        "bent-process",
        "bent-process-bijection",
        "bent-process-bijection-proof",
      ],
    }),
    section({
      title: "Making a pair",
      label: "sec:pair-production-making",
      blocks: [
        "pair-production-making-intro",
        "categorical-pair-production",
        "pair-carries-product",
        "pair-carries-product-proof",
        "pair-partner-inverse",
        "pair-partner-inverse-proof",
        "pair-partner-is-positron-word",
        "pair-total-charge",
        "pair-total-charge-proof",
        "pair-inactive",
        "pair-inactive-proof",
        "pair-transcription",
        "pair-transcription-proof",
      ],
    }),
    section({
      title: "One exchange or two",
      label: "sec:pair-production-exchanges",
      blocks: [
        "pair-production-exchanges-intro",
        "exchange-parity",
        "exchange-parity-proof",
        "pair-absorption",
        "pair-absorption-proof",
        "pair-crossing-symmetry",
      ],
    }),
    section({
      title: "Photon pairs on three strands",
      label: "sec:pair-production-three-strands",
      blocks: [
        "pair-production-three-strands-intro",
        "photon-pair-words",
        "photon-pair-words-proof",
        "photon-pair-hopf-link",
        "electron-reads-photon-pair",
        "electron-reads-photon-pair-proof",
        "pair-production-choices",
      ],
    }),
  ],
});
