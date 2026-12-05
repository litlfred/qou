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
    "def:categorical-dirac-operator",
    "conj:dilogarithm-archimedean-limit",
    "speculative-open-problems:conj:algebraic-geometric-dilog-equivalence",
    "def:archimedean-realization-functor",
    "rem:kashaev-as-archimedean-realization",
    "def:categorical-instanton",
    "def:adelic-base-ring",
    "rem:chern-simons-as-knot-invariant",
    "def:phi-q-piece",
    "prop:reeb-u1-chart-swap",
    "speculative-open-problems:rem:yang-mills-surreal-bound",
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
