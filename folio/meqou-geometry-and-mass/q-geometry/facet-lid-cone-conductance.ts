import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:facet-lid-cone-conductance",
  lean: { ref: "qou:MathlibExt.Electrical.FacetLidCone.lidCone_effRes" },
  title: "Lids over a polygonal facet: effective resistance and conductance between the lids",
  uses: [
    "meqou-foundations:def:electrical-network",
    "prop:bipyramid-pachner-stiffening"
  ],
  proofs: [
    "prf:facet-lid-cone-conductance"
  ],
  tags: [
    "electrical-network",
    "facet-lid",
    "q-integer"
  ],
  authorNotes: [
    {
      "kind": "note",
      "date": "2026-12-29",
      "body": "The lids paragraph of item 5 of `prop:high-energy-impact-folding-rebound` before the split of the owner card of 2026-12-29 (RT-3 rank 3, bean qou-da6d). The clauses are proved, sorry-free, in `ElectricalNetworks/FacetLidCone.lean` (namespace `MathlibExt.Electrical.FacetLidCone`): `lidCone_effRes` (the `lean.ref`), `lidCone_effCond`, `lidCone_facet_equipotential`, `lidCone_centred_polygon`, `lidCone_axis_agree_iff`, `lidCone_swap` and `capCup_path_resistance`. No single theorem conjoins them yet: the module imports `MathlibContrib`, which has no oleans in the container this split was made in, so a new combined statement could not be checked and was not written (follow-up on bean qou-da6d)."
    }
  ],
});
