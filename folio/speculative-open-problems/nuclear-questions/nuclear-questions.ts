import { chapter, section } from "../../schema/builders";

export default chapter({
  title: "Open Questions on Nuclei",
  label: "chap:nuclear-questions",
  sections: [
    section({
      title: "Strand counts that do not split",
      label: "sec:algebraic-primality",
      blocks: [
        "nuclear-questions-intro",
        "algebraic-primality",
        "algebraic-primality-remark",
        "n-equals-1-vacuous-magic",
        "n-equals-1-vacuous-magic-proof",
      ],
    }),
    section({
      title: "A phase for beta decay",
      label: "sec:beta-decay-phase",
      blocks: [
        "beta-decay-phase-intro",
        "q-beta-cos-resummation",
        "q-beta-cos-resummation-proof",
        "q-beta-eigenphase-hecke-obstruction",
        "q-beta-eigenphase-hecke-obstruction-proof",
        "three-strands-turn-by-every-angle",
        "three-strands-turn-by-every-angle-proof",
        "reversal-odd-generator-angle",
        "reversal-odd-generator-angle-proof",
        "q-beta-transfer-eigenphase",
      ],
    }),
    section({
      title: "A length for beta decay",
      label: "sec:beta-decay-length",
      blocks: [
        "gram-weighted-qvalue",
      ],
    }),
    section({
      title: "Atoms and colour pairs",
      label: "sec:atoms-and-colour-pairs",
      blocks: [
        "atomic-lp-stability-dressing",
        "color-pairing-binding",
      ],
    }),
    section({
      title: "Antiquarks and mirror nuclei",
      label: "sec:antiquarks-and-mirror-nuclei",
      blocks: [
        "c-from-color-flavor-swap",
        "isovector-chiral-residue",
      ],
    }),

    section({
      title: "Dipole resonances and neutron stars",
      label: "sec:dipole-resonances-and-neutron-stars",
      blocks: [
        "giant-dipole-resonances",
        "neutron-stars-five-equations",
      ],
    }),
  ],
});
