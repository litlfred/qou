import { conjecture } from "../../schema/builders";

export default conjecture({
  authorNotes: [
    { kind: "deprecated", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: FALSE (as stated). A curve in a real surface has a rank-1 normal bundle, and an embedded circle in a surface has no knot type. Even with the .md's rank 2 and its own multiplicity-2 eigenvalues, the span of modes ℓ < n has dimension 2(2n−1) = 4n−2, not n² (n = 2: 6 ≠ 4). The 2ℓ+1 count is imported from spherical harmonics, not derived from sections over S¹. Lean proves only Σ(2ℓ+1) = n².", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
    {
      kind: "caveat",
      date: "2026-11-24",
      body: "Formalisation audit (`qou-x60n`): `2026-09-04-borromean-quark-carriers-trivial.lean` (`T2`) exhibits a definitional instance of the local `BorromeanQuark` carrier.",
      see: "docs/audits/2026-09-04-borromean-quark-carriers-trivial.lean",
    },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
    {
      kind: "note",
      date: "2026-11-24",
      body: "Dependency cycle cut (`dcy4`): removed forward cross-chapter `conj:reidemeister-mass-invariance` from `uses[]`; the normal-bundle section space and $q$-Laplacian spectrum here do not invoke the mass-theory Reidemeister-invariance conjecture.",
    },
  ],
  label: "conj:orbital-space-normal-bundle",
  title:
    "The orbital space at shell $n$ is the space of framing-$k$ sections of the normal bundle",
  tags: [
    "orbital",
    "normal-bundle",
    "framing",
    "laplacian",
    "eigenmode",
    "resonance",
    "trefoil",
    "seifert-surface",
  ],
  lean: { ref: "qou:QOU.orbital_space_normal_bundle",
    validation: "not_checked",
  },
  uses: [],
});
