import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-12-07", body: "The Lean declaration `T35_box_braid_combinatorial_core` proves that $(\\sigma_0\\sigma_1)^5$ is a 10-letter word on the generators of $B_3$ whose closure is a knot, and that the 5-strand presentation has 12 letters. That the closure is $T_{3,5}$, its crossing number $c(T_{3,5}) = 10$ and braid index $3$ are cited (Murasugi; Morton, Franks--Williams); Lean statement pending (owner card 2026-12-07)." },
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
  cites: ["murasugi1996", "morton1986", "franks1987"],
});
