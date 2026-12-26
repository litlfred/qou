import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-not-torus-knot-fibre",
  title: "The genus-four Milnor fibres of the saturating torus knots are not Bring's curve: S5 has no element of order 9, 15 or 18",
  lean: { ref: "qou:QOU.AlphaEM.Saturation.no_overgroup_of_perm5" },
  uses: ["def:brings-surface"],
  tags: ["brings-surface", "torus-knot", "milnor-fibre", "automorphism-group"],
  proofs: ["prf:bring-not-torus-knot-fibre"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster E part 1). Covers SaturationNotBringFibre (namespace QOU.AlphaEM.Saturation). The automorphisms of order 9 and 15 of the two curves and their genus are standard facts about superelliptic curves, cited, not proved. Sorry-free, no measured value." },
  ],
});
