import { proof } from "../../schema/builders";

export default proof({
  label: "prf:wedderburn-trace-identity",
  title: "Proof of Markov-trace normalization for $H_n(q)$",
  uses: ["prop:wedderburn-trace-identity", "meqou-foundations:thm:jones-markov-trace", "meqou-foundations:prop:hecke-semisimple-criterion"],
});
