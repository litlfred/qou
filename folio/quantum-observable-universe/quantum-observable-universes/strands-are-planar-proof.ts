import { proof } from "../../schema/builders";

export default proof({
  label: "prf:strands-are-planar",
  title: "Proof that every map between fundamental strands is planar",
  uses: ["thm:strands-are-planar", "thm:fusion-from-simple-fundamental-object", "thm:vacuum-ring-sqrt-q"],
});
