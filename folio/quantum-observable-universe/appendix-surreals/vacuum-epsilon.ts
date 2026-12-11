import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:vacuum-epsilon",
  tracking: ["qou-8kbo"],
  title:
    "Infinitesimal vacuum: $\\mathrm{Geom}(\\bigcirc) = \\varepsilon$",
  tags: [
    "tier:P",
    "surreal-numbers",
    "vacuum",
    "unknot",
    "regularisation",
    "infinitesimal",
    "open-problem",
  ],
  uses: ["conj:archimedean-stpart", "def:surreal-blowup-calculus"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Lean: the earlier encoding was a class with a real residual equal to zero (inhabited by 0), plus an opaque-functional twin VacuumEpsilon' in QOU.Observations.Conjectures, so it said nothing about the claim; it is in fsh-guts at retired-lean/empty-conjecture-lean-2026-12-11/ (owner card 2026-12-11, \"Retire Lean + beans (Recommended)\"). The conjecture stands with no Lean link until its objects exist; the missing objects are tracked by qou-8kbo. qou-ffwk recorded the placeholder." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): The Casimir force ([Casimir force](#conj:casimir-epsilon-vacuum)) is the $\\mathrm{st}$-image of the plate-constrained unknot-count gradient times $\\varepsilon$." },
  ],
  cites: ["robinson1966"],
});
