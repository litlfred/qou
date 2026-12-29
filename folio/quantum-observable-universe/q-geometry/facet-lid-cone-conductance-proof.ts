import { proof } from "../../schema/builders";

export default proof({
  label: "prf:facet-lid-cone-conductance",
  of: "prop:facet-lid-cone-conductance",
  title: "An explicit unit-current potential",
  uses: [
    "prop:facet-lid-cone-conductance"
  ],
  lean: {
    "ref": "qou:MathlibExt.Electrical.FacetLidCone.lidCone_effRes"
  },
});
