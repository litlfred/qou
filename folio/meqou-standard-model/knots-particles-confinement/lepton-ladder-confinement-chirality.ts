import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:lepton-ladder-confinement-chirality",
  title: "The two-row character keeps one chirality of each heavier lepton word",
  tags: ["generation", "leptons", "confinement", "chirality", "hecke-algebra", "three-braid", "mirror"],
  lean: { ref: "qou:QOU.BringsSurface.LeptonConfinementChirality.confinement_chirality", validation: "not_checked" },
  uses: ["meqou-geometry-and-mass:def:iterated-confinement-layer", "sec:particle-knot-notation"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Answers the owner's 2026-11-29 request for interim Lean work. Sorry-free; `#print axioms` lists only `propext`, `Classical.choice`, `Quot.sound`. The proof holds for every unit $q > 1$ of an ordered commutative ring (ring-first: the characters are stated with $q^5$ and $q^7$ cleared, $q^{-1}$ the unit inverse); no measured value enters. The mirror law (Lean `chi_mirror`) holds for every word in the four letters.",
    },
  ],
});
