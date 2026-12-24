import { chapter, section } from "../../schema/builders";

export default chapter({
  title: "Quatrisson and tetraplectic structures",
  label: "chap:quatrisson-structures",
  sections: [
    section({
      title: "Tetraplectic and quatrisson structures",
      label: "sec:fl-tetraplectic-and-quatrisson",
      blocks: ["fl-quatrisson-motivation", "fl-tetraplectic", "fl-example-s4-tetraplectic", "fl-schouten-bracket", "fl-schouten-bracket-proof", "fl-quatrisson", "fl-quatrisson-map"],
    }),
    section({
      title: "Rank",
      label: "sec:rank",
      blocks: ["rank-of-quatrisson", "rank-divisible-by-four", "fl-rank-corrected", "fl-rank-corrected-proof", "fl-rank-examples", "fl-rank-examples-proof", "fl-rank-nambu"],
    }),
    section({
      title: "Tetraplectic leaves",
      label: "sec:fl-tetraplectic-leaves",
      blocks: ["fl-tetraplectic-leaf", "fl-characteristic-distribution", "fl-example-invariant-quatrisson"],
    }),
  ],
});
