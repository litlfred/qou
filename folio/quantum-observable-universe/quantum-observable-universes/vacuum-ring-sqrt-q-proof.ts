import { proof } from "../../schema/builders";

export default proof({
  label: "prf:vacuum-ring-sqrt-q",
  title: "Proof that the braiding of a model gives a square root of its parameter",
  uses: ["thm:vacuum-ring-sqrt-q", "prop:vacuum-ring-sqrt-q-criterion"],
});
