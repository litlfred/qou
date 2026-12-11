import { proof } from "../../schema/builders";

export default proof({
  label: "prf:frobenius-antipode-unifies-chirality-and-tower",
  title: "Proof that the inverse-generator antipode is bar-semilinear",
  uses: ["lem:frobenius-antipode-unifies-chirality-and-tower"],
  cites: ["kazhdan-lusztig1979"],
});
