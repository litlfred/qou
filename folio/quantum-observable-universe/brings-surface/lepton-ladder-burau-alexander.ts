import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:lepton-ladder-burau-alexander",
  title: "The lepton ladder's Alexander polynomials from the coloured Burau matrices",
  tags: ["generation", "leptons", "alexander-polynomial", "burau", "three-braid", "two-component-link"],
  lean: { ref: "qou:QOU.BringsSurface.LeptonColouredBurau.tabulated_delta_of_burau", validation: "not_checked" },
  uses: ["prop:lepton-ladder-annulus-index"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-29",
      body: "Owner, 2026-11-29: continue Lean formalisation and close gaps. The Alexander polynomials used by `prop:lepton-ladder-annulus-index` were tabulated input. The matrix computation is now proved sorry-free over any field (axioms `propext`, `Classical.choice`, `Quot.sound`). The step from the Burau minor to the Alexander polynomial is Morton's formula; it is not proved and is carried as the named hypothesis H5 (Lean class `BurauAlexanderHypothesis`), per the owner ruling of 2026-11-28 against citing without proof. No measured value enters.",
    },
  ],
});
