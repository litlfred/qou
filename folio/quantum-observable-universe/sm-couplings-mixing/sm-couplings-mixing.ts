import { chapter, section } from "../../schema/builders";

/**
 * MEQOU Volume III, chapter 5 of 5: Couplings and Mixing as Structure.
 *
 * Volume III is "The Gauge Category and its Standard-Model Representations"
 * (owner card 2026-12-10, approving the SM volume plan; numbered III
 * in the approved volume map, owner card 2026-12-11). Each
 * section opens with its one-sentence story; the blocks themselves arrive
 * section by section (PRs SM-2 to SM-10). Direction rule: the particle
 * chapters may cite this volume, and this volume cites none of them.
 */
export default chapter({
  title: "Couplings and Mixing as Structure",
  label: "chap:sm-couplings-mixing",
  sections: [
    section({
      title: "Couplings",
      label: "sec:sm-couplings",
      blocks: [
        "sm-couplings-mixing-intro",
        "sm-couplings-intro",
      ],
    }),
    section({
      title: "Mixing",
      label: "sec:sm-mixing",
      blocks: [
        "sm-mixing-intro",
      ],
    }),
    section({
      title: "Scales",
      label: "sec:sm-scales",
      blocks: [
        "sm-scales-intro",
      ],
    }),
  ],
});
