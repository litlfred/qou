import { chapter, section } from "../../schema/builders";

/**
 * Chapter: Observation, a particle and a photon. The pairing of two
 * particles (def:categorical-pairing) with the photon in the second place.
 *
 * Owner 2026-12-28 16:44Z: "chapter for each of three cases (2 photons =
 * partciple production, phton+participle = observation, part+part =
 * interactions)". Owner card 17:26Z: "All four, as drafts".
 */
export default chapter({
  title: "Observation: a Particle and a Photon",
  label: "chap:photon-observation",
  sections: [
    section({
      title: "A photon around a particle",
      label: "sec:photon-around-particle",
      blocks: [
        "photon-observation-intro",
        "photon-observation-chapter-thread",
        "photon-around-particle-intro",
        "observation-by-a-photon",
        "photon-observation-four-terms",
        "photon-observation-four-terms-proof",
        "photon-observation-reading-remark",
      ],
    }),

    section({
      title: "A photon joined to the electron",
      label: "sec:photon-joined-electron",
      blocks: [
        "photon-joined-electron-intro",
        "electron-photon-reading",
        "electron-photon-reading-proof",
        "electron-reading-values",
        "electron-reading-values-proof",
        "electron-photon-reading-remark",
      ],
    }),

    section({
      title: "Which photons can be seen",
      label: "sec:photon-visibility",
      blocks: [
        "photon-visibility-intro",
        "photon-seen-by-some-reading",
        "photon-seen-by-some-reading-proof",
        "joined-photon-representative",
      ],
    }),

    section({
      title: "Sending and receiving a photon",
      label: "sec:photon-sending-receiving",
      blocks: [
        "photon-sending-receiving-intro",
        "photon-reception",
        "photon-sending-receiving",
        "photon-sending-receiving-proof",
        "tuned-receptor",
        "tuned-reception",
        "tuned-reception-proof",
        "photon-channels-by-turns",
        "photon-channels-by-turns-proof",
        "photon-recovered-from-channels",
        "photon-recovered-from-channels-proof",
        "photon-spiral-remark",
      ],
    }),

    // Owner 2026-12-28 21:59Z: the pilot-wave view as a third view.
    section({
      title: "A wave and its conjugate",
      label: "sec:photon-wave-pair",
      blocks: [
        "photon-wave-pair-intro",
        "photon-wave-pair",
        "photon-wave-triangle",
        "photon-wave-triangle-proof",
        "photon-triangles-joined",
        "photon-triangles-joined-proof",
        "photon-pilot-wave-remark",
        "photon-observation-choices",
      ],
    }),
  ],
});
