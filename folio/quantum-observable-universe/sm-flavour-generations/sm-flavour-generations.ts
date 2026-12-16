import { chapter, section } from "../../schema/builders";

/**
 * MEQOU Volume III, chapter 4 of 5: Flavour Multiplets and Generations.
 *
 * Volume III is "The Gauge Category and its Standard-Model Representations"
 * (owner card 2026-12-10, approving the SM volume plan; numbered III
 * in the approved volume map, owner card 2026-12-11). Each
 * section opens with its one-sentence story; the blocks themselves arrive
 * section by section (PRs SM-2 to SM-10). Direction rule: the particle
 * chapters may cite this volume, and this volume cites none of them.
 */
export default chapter({
  title: "Flavour Multiplets and Generations",
  label: "chap:sm-flavour-generations",
  sections: [
    section({
      title: "Multiplets",
      label: "sec:sm-multiplets",
      blocks: [
        "sm-flavour-generations-intro",
        "sm-multiplets-intro",
      ],
    }),
    section({
      title: "Generations",
      label: "sec:sm-generations",
      blocks: [
        "sm-generations-intro",
      ],
    }),
  ],
});
