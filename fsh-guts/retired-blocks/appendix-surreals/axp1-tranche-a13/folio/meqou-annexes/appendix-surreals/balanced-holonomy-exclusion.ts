import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:balanced-holonomy-exclusion",
  renamedFrom: ["prop:collatz-no-cycles"],
  lean: {
    ref: "qou:QOU.AppendixSurreals.BalancedHolonomyExclusion.balanced_holonomy_exclusion_and_classification",
    validation: "leanok",
  },
  title:
    "Balanced-holonomy exclusion and periodic-orbit classification for $\\mathcal{C}_q$ on $\\mathbb{Z}[q^{\\pm 1}]$",
  uses: ["meqou-foundations:prop:q-affine-balanced-holonomy", 
    "def:two-q-adic-valuation",
  ],
  tags: [
    "laurent-polynomial",
    "periodic-cycle",
    "coprimality",
    "q-integer",
  ],
  authorNotes: [
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "The Lean declaration balanced_holonomy_excluded proves that in any commutative ring with $[3] = q[2] + 1$ and $[2]$ not a unit, $[3]^{k_{\\mathrm{odd}}} \\neq [2]^k$ for every $k \\geq 1$; the positivity exclusion over $\\mathbb{R}_{>0}$ and the complete cycle classification of item 2 are not formalised.",
    },
  ],
});
