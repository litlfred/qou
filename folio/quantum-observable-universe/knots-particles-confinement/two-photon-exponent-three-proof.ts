import { proof } from "../../schema/builders";

export default proof({
  label: "prf:two-photon-exponent-three",
  of: "prop:two-photon-exponent-three",
  title: "Proof that two neutral photons reach the vertex only at the cube",
  lean: { ref: "qou:QOU.TwoPhotonExponent.li_of_rep" },
  uses: ["prop:two-photon-exponent-three"],
});
