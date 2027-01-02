import { proof } from "../../schema/builders";

export default proof({
  label: "prf:orthogonal-symplectic-bmw-kernel",
  of: "prop:orthogonal-symplectic-bmw-kernel",
  title: "Proof: The kernel of the orthogonal and symplectic actions of the Birman–Murakami–Wenzl algebra contains the others",
  uses: ["prop:orthogonal-symplectic-bmw-kernel"],
  cites: ["birmanwenzl1989"],
  lean: { ref: "qou:QOU.KohnoBCD.BMWTensor.so_ker_le" },
});
