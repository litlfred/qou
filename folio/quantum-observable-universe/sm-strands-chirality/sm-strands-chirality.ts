import { chapter, section } from "../../schema/builders";

/**
 * MEQOU Volume III, chapter 2 of 5: Strands, Exchange and Chirality.
 *
 * Volume III is "The Gauge Category and its Standard-Model Representations"
 * (owner card 2026-12-10, approving the SM volume plan; numbered III
 * in the approved volume map, owner card 2026-12-11). Each
 * section opens with its one-sentence story; the blocks themselves arrive
 * section by section (PRs SM-2 to SM-10). Direction rule: the particle
 * chapters may cite this volume, and this volume cites none of them.
 */
export default chapter({
  title: "Strands, Exchange and Chirality",
  label: "chap:sm-strands-chirality",
  sections: [
    section({
      title: "Exchange channels",
      label: "sec:sm-exchange-channels",
      blocks: [
        "sm-strands-chirality-intro",
        "sm-exchange-channels-intro",
      ],
    }),
    section({
      title: "Generations from strand counts",
      label: "sec:sm-generations-from-strands",
      blocks: [
        "sm-generations-from-strands-intro",
      ],
    }),
  ],
});
