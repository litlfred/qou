import { proof } from "../../schema/builders";

export default proof({
  label: "prf:motivic-perpetual-obstruction",
  title: "Proof of the motivic perpetual obstruction",
  uses: ["thm:motivic-perpetual-obstruction", "def:motivic-galois-character"],
});
