import { chapter } from "../../schema/builders";

/**
 * Annex G: Rust compute libraries (owner card 2026-11-28 21:18Z, "New
 * Rust-crates annex"). The Rust counterpart of Annex E's Lean libraries:
 * lists the crates of the top-level Cargo workspace (`crates/*`) and what
 * each one computes, so the intro's Simulators subsection has a target.
 */
export default chapter({
  tabLabel: "G",
  label: "app:compute-libraries",
  title: "Rust Compute Libraries",
  sections: [
    {
      title: "The Rust workspace",
      label: "sec:compute-libraries-workspace",
      blocks: ["compute-libraries-overview", "compute-libraries-crates-table-data"],
    },
  ],
});
