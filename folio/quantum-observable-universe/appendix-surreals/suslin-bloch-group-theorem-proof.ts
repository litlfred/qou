import { proof } from "../../schema/builders";

export default proof({
  label: "prf:suslin-bloch-group",
  of: "thm:suslin-bloch-group",
  title: "Proof of Suslin's theorem on $K_3$ and the Bloch group",
  uses: ["thm:suslin-bloch-group"],
});
