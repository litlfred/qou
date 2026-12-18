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
      body: "Owner, 2026-11-29: continue Lean formalisation and close gaps. The Alexander polynomials used by `prop:lepton-ladder-annulus-index` were tabulated input. The matrix computation is now proved sorry-free over any commutative ring in which the colours are units (restated ring-first 2026-12-11: each colour comes with its inverse, and the final cancellation needs only that $1 - t_1$ is cancellable, which in the Laurent ring is $t_1 \neq 1$; axioms `propext`, `Classical.choice`, `Quot.sound`). The step from the Burau minor to the Alexander polynomial is Morton's formula; it is not proved and is carried as the named hypothesis H5 (Lean class `BurauAlexanderHypothesis`), per the owner ruling of 2026-11-28 against citing without proof. No measured value enters.",
    },
    { kind: "note", date: "2026-12-14", body: "Lean statement pending for H5 (Morton's formula) (moved from prose)." },
  ],
});
