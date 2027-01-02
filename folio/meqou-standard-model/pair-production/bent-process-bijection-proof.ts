import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bent-process-bijection",
  title: "Proof that bending loses nothing",
  uses: ["prop:bent-process-bijection"],
});
