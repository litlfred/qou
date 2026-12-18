import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:lepton-ladder-confinement-chirality",
  title: "The two-row character keeps one chirality of each heavier lepton word",
  tags: ["generation", "leptons", "confinement", "chirality", "hecke-algebra", "three-braid", "mirror"],
  lean: { ref: "qou:QOU.BringsSurface.LeptonConfinementChirality.confinement_chirality", validation: "not_checked" },
  uses: ["prop:lepton-ladder-annulus-index", "def:iterated-confinement-layer", "sec:knot-notation-convention"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Answers the owner's 2026-11-29 request for interim Lean work. Sorry-free; `#print axioms` lists only `propext`, `Classical.choice`, `Quot.sound`. The proof holds for every unit $q > 1$ of an ordered commutative ring (restated ring-first 2026-12-11: the characters are stated with $q^5$ cleared, $q^{-1}$ the unit inverse); no measured value enters. The mirror law (Lean `chi_mirror`) holds for every word in the four letters. This is the formal version of the confinement negative recorded on `ident:annulus-index-generation-count`.",
    },
  ],
});
