import { proof } from "../../schema/builders";

export default proof({
  label: "prf:force-carrier-bring-uniqueness",
  title: "Proof of $(T_{2,9}, T_{3,5})$ is the unique pair of genus-$4$ torus knots",
  uses: ["prop:force-carrier-bring-uniqueness", "meqou-geometry-and-mass:prop:torus-knot-generators", "meqou-geometry-and-mass:lem:brings-euler-characteristic", "meqou-geometry-and-mass:lem:bring-map-euler-characteristic"],
  lean: { ref: "qou:QOU.BraidKnotOctonion.ForceCarrier.force_carrier_bring_every_item" },
});
