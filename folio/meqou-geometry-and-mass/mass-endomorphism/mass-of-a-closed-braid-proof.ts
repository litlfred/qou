import { proof } from "../../schema/builders";

export default proof({
  label: "prf:mass-of-a-closed-braid",
  title: "Proof that the mass of a closed braid is its quantum trace",
  uses: ["thm:mass-of-a-closed-braid", "thm:mass-is-closed-trace", "meqou-foundations:thm:braid-closure-quantum-trace"],
});
