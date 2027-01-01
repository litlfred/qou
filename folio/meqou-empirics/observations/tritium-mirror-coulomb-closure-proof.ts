import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tritium-mirror-coulomb-closure",
  of: "prop:tritium-mirror-coulomb-closure",
  title: "Proof: A strong bond that commutes with double isospin lowering closes the tritium mirror balance",
  uses: ["prop:tritium-mirror-coulomb-closure"],
  lean: { ref: "qou:QOU.Nuclear.TritiumMirrorClosure.tritium_closure_of_lowering" },
});
