import { proof } from "../../schema/builders";

export default proof({
  label: "prf:kauffman-fusion",
  title: "Proof that on two strands a chiral crossing leaves only the identity and the cup-cap",
  uses: ["thm:kauffman-fusion", "thm:kauffman-crossing", "thm:fusion-from-simple-fundamental-object"],
});
