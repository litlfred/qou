import { chapter, section } from "../../schema/builders";

/**
 * MEQOU Volume III, chapter 3 of 5: Hypercharge as an Orientation.
 *
 * Volume III is "The Gauge Category and its Standard-Model Representations"
 * (owner card 2026-12-10, approving the SM volume plan; numbered III
 * in the approved volume map, owner card 2026-12-11). Each
 * section opens with its one-sentence story; the blocks themselves arrive
 * section by section (PRs SM-2 to SM-10). Direction rule: the particle
 * chapters may cite this volume, and this volume cites none of them.
 */
export default chapter({
  title: "Hypercharge as an Orientation",
  label: "chap:sm-hypercharge-orientation",
  sections: [
    section({
      title: "The sign problem",
      label: "sec:sm-hypercharge-sign-problem",
      blocks: [
        "sm-hypercharge-orientation-intro",
        "sm-hypercharge-sign-problem-intro",
      ],
    }),
    section({
      title: "Strands as elliptic quotients",
      label: "sec:sm-strands-elliptic-quotients",
      blocks: [
        "sm-strands-elliptic-quotients-intro",
      ],
    }),
    section({
      title: "Slots",
      label: "sec:sm-strand-slots",
      blocks: [
        "sm-strand-slots-intro",
      ],
    }),
  ],
});
