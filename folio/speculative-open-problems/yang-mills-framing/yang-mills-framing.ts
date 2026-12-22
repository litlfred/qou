import { chapter, section } from "../../schema/builders";

export default chapter({
  title: "Yang--Mills Mass Gap Framing (Rung 3a)",
  label: "chap:yang-mills-framing",
  sections: [
    section({
      title: "Classical $q \\equiv 1$ continuum premise versus local $q(x) > 1$ quantum-pressure gap derivation",
      label: "sec:yang-mills-framing",
      blocks: [
        "yang-mills-framing-intro",
        "ym-two-strand-quantum-pressure-gap",
        "ym-two-strand-quantum-pressure-gap-proof",
        "ym-quantum-pressure-and-bogomolny",
        "ym-categorical-dictionary-identification",
        "yang-mills-mass-gap",
        "yang-mills-mass-gap-table-data",
      ],
    }),
    section({
      title: "Continuum bridge walls: tower transport, physical $q(x) > 1$ patches, Bichon coamenability, and universality",
      label: "sec:ym-continuum-bridge-walls",
      blocks: [
        "ym-continuum-walls-intro",
        "ym-coamenability-and-continuum-walls",
        "ym-ns-gm-torsion-coupling",
        "yang-mills-surreal-bound",
        "ym-open-bridge-problems",
      ],
    }),
  ],
});
