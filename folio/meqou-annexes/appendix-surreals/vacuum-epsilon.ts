import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:vacuum-epsilon",
  title:
    "Infinitesimal vacuum loop: $E(\\bigcirc) = \\varepsilon$",
  lean: { ref: "qou:QOU.AppendixSurreals.VacuumEpsilon'", validation: "stub" },
  tags: [
    "tier:P",
    "surreal-numbers",
    "vacuum",
    "unknot",
    "regularisation",
    "infinitesimal",
    "open-problem",
  ],
  uses: ["meqou-geometry-and-mass:prop:standard-part-qou-universe", "meqou-foundations:def:surreal-named-blowup-calculus"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Lean target moved from the placeholder class `VacuumEpsilon` (fields `residual = 0`, inhabited by `⟨0, rfl⟩`, so it carried no content) to `VacuumEpsilon'` in `QOU/Observations/Conjectures.lean`, which states that some surreal QOU has vacuum energy equal to `ε`. No instance: the conjecture stays open. The placeholder is in the Recycle Bin (fsh-guts retired-lean/2026-12-22-stale-carriers). Owner card 2026-12-22, \"All three\"; bean qou-ffwk." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): The Casimir force ([Casimir force](#conj:casimir-epsilon-vacuum)) is the $\\mathrm{st}$-image of the plate-constrained unknot-count gradient times $\\varepsilon$." },
  ],
  cites: ["robinson1966"],
});
