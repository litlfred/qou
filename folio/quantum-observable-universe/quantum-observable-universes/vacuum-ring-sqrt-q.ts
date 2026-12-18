import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:vacuum-ring-sqrt-q",
  title: "Ribbon half-twist square root of $q$ over the aether ring",
  lean: { ref: "qou:QOU.Observations.VacuumRingSqrtQ" },
  tracking: ["qou-6fmd"],
  uses: ["cor:vacuum-ring", "def:aether-parameter"],
  tags: ["vacuum-ring", "aether-ring", "conjecture", "inertia", "ribbon"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-16",
      body:
        "Owner Q1 Option 2 (#15279): relocated from Chapter I.1 to Chapter I.2 immediately after def:aether-parameter and aligned over the aether ring k_q = k[x]/(x^2 - \\delta x + 1) (removing the earlier prose conflation q \\in End(1)).",
    },
    {
      kind: "note",
      date: "2026-12-12",
      body:
        "Tracked by bean qou-6fmd: what proves, refutes or supersedes this conjecture. Lean class `VacuumRingSqrtQ`, no instance, over a generic commutative ring; it supplies the u of `ChainSymbolPremise` in `KinematicInertiaEquivalence.lean` (PR #13827, issue #13826), under which the one-strand chain mass equals u times the shell inertia.",
    },
  ],
});
