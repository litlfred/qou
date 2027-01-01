import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:phi-q-wkb-greens-function",
  title:
    "Next Faddeev-WKB order: $S_1 = -\\tfrac{1}{2}\\log\\det \\mathfrak{D}_\\nabla$ is the categorical Green's function",
  lean: {
    ref: "qou:QOU.QPochhammer.WKBGreensFunction",
    validation: "not_checked",
  },
  uses: [
    "def:q-pochhammer-partial-product",
    "meqou-foundations:def:categorical-dirac-operator",
    "meqou-geometry-and-mass:thm:q-pochhammer-dilogarithm-limit",
    "def:archimedean-realization-functor",
    "rem:kashaev-as-archimedean-realization",
    "meqou-foundations:def:categorical-instanton",
    "meqou-foundations:def:adelic-base-ring",
    "rem:chern-simons-as-knot-invariant",
    "meqou-geometry-and-mass:def:phi-q-piece",
    "meqou-foundations:prop:reeb-u1-chart-swap",
  ],
  cites: [
    "faddeev1994",
    "kashaev1997",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Conjecture audit M2 (docs/audits/2026-11-28-conjecture-audit-M2.md): verdict KNOWN-THEOREM. The hbar^0 term is the known +-1/2 log(1-x) of the q-Pochhammer asymptotics (Zagier; checked at x = 0.3), so the conjecture reduces to det D_nabla|_x = (1-x)^{+-1}; the Lean placeholders are opaque.",
    },
  ],
  tags: [
    "q-pochhammer",
    "wkb",
    "saddle-point",
    "greens-function",
    "one-loop-determinant",
    "archimedean",
    "open-problem",
  ],
});
