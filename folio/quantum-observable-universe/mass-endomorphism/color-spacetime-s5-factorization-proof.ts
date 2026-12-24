import { proof } from "../../schema/builders";

export default proof({
  label: "prf:color-spacetime-s5-factorization",
  title: "Proof of the colour–spacetime factorisation inside $S_5$",
  uses: ["prop:color-spacetime-s5-factorization"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-07",
      body:
        "Lean (sibling `color-spacetime-s5-factorization.lean`, sorry-free): `colorSpacetimeEmbed_injective`, " +
        "`color_fixes_spacetime`, `spacetime_fixes_color`, `winding_hom_to_finite_trivial`. The physical reading " +
        "of the three parts is in the derivation block that follows the statement.",
    },
  ],
});
