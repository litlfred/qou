import { chapter, section } from "../../schema/builders";

export default chapter({
  title: "Collatz Problem Framing (Rung 1a)",
  label: "chap:collatz-framing",
  sections: [
    section({
      title: "Skein-module Syracuse lift, level-$2$ Kummer clearance, and domain-stable orbits",
      label: "sec:collatz-framing",
      blocks: [
        "collatz-section-intro",
        "collatz-substrate-and-kummer-clearance",
        "q-collatz-conjecture",
        "collatz-contact-boundary-defn",
        "collatz-contact-boundary",
        "collatz-parity-to-divisor",
        "collatz-three-forms",
      ],
    }),
    section({
      title: "Valuation-descent refutation on $D_\\infty$, Eisenstein backward-tree norms, and the $q = 1$ Steiner band",
      label: "sec:collatz-descent-and-cycle-walls",
      blocks: [
        "collatz-walls-intro",
        "collatz-vtwo-dinf-refutation",
        "collatz-eisenstein-backward-tree",
        "collatz-q-steiner-and-height-wall",
        "q-collatz-interpretation",
        "collatz-surreal-bound",
        "collatz-hausdorff-comparison",
        "collatz-hausdorff-comparison-table-data",
        "collatz-open-problems",
      ],
    }),
  ],
});
