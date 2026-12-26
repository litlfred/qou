import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:colour-levi-scaled-flip-not-hecke",
  title: "The aether's braiding does not make the Levi object a Hecke strand unless q squared is 1",
  lean: { ref: "qou:QOU.StandardModel.ColourLeviA2.scaled_flip_not_hecke" },
  uses: ["prop:sm-colour-product-crossing-not-hecke", "def:flavoured-quantum-observable-universe"],
  tags: ["colour", "levi-object", "hecke", "jimbo-braiding"],
  proofs: ["prf:colour-levi-scaled-flip-not-hecke"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster D part 3). Covers ColourLeviA2 (issue #12650, owner card 2026-12-07 \"Keep N34, Reading + Lean class\"). Commutative ring k (a domain for part 2), q a unit. The class LeviColourGl3Braiding has no instance. Sorry-free, no measured value." },
  ],
});
