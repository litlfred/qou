import { proof } from "../../schema/builders";

export default proof({
  label: "prf:curl-is-twist",
  title: "Proof that the curl is the twist",
  uses: ["thm:curl-is-twist", "thm:markov-moves-trace-identities", "def:snake-identity"],
});
