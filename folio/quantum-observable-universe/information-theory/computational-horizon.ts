import { definition } from "../../schema/builders";

export default definition({
  authorNotes: [
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "def:computational-horizon",
  defines: ["computational-horizon"],
  title: "Computational horizon",
  tags: [
    "computational-horizon",
    "jet-horizon",
    "P-vs-NP",
    "complexity",
    "information-barrier",
    "turing-machine",
    "planck-step",
  ],
  lean: { ref: "qou:QOU.InformationTheory.ComputationalHorizon",
    validation: "not_checked",
  },
  uses: [
    "def:jet-horizon",
    "def:information-speed-of-light",
  ],
});
