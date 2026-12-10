import { chapter, section } from "../../schema/builders";

/**
 * MEQOU Volume IV, chapter 1 of 5: Crossings and their Gauge Realisation.
 *
 * Volume IV is "The Gauge Category and its Standard-Model Representations"
 * (owner card 2026-12-10, approving the SM volume plan). Each
 * section opens with its one-sentence story; the blocks themselves arrive
 * section by section (PRs SM-2 to SM-10). Direction rule: the particle
 * chapters may cite this volume, and this volume cites none of them.
 */
export default chapter({
  title: "Crossings and their Gauge Realisation",
  label: "chap:sm-crossings-gauge",
  sections: [
    section({
      title: "Crossing data",
      label: "sec:sm-crossing-data",
      blocks: [
        "sm-crossings-gauge-intro",
        "sm-crossing-data-intro",
      ],
    }),
    section({
      title: "Hecke realisation and the hypercharge invariant",
      label: "sec:sm-hecke-hypercharge",
      blocks: [
        "sm-hecke-hypercharge-intro",
      ],
    }),
  ],
});
