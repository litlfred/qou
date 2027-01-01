import { proof } from "../../schema/builders";

export default proof({
  label: "prf:braid-closure-quantum-trace",
  title: "Proof that the closure of a braid is its quantum trace",
  uses: ["thm:braid-closure-quantum-trace"],
});
