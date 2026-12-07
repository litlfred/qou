import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `photon_neutrino_requires_T35` proves that $T_{3,5}$ is recorded with crossing number $10$, braid-word length $10$ and braid index $3$; that $\\gamma\\gamma \\to \\nu\\nu^\\sigma$ requires the $T_{3,5}$ topology and that no simpler mediator exists are not formalised." },
    {
      kind: "note",
      date: "2026-11-24",
      body: "Repointed `lean.ref` from the `Prop` alias `QOU.Archimedean.BoxBraidIrreducibility` to the sorry-free theorem `QOU.Archimedean.photon_neutrino_requires_T35` (`T35.crossingNumber = 10 ∧ torusBraidWordLength 3 5 = 10 ∧ T35.braidIndex = 3`).",
    },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:box-braid-irreducibility",
  title:
    "The $T_{3,5}$ box braid is minimal: crossing number $10$ and braid index $3$",
  tags: [
    "neutrino",
    "stability",
    "box-diagram",
    "groebner-basis",
    "irreducibility",
    "skein-relation",
    "weak-force",
    "photon",
    "virtual-particles",
  ],
  lean: { ref: "qou:QOU.Archimedean.T35_box_braid_combinatorial_core",
    validation: "not_checked",
  },
  // rem:electron-immortality dropped from uses[] 2026-11-20 (owner choice, bean qou-tm3c):
  // not cited in the statement or proof. A remark carries no premise; the edge only put this block
  // downstream of a conjecture.
  uses: [
    "rem:virtual-particles-exceptional-divisor",
    "ex:photon-wavefront"
  ],
});
