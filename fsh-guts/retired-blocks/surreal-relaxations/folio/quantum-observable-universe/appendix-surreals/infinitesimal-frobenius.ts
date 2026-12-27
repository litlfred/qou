import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:infinitesimal-frobenius",
  title:
    "Infinitesimal Frobenius pairing: $\\int_A \\circ \\mu = \\mathrm{id} + O(\\varepsilon)$",
  lean: { ref: "qou:QOU.AppendixSurreals.InfinitesimalFrobenius", validation: "stub" },
  tags: [
    "archimedean-bridge",
    "tier:P",
    "surreal-numbers",
    "frobenius",
    "infinitesimal",
    "axiom-relaxation",
    "open-problem",
  ],
  uses: ["conj:archimedean-stpart", "def:standard-part-functor"],
  cites: ["robinson1966", "codata2022"],
  authorNotes: [
    {
      kind: "deprecated",
      date: "2026-11-28",
      body:
        "**Audit 2026-11-28 (chunk S): part 2 cannot hold in finite dimension.** If the pairing induces $\\mathrm{id} + \\varepsilon\\delta$ with $\\delta$ finite, its determinant is $1$ + infinitesimal $\\neq 0$, so the pairing is non-degenerate: a strict Frobenius structure (rescale the counit by $(\\mathrm{id}+\\varepsilon\\delta)^{-1}$). The relaxed axiom defines the same algebras as the strict one. Part 1 is the elementary fact $\\mathrm{st}(\\varepsilon\\delta)=0$. See docs/audits/2026-11-28-conjecture-audit-S.md.",
    },
    {
      kind: "status",
      body: "**Open.** Constructing a non-trivial example in\n$\\mathrm{Rep}_{\\mathbf{No}}(\\mathrm{SU}_q(2))$ would establish (2);\nabsence of such examples (i.e. every $\\varepsilon$-Frobenius\nalgebra is gauge-equivalent to a strict one) would refute it.\n\nThe matter is delicate because the $\\mathrm{Rep}(\\mathrm{SU}_q(2))$\ncategory has rigid Frobenius structure\n([fibre functor rigidity](#rem:fibre-functor-rigidity)) — every\nsmall deformation is trivial. So the candidate examples must lie\n*outside* this rigid regime, in larger or non-rigid Frobenius\nalgebras.",
    },
  ],
});
