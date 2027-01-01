import { proof } from "../../schema/builders";

export default proof({
  label: "prf:suslin-k3-bloch-group",
  title: "Proof of Suslin's $K_3$--Bloch group isomorphism for rings with many units",
  of: "thm:suslin-k3-bloch-group",
  uses: ["thm:suslin-k3-bloch-group"],
  cites: ["suslin1991", "loday1976"],
});
