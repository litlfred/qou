import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:droplet-skin-ratio-free",
  title: "The droplet form of the symmetry energy is a cheapest split, and its surface ratio is free",
  lean: { ref: "qou:QOU.Nuclear.DropletSkinRatioFree.skin_split_min" },
  cites: ["myers-swiatecki1969", "danielewicz2003"],
  proofs: ["prf:droplet-skin-ratio-free"],
  tags: ["nuclear-binding", "symmetry-energy", "droplet-model", "model-choice"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Lean `QOU/Nuclear/DropletSkinRatioFree.lean`, sorry-free, over an ordered commutative ring, denominators cleared: item 1 `skin_split_identity`, `skin_split_min` and `skin_split_attained`; item 2 `skin_ratio_free`. Bean qou-9gk7." },
  ],
});
