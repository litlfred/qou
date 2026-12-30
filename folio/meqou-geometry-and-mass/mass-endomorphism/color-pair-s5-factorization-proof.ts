import { proof } from "../../schema/builders";

export default proof({
  label: "prf:color-pair-s5-factorization",
  title: "Proof of the factorisation into colour and pair coordinates inside $S_5$",
  uses: ["prop:color-pair-s5-factorization"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-07",
      body:
        "Lean (sibling `color-pair-s5-factorization.lean`, sorry-free): `colorPairEmbed_injective`, " +
        "`color_fixes_pair`, `pair_fixes_color`, `winding_hom_to_finite_trivial`. The physical reading " +
        "of the three parts is in the derivation block that follows the statement.",
    },
  ],
  lean: { ref: "qou:QOU.MassEndomorphism.color_pair_every_item" },
});
