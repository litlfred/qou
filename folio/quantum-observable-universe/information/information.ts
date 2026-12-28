import { chapter, section } from "../../schema/builders";

/**
 * Information: what an aether shows, hides and carries, stated without
 * coordinates (owner approval 2026-12-28, litlfred/qou#21446). Closes Volume I
 * together with the Computation chapter that follows it. Particle readings of
 * these results stay in `information-theory` (Volume II).
 */
export default chapter({
  title: "Information",
  label: "chap:information",
  sections: [
    section({
      title: "Observable and hidden data",
      label: "sec:information-observable-data",
      blocks: [
        "information-chapter-thread",
        "observable-data-intro",
        "jet-horizon",
        "observable-subcategory",
      ],
    }),
    section({
      title: "Flows and derivations",
      label: "sec:information-flows-derivations",
      blocks: [
        "flows-derivations-intro",
        "reeb-turing-completeness-classical",
        "reeb-turing-completeness-classical-proof",
        "block-rigidity",
        "block-rigidity-proof",
      ],
    }),
    section({
      title: "The computational horizon and incompleteness",
      label: "sec:information-computational-horizon",
      blocks: [
        "computational-horizon-intro",
        "computational-horizon",
        "polynomial-observable-subcategory",
        "polynomial-observable-subcategory-remark",
        "computational-boundary",
        "computational-boundary-remark",
        "p-bandwidth-bound",
        "p-bandwidth-interpretation",
        "incompleteness-implies-horizon",
        "incompleteness-implies-horizon-proof",
        "incompleteness-horizon-nontriviality",
        "geometry-of-incompleteness",
        "geometry-of-incompleteness-proof",
        "cocenter-trace-and-outer-derivation-wall",
        "cocenter-trace-and-outer-derivation-wall-proof",
        "skein-transseries-grade-and-counting-decision-barrier",
        "skein-transseries-grade-and-counting-decision-barrier-proof",
      ],
    }),
    section({
      title: "Entropy and channels",
      label: "sec:information-entropy-channels",
      blocks: [
        "entropy-channels-intro",
        "quantum-entropy",
        "boltzmann-constant",
        "boltzmann-constant-motivation",
        "one-dim-qou-channel",
        "parallel-fibre-noninteraction",
        "parallel-fibre-noninteraction-proof",
        "fibre-channel-capacity",
      ],
    }),
  ],
});
