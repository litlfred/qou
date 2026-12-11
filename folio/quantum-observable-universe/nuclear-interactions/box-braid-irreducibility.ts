import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Cited result (owner card 2026-12-11, verbatim option \"Cite + Lean bean (Recommended)\"): the result is proved in murasugi1996 (see provedIn), and this paper does not re-prove it in Lean. The lean.ref `QOU.Archimedean.photon_neutrino_requires_T35` checks the recorded crossing number, word length and braid index of a $T_{3,5}$ record; it is a wrapper and proves neither lower bound. Formalising the cited theorem in Lean is bean qou-i2nx." },
    {
      kind: "status",
      date: "2026-12-09",
      body: "The torus-knot crossing number $c(T_{3,5}) = \\min((3-1)\\cdot 5, 3\\cdot(5-1)) = 10$ and braid index $b(T_{3,5}) = \\min(3, 5) = 3$ (together with realization on $(\\sigma_0\\sigma_1)^5 \\in B_3$) are cited (`provedIn`) to Murasugi Thm. 7.5.2 / Lickorish Cor. 3.6 and Franks--Williams Cor. 2.4 / Morton.",
    },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `photon_neutrino_requires_T35` proves that $T_{3,5}$ is recorded with crossing number $10$, braid-word length $10$ and braid index $3$; that $\\gamma\\gamma \\to \\nu\\nu^\\sigma$ requires the $T_{3,5}$ topology and that no simpler mediator exists are not formalised." },
    {
      kind: "note",
      date: "2026-11-24",
      body: "Repointed `lean.ref` from the `Prop` alias `QOU.Archimedean.BoxBraidIrreducibility` to the sorry-free theorem `QOU.Archimedean.photon_neutrino_requires_T35` (`T35.crossingNumber = 10 ∧ torusBraidWordLength 3 5 = 10 ∧ T35.braidIndex = 3`).",
    },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:box-braid-irreducibility",
  tracking: ["qou-i2nx"],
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
  lean: { ref: "qou:QOU.Archimedean.photon_neutrino_requires_T35",
    validation: "not_checked",
  },
  // rem:electron-immortality dropped from uses[] 2026-11-20 (owner choice, bean qou-tm3c):
  // not cited in the statement or proof. A remark carries no premise; the edge only put this block
  // downstream of a conjecture.
  cites: ["murasugi1996", "lickorish1997", "franks1987", "morton1986"],
  provedIn: {
    cite: "murasugi1996",
    locator:
      "Thm. 7.5.2 (torus-knot crossing number c(T_{p,q}) = min((p-1)q, p(q-1)), giving c(T_{3,5}) = 10; see also lickorish1997, Cor. 3.6); torus-knot braid index b(T_{p,q}) = min(p, q) = 3 from the Morton–Franks–Williams inequality in franks1987, Cor. 2.4 & morton1986",
  },
  uses: [
    "rem:virtual-particles-exceptional-divisor",
    "ex:photon-wavefront"
  ],
});
