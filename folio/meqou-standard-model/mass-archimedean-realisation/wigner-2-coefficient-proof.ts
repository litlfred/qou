import { proof } from "../../schema/builders";

export default proof({
  label: "prf:wigner-2-coefficient",
  title: "Proof of Wigner-2 coefficient $C_{[3,2,1]} = w_{[3,2,1]} \\cdot h/2$ from self-conjugate trace pairing",
  uses: ["prop:wigner-2-coefficient"],
});
