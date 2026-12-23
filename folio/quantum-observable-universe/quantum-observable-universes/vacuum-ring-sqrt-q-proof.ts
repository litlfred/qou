import { proof } from "../../schema/builders";

export default proof({
  label: "prf:vacuum-ring-sqrt-q",
  title: "Proof that the standard rank-two braiding with a cup and a cap gives a square root of q",
  uses: ["thm:vacuum-ring-sqrt-q", "prop:vacuum-ring-sqrt-q-criterion"],
});
