import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:pre-archimedean-pretzel-237-bloch-class",
  title:
    "The $(-2,3,7)$ pretzel saddle is the $5_2$ unit, and its class is minus the $5_2$ class minus a reflection element",
  lean: {
    ref: "qou:QOU.Archimedean.PretzelBloch.pretzel_bloch_class_statement",
    validation: "not_checked",
  },
  uses: [
    "prop:pre-archimedean-five-two-bloch-class",
    "prop:pre-archimedean-figure-eight-bloch-class",
  ],
  cites: ["suslin1991", "zagier-dilogarithm", "garoufalidis-zagier-2024", "dupont-sah1982"],
  tags: ["bloch-group", "pretzel-knot", "five-two-knot", "pre-archimedean", "dilogarithm", "state-integral"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-18",
      body:
        "Lean: `QOU/MassTheory/PretzelBlochClass.lean` (namespace `QOU.Archimedean.PretzelBloch`), sorry-free, lean-direct exit 0; axioms `propext`, `Classical.choice`, `Quot.sound`. The eleven five-term relations were found by an exact integer solve over the twelve shapes $\\pm\\varepsilon^k$ with $1 - (\\pm\\varepsilon^k)$ also of that form; within that set the target is reached at multiplier $6$ and not at $1, \\dots, 5$. Owner card 2026-12-18 (\"Yes, Lean it (new PR)\").",
    },
    {
      kind: "status",
      date: "2026-12-18",
      body:
        "Item 4 (exact, no multiplier): `pretzelClass_add_eq_neg_refl` and `pretzelClass_add_fiveTwo_eq_neg_refl`, now the fifth conjunct of the bundle. Found by the same exact integer solve, with target $2[-\\varepsilon]+[\\varepsilon^2]+7[\\varepsilon]+[\\varepsilon^5]$. Owner card 2026-12-18 (\"Yes, small Lean PR\").",
    },
  ],
});
