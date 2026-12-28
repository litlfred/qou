import { proof } from "../../schema/builders";

export default proof({
  label: "prf:covariant-laplacian-multiplicity",
  renamedFrom: ["prf:q-spectral-sobolev-sketch", "prf:q-spectral-sobolev", "rem:q-spectral-sobolev-sketch"],
  title: "Proof that a left-covariant operator has high multiplicities",
  lean: { ref: "qou:MathlibExt.Covariant.covariant_multiplicity_every_item" },
  uses: ["prop:covariant-laplacian-multiplicity"],
});
