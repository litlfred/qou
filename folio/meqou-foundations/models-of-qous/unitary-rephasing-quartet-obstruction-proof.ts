import { proof } from "../../schema/builders";

export default proof({
  label: "prf:unitary-rephasing-quartet-obstruction",
  title: "Proof of the rephasing quartet obstruction for unitary matrices",
  of: "prop:unitary-rephasing-quartet-obstruction",
  uses: ["prop:unitary-rephasing-quartet-obstruction"],
});
