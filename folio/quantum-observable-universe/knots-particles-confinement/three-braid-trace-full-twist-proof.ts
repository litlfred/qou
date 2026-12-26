import { proof } from "../../schema/builders";

export default proof({
  label: "prf:three-braid-trace-full-twist",
  title: "Proof: full twists change only the sign of the SL₂(ℤ) trace of a three-braid; the parity of a three-braid",
  uses: ["prop:three-braid-trace-full-twist", "prop:lepton-connector-monodromy"],
});
