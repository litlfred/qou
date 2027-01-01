import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Conjecture to proposition plus reading under the owner's relabelling rule of 2027-01-01. The proposition is the proved arithmetic; the oscillator and spin-orbit setting and the identification of the threshold with the strand count moved to rem:shell-transition-knot-interpretation. No number moved. The earlier notes below describe the former conjecture. Bean qou-cj90." },
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Lean support cited there: QOU.Conjectures.three_mul_shellClosure, shellClosure_eq_stabilityPairs_iff, spinOrbit_criterion_iff. Former wording: and the range of the criterion are proved in Lean." },
    { kind: "refined-framing", date: "2026-12-22", body: "Restated on the owner's card (2026-12-22, \"Restate it honestly\"). Three is the number of strands of the Borromean braid; its crossing number is six (`borromeanClosedBraid_crossings`). The threshold $N = 3$ is an assumption, since the criterion $3N(N+1) > 2(N+1)$ holds from $N = 1$ on. Lean proves the closures given the threshold; the link between threshold and strand count is not formalised. This supersedes the 2026-11-24 and 2026-11-28 notes below where they describe the `BorromeanQuark` carrier and the free `correctedClosure` field, which are gone." },
    { kind: "status", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: FIT / EMPIRICAL-IN-STATEMENT. Its own criterion 3N(N+1) > 2(N+1) at q = 1 holds for every N ≥ 1, not from N = 3; the text then substitutes \"the empirical threshold N ≥ 3\". The target set is the measured magic numbers (Mayer–Jensen 1949). Lean `correctedClosure` is a free field, so a lookup table satisfies it (the file says so).", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
    {
      kind: "caveat",
      date: "2026-11-24",
      body: "Formalisation audit (`qou-x60n`): `2026-09-04-borromean-quark-carriers-trivial.lean` (`T7`) inhabits the local `BorromeanQuark` carrier in `ShellTransitionKnot.lean` with `crossingNumber := 3`.",
      see: "docs/audits/2026-09-04-borromean-quark-carriers-trivial.lean",
    },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:shell-transition-knot",
  renamedFrom: ["conj:shell-transition-knot"],
  proofs: ["prf:shell-transition-knot"],
  title: "The seven shell closures occur for the threshold three only",
  tags: [
    "stability-pairs",
    "nuclear-shell",
    "harmonic-oscillator",
    "spin-orbit",
    "borromean",
    "shell-transition",
    "strand-count",
  ],
  lean: { ref: "qou:QOU.Conjectures.shellClosure_eq_stabilityPairs_iff",
    validation: "not_checked",
  },
});
