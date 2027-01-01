import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:color-pair-s5-factorization",
  label: "rem:color-pair-s5-factorization-derivation",
  title:
    "Single-trace $S_5$ factorization and discreteness of the winding phase",
  tags: [
    "bring-fivefold",
    "color-grading",
    "pair-coordinates",
    "s5-galois",
    "derivation-chain",
  ],
  uses: ["prop:color-pair-s5-factorization"],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): ## Lean formalism\n\nThese claims are formalized without `sorry` in [`QOU.MassEndomorphism`](color-pair-s5-factorization.lean) via `pair_color_card`, `colorPairEmbed_injective`, `color_fixes_pair`, `pair_fixes_color`, and `winding_hom_to_finite_trivial`. The construction is generic. The embedding and divisibility arguments rely strictly on combinatorial data, requiring no archimedean input." },
  ],
});
