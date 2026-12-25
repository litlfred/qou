import { proof } from "../../schema/builders";

export default proof({
  label: "prf:kauffman-crossing",
  title: "Proof that a crossing spanned by the identity and the cup-cap is the Kauffman crossing",
  uses: ["thm:kauffman-crossing", "thm:vacuum-ring-sqrt-q"],
});
