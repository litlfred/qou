import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cup-cap-is-fermi-channel-projector",
  of: "prop:cup-cap-is-fermi-channel-projector",
  title: "Proof of the Temperley–Lieb cup-cap is, up to the scalar [2], the projector onto the minus q inverse channel of the crossing",
  lean: { ref: "qou:QOU.StandardModel.BondWordFermiChannel.e_mul_of_fermi" },
  uses: ["prop:cup-cap-is-fermi-channel-projector"],
});
