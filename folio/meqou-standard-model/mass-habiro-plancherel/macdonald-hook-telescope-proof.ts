import { proof } from "../../schema/builders";

export default proof({
  label: "prf:macdonald-hook-telescope",
  title: "Proof of the Macdonald hook-content telescope for $Z_n$",
  uses: [
    "prop:macdonald-hook-telescope",
    "meqou-foundations:prop:wenzl-markov-trace-weights",
  ],
  cites: ["stanley1999"],
});
