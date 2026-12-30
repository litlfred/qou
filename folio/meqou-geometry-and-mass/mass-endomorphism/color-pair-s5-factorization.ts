import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:color-pair-s5-factorization",
  title:
    "Color and the pair coordinates are orthogonal $S_2\\times S_3$ factors of the Bring Galois group $S_5$",
  lean: {
    ref: "qou:QOU.MassEndomorphism.color_pair_every_item",
    validation: "validated",
  },
  proofs: ["prf:color-pair-s5-factorization"],
  uses: [
    "prop:cohomological-embedding",
    "rem:chirality-trefoil",
  ],
  tags: [
    "color",
    "pair-coordinates",
    "bring",
    "galois",
    "symmetric-group",
    "electromagnetism",
    "complex-volume",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.MassEndomorphism.color_pair_every_item (color-pair-s5-factorization.lean); before, it named colorPairEmbed_injective only. Item 3 is proved for every divisible group. Axioms propext, Classical.choice, Quot.sound at most. Issue #21321." },
    {
      kind: "note",
      date: "2026-08-07",
      body:
        "**§7c base-ring note (archimedean specialisation).** " +
        "The Lean module " +
        "`mass-endomorphism/color-pair-s5-factorization.lean` uses " +
        "`Real.pi`, `Complex.*`. These are real-analytic constructs with " +
        "no generic-`CommRing` counterpart, so the `ℝ` specialisation is " +
        "forced by the statement itself rather than chosen. The block " +
        "therefore sits on the archimedean side of the §7c wall by " +
        "construction.",
    },
  ],
});
